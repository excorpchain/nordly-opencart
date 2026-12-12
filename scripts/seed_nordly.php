<?php
declare(strict_types=1);

require_once '/var/www/html/config.php';

$db = new mysqli(DB_HOSTNAME, DB_USERNAME, DB_PASSWORD, DB_DATABASE, (int)DB_PORT);
if ($db->connect_error) {
    fwrite(STDERR, "DB connection failed: {$db->connect_error}\n");
    exit(1);
}
$db->set_charset('utf8mb4');

function q(mysqli $db, string $sql): mysqli_result|bool {
    $res = $db->query($sql);
    if ($res === false) {
        fwrite(STDERR, "SQL Error: {$db->error}\nQuery: $sql\n");
        exit(1);
    }
    return $res;
}

function esc(mysqli $db, string|int|float $val): string {
    return $db->real_escape_string((string)$val);
}

function setSetting(mysqli $db, string $code, array $values, int $storeId = 0): void {
    $codeEsc = esc($db, $code);
    q($db, "DELETE FROM `" . DB_PREFIX . "setting` WHERE `store_id` = $storeId AND `code` = '$codeEsc'");
    foreach ($values as $key => $val) {
        $serialized = is_array($val) ? 1 : 0;
        $stored = $serialized ? json_encode($val, JSON_UNESCAPED_UNICODE) : (string)$val;
        $kEsc = esc($db, $key);
        $vEsc = esc($db, $stored);
        q($db, "INSERT INTO `" . DB_PREFIX . "setting` (`store_id`, `code`, `key`, `value`, `serialized`) VALUES ($storeId, '$codeEsc', '$kEsc', '$vEsc', $serialized)");
    }
}

function ensureExtension(mysqli $db, string $extension, string $type, string $code): void {
    $e = esc($db, $extension);
    $t = esc($db, $type);
    $c = esc($db, $code);
    $res = q($db, "SELECT `extension_id` FROM `" . DB_PREFIX . "extension` WHERE `extension` = '$e' AND `type` = '$t' AND `code` = '$c'");
    if ($res->num_rows === 0) {
        q($db, "INSERT INTO `" . DB_PREFIX . "extension` (`extension`, `type`, `code`) VALUES ('$e', '$t', '$c')");
    }
}

$langRes = q($db, "SELECT `language_id` FROM `" . DB_PREFIX . "language` WHERE `code` = 'ru-ru' LIMIT 1");
if ($langRes->num_rows === 0) {
    fwrite(STDERR, "Russian language (ru-ru) not found in oc_language.\n");
    exit(1);
}
$langId = (int)$langRes->fetch_assoc()['language_id'];

q($db, "UPDATE `" . DB_PREFIX . "language` SET `status` = 0");
q($db, "UPDATE `" . DB_PREFIX . "language` SET `status` = 1, `sort_order` = 1 WHERE `language_id` = $langId");

q($db, "UPDATE `" . DB_PREFIX . "order_status` SET `name` = 'Ожидает обработки' WHERE `order_status_id` = 1 AND `language_id` = $langId");
q($db, "UPDATE `" . DB_PREFIX . "country` SET `postcode_required` = 0 WHERE `country_id` = 109");

$zoneRes = q($db, "SELECT z.`zone_id` FROM `" . DB_PREFIX . "zone` z JOIN `" . DB_PREFIX . "zone_description` zd ON z.`zone_id` = zd.`zone_id` WHERE z.`country_id` = 109 AND zd.`name` LIKE '%Almaty%' ORDER BY z.`zone_id` DESC LIMIT 1");
$zoneId = $zoneRes->num_rows > 0 ? (int)$zoneRes->fetch_assoc()['zone_id'] : 1717;

q($db, "UPDATE `" . DB_PREFIX . "currency` SET `status` = 0");
$kztRes = q($db, "SELECT `currency_id` FROM `" . DB_PREFIX . "currency` WHERE `code` = 'KZT' LIMIT 1");
if ($kztRes->num_rows > 0) {
    q($db, "UPDATE `" . DB_PREFIX . "currency` SET `title` = 'Тенге', `symbol_left` = '', `symbol_right` = ' ₸', `decimal_place` = '0', `value` = 1.00000000, `status` = 1, `date_modified` = NOW() WHERE `code` = 'KZT'");
} else {
    q($db, "INSERT INTO `" . DB_PREFIX . "currency` (`title`, `code`, `symbol_left`, `symbol_right`, `decimal_place`, `value`, `status`, `date_modified`) VALUES ('Тенге', 'KZT', '', ' ₸', '0', 1.00000000, 1, NOW())");
}

ensureExtension($db, 'opencart', 'shipping', 'pickup');
ensureExtension($db, 'opencart', 'shipping', 'flat');
ensureExtension($db, 'opencart', 'payment', 'cod');
ensureExtension($db, 'opencart', 'payment', 'bank_transfer');
ensureExtension($db, 'opencart', 'module', 'filter');
ensureExtension($db, 'nordly', 'theme', 'nordly');

q($db, "DELETE FROM `" . DB_PREFIX . "extension_install` WHERE `code` = 'nordly'");
q($db, "INSERT INTO `" . DB_PREFIX . "extension_install` (`extension_id`, `extension_download_id`, `name`, `description`, `code`, `version`, `author`, `link`, `status`, `date_added`) VALUES (0, 0, 'NORDLY Theme', 'Минималистичная тема в стиле Scandinavian Minimalism / Japandi для NORDLY', 'nordly', '1.0.0', 'NORDLY', 'http://localhost:8080/', 1, NOW())");
$nordlyInstallId = (int)$db->insert_id;

q($db, "DELETE FROM `" . DB_PREFIX . "extension_path` WHERE `path` LIKE 'nordly%'");
q($db, "INSERT INTO `" . DB_PREFIX . "extension_path` (`extension_install_id`, `path`) VALUES ($nordlyInstallId, 'nordly')");

$ugRes = q($db, "SELECT `permission` FROM `" . DB_PREFIX . "user_group` WHERE `user_group_id` = 1");
if ($ugRes->num_rows > 0) {
    $perm = json_decode((string)$ugRes->fetch_assoc()['permission'], true) ?: [];
    foreach (['access', 'modify'] as $scope) {
        if (!isset($perm[$scope]) || !is_array($perm[$scope])) {
            $perm[$scope] = [];
        }
        if (!in_array('extension/nordly/theme/nordly', $perm[$scope], true)) {
            $perm[$scope][] = 'extension/nordly/theme/nordly';
        }
    }
    $permEsc = esc($db, json_encode($perm, JSON_UNESCAPED_SLASHES));
    q($db, "UPDATE `" . DB_PREFIX . "user_group` SET `permission` = '$permEsc' WHERE `user_group_id` = 1");
}

q($db, "DELETE FROM `" . DB_PREFIX . "event` WHERE `code` LIKE 'nordly_%'");
$events = [
    ['nordly_view_template', 'catalog/view/*/before', 'extension/nordly/event/theme.onView', 1],
    ['nordly_view_header', 'catalog/view/common/header/before', 'extension/nordly/event/theme.onHeader', 2],
    ['nordly_view_footer', 'catalog/view/common/footer/before', 'extension/nordly/event/theme.onFooter', 2],
    ['nordly_view_home', 'catalog/view/common/home/before', 'extension/nordly/event/theme.onHome', 2],
    ['nordly_view_thumb', 'catalog/view/product/thumb/before', 'extension/nordly/event/theme.onThumb', 2],
    ['nordly_view_product', 'catalog/view/product/product/before', 'extension/nordly/event/theme.onProduct', 2],
    ['nordly_view_register', 'catalog/view/checkout/register/before', 'extension/nordly/event/theme.onCheckoutRegister', 2],
    ['nordly_ctrl_success', 'catalog/controller/checkout/success/before', 'extension/nordly/event/theme.onCheckoutSuccessController', 1],
    ['nordly_view_success', 'catalog/view/common/success/before', 'extension/nordly/event/theme.onSuccessView', 2],
    ['nordly_mail_log', 'catalog/model/checkout/order.addHistory/before', 'extension/nordly/event/theme.onOrderHistory', 2],
    ['nordly_lang_pickup', 'catalog/language/extension/opencart/shipping/pickup/after', 'extension/nordly/event/theme.onShippingLanguage', 1],
    ['nordly_lang_flat', 'catalog/language/extension/opencart/shipping/flat/after', 'extension/nordly/event/theme.onShippingLanguage', 1],
    ['nordly_lang_cod', 'catalog/language/extension/opencart/payment/cod/after', 'extension/nordly/event/theme.onPaymentLanguage', 1],
    ['nordly_lang_bank', 'catalog/language/extension/opencart/payment/bank_transfer/after', 'extension/nordly/event/theme.onPaymentLanguage', 1],
];
foreach ($events as [$code, $trigger, $action, $sort]) {
    $c = esc($db, $code);
    $t = esc($db, $trigger);
    $a = esc($db, $action);
    q($db, "INSERT INTO `" . DB_PREFIX . "event` (`code`, `description`, `trigger`, `action`, `status`, `sort_order`) VALUES ('$c', 'NORDLY theme hook', '$t', '$a', 1, $sort)");
}

$configRes = q($db, "SELECT `key`, `value`, `serialized` FROM `" . DB_PREFIX . "setting` WHERE `store_id` = 0 AND `code` = 'config'");
$configValues = [];
while ($row = $configRes->fetch_assoc()) {
    $configValues[$row['key']] = $row['serialized'] ? json_decode($row['value'], true) : $row['value'];
}

$overrides = [
    'config_name' => 'NORDLY',
    'config_meta_title' => 'NORDLY — Home & Lifestyle Store | Пространство для жизни',
    'config_meta_description' => 'Интернет-магазин NORDLY: предметы декора, посуда для кухни, домашний текстиль, освещение и системы хранения в стиле скандинавского минимализма и Japandi.',
    'config_meta_keyword' => 'NORDLY, товары для дома, декор, кухня, текстиль, освещение, хранение',
    'config_description' => [
        $langId => [
            'meta_title' => 'NORDLY — Home & Lifestyle Store | Пространство для жизни',
            'meta_description' => 'Интернет-магазин NORDLY: предметы декора, посуда для кухни, домашний текстиль, освещение и системы хранения в стиле скандинавского минимализма и Japandi.',
            'meta_keyword' => 'NORDLY, товары для дома, декор, кухня, текстиль, освещение, хранение',
        ],
    ],
    'config_owner' => 'NORDLY — Home & Lifestyle Store',
    'config_address' => 'г. Алматы, ул. Примерная, д. 12',
    'config_email' => 'hello@nordly.local',
    'config_telephone' => '+7 (700) 000-00-00',
    'config_open' => 'Пн–Пт: 10:00–19:00, Сб: 11:00–17:00',
    'config_comment' => 'Самовывоз из шоурума в Алматы и курьерская доставка по городу.',
    'config_country_id' => 109,
    'config_zone_id' => $zoneId,
    'config_timezone' => 'Asia/Almaty',
    'config_language_catalog' => 'ru-ru',
    'config_language_admin' => 'ru-ru',
    'config_currency' => 'KZT',
    'config_currency_auto' => 0,
    'config_length_class_id' => 1,
    'config_weight_class_id' => 1,
    'config_order_status_id' => 1,
    'config_stock_status_id' => 7,
    'config_checkout_guest' => 1,
    'config_checkout_payment_address' => 0,
    'config_telephone_display' => 1,
    'config_telephone_required' => 1,
    'config_stock_display' => 1,
    'config_stock_warning' => 1,
    'config_stock_checkout' => 0,
    'config_product_count' => 1,
    'config_seo_url' => 1,
    'config_pagination' => 12,
    'config_mail_engine' => '',
    'config_theme' => 'nordly',
    'config_logo' => '',
    'config_image_product_width' => 600,
    'config_image_product_height' => 600,
    'config_image_category_width' => 800,
    'config_image_category_height' => 600,
    'config_image_thumb_width' => 800,
    'config_image_thumb_height' => 800,
    'config_image_popup_width' => 1000,
    'config_image_popup_height' => 1000,
    'config_image_additional_width' => 160,
    'config_image_additional_height' => 160,
    'config_image_cart_width' => 120,
    'config_image_cart_height' => 120,
];
foreach ($overrides as $k => $v) {
    $configValues[$k] = $v;
}
setSetting($db, 'config', $configValues);
setSetting($db, 'theme_nordly', ['theme_nordly_status' => 1]);
setSetting($db, 'shipping_pickup', ['shipping_pickup_status' => 1, 'shipping_pickup_geo_zone_id' => 0, 'shipping_pickup_sort_order' => 1]);
setSetting($db, 'shipping_flat', ['shipping_flat_status' => 1, 'shipping_flat_cost' => '1500', 'shipping_flat_tax_class_id' => 0, 'shipping_flat_geo_zone_id' => 0, 'shipping_flat_sort_order' => 2]);
setSetting($db, 'payment_cod', ['payment_cod_status' => 1, 'payment_cod_order_status_id' => 1, 'payment_cod_geo_zone_id' => 0, 'payment_cod_sort_order' => 1]);
setSetting($db, 'payment_bank_transfer', [
    'payment_bank_transfer_status' => 1,
    'payment_bank_transfer_order_status_id' => 1,
    'payment_bank_transfer_geo_zone_id' => 0,
    'payment_bank_transfer_sort_order' => 2,
    "payment_bank_transfer_bank_$langId" => 'После подтверждения заказа менеджер свяжется с вами и направит реквизиты для оплаты.',
]);
setSetting($db, 'payment_free_checkout', ['payment_free_checkout_status' => 0]);
setSetting($db, 'module_category', ['module_category_status' => 1]);
setSetting($db, 'module_filter', ['module_filter_status' => 1]);

$tablesToClear = [
    'product', 'product_attribute', 'product_code', 'product_description', 'product_discount',
    'product_filter', 'product_image', 'product_option', 'product_option_value', 'product_related',
    'product_report', 'product_reward', 'product_subscription', 'product_to_category',
    'product_to_download', 'product_to_layout', 'product_to_store', 'product_viewed',
    'category', 'category_description', 'category_filter', 'category_path', 'category_to_layout', 'category_to_store',
    'manufacturer', 'manufacturer_to_layout', 'manufacturer_to_store',
    'attribute', 'attribute_description', 'attribute_group', 'attribute_group_description',
    'filter', 'filter_description', 'filter_group', 'filter_group_description',
    'information', 'information_description', 'information_to_layout', 'information_to_store',
    'banner', 'banner_image', 'review', 'cart',
];
foreach ($tablesToClear as $tbl) {
    q($db, "TRUNCATE TABLE `" . DB_PREFIX . "$tbl`");
}
q($db, "DELETE FROM `" . DB_PREFIX . "seo_url` WHERE `key` IN ('product_id', 'category_id', 'information_id', 'manufacturer_id', 'path')");
q($db, "DELETE FROM `" . DB_PREFIX . "seo_url` WHERE `key` = 'route' AND `value` IN ('extension/nordly/product/catalog', 'information/contact')");

$manufacturers = ['NORDLY', 'NORDLY Studio', 'KOTO Craft', 'VIND Home'];
$mfgIds = [];
foreach ($manufacturers as $idx => $name) {
    $n = esc($db, $name);
    q($db, "INSERT INTO `" . DB_PREFIX . "manufacturer` (`name`, `image`, `sort_order`) VALUES ('$n', '', " . ($idx + 1) . ")");
    $id = (int)$db->insert_id;
    q($db, "INSERT INTO `" . DB_PREFIX . "manufacturer_to_store` (`manufacturer_id`, `store_id`) VALUES ($id, 0)");
    $mfgIds[$name] = $id;
}

q($db, "INSERT INTO `" . DB_PREFIX . "attribute_group` (`sort_order`) VALUES (1)");
$attrGroupId = (int)$db->insert_id;
q($db, "INSERT INTO `" . DB_PREFIX . "attribute_group_description` (`attribute_group_id`, `language_id`, `name`) VALUES ($attrGroupId, $langId, 'Характеристики')");

$attrNames = [
    'material' => 'Материал',
    'color' => 'Цвет',
    'dimensions' => 'Размер / габариты',
    'purpose' => 'Назначение',
];
$attrIds = [];
$sort = 1;
foreach ($attrNames as $key => $label) {
    q($db, "INSERT INTO `" . DB_PREFIX . "attribute` (`attribute_group_id`, `sort_order`) VALUES ($attrGroupId, $sort)");
    $aid = (int)$db->insert_id;
    $l = esc($db, $label);
    q($db, "INSERT INTO `" . DB_PREFIX . "attribute_description` (`attribute_id`, `language_id`, `name`) VALUES ($aid, $langId, '$l')");
    $attrIds[$key] = $aid;
    $sort++;
}

$filterSpec = [
    'Материал' => [
        'mat_ceramic' => 'Керамика и стекло',
        'mat_wood' => 'Дерево и бамбук',
        'mat_textile' => 'Хлопок и лён',
        'mat_other' => 'Металл и камень',
    ],
    'Цвет' => [
        'col_milk' => 'Молочный',
        'col_sand' => 'Песочный',
        'col_beige' => 'Бежевый',
        'col_olive' => 'Оливковый',
        'col_graphite' => 'Графит',
        'col_wood' => 'Натуральное дерево',
    ],
    'Цена' => [
        'price_low' => 'До 5 000 ₸',
        'price_mid' => '5 000 – 12 000 ₸',
        'price_high' => 'От 12 000 ₸',
    ],
];
$filterIds = [];
$fgSort = 1;
foreach ($filterSpec as $groupName => $items) {
    q($db, "INSERT INTO `" . DB_PREFIX . "filter_group` (`sort_order`) VALUES ($fgSort)");
    $fgId = (int)$db->insert_id;
    $gn = esc($db, $groupName);
    q($db, "INSERT INTO `" . DB_PREFIX . "filter_group_description` (`filter_group_id`, `language_id`, `name`) VALUES ($fgId, $langId, '$gn')");
    $fSort = 1;
    foreach ($items as $fkey => $fname) {
        q($db, "INSERT INTO `" . DB_PREFIX . "filter` (`filter_group_id`, `sort_order`) VALUES ($fgId, $fSort)");
        $fid = (int)$db->insert_id;
        $fn = esc($db, $fname);
        q($db, "INSERT INTO `" . DB_PREFIX . "filter_description` (`filter_id`, `language_id`, `name`) VALUES ($fid, $langId, '$fn')");
        $filterIds[$fkey] = $fid;
        $fSort++;
    }
    $fgSort++;
}
$allFilterIds = array_values($filterIds);

$categories = [
    'dekor' => [
        'name' => 'Декор',
        'image' => 'catalog/nordly/cat-dekor.jpg',
        'desc' => 'Минималистичные вазы, свечи, декоративные подносы и детали, создающие спокойное настроение в интерьере.',
        'meta_title' => 'Декор для дома — NORDLY',
        'meta_desc' => 'Предметы декора в стиле скандинавского минимализма и Japandi: вазы, свечи, подушки и часы.',
    ],
    'kuhnya' => [
        'name' => 'Кухня',
        'image' => 'catalog/nordly/cat-kuhnya.jpg',
        'desc' => 'Керамическая посуда, доски из массива дуба и практичные аксессуары для неспешных завтраков и сервировки.',
        'meta_title' => 'Товары для кухни и сервировки — NORDLY',
        'meta_desc' => 'Керамические чашки, тарелки, чайники, графины и разделочные доски NORDLY.',
    ],
    'tekstil' => [
        'name' => 'Текстиль',
        'image' => 'catalog/nordly/cat-tekstil.jpg',
        'desc' => 'Натуральный хлопок и лён спокойных молочных, песочных и оливковых оттенков для спальни, гостиной и ванной.',
        'meta_title' => 'Домашний текстиль — NORDLY',
        'meta_desc' => 'Пледы, полотенца, постельное бельё и скатерти из хлопка и льна в коллекции NORDLY.',
    ],
    'osveshchenie' => [
        'name' => 'Освещение',
        'image' => 'catalog/nordly/cat-osveshchenie.jpg',
        'desc' => 'Лампы и светильники с мягким тёплым светом для вечернего уюта и комфортного зонирования.',
        'meta_title' => 'Освещение для дома — NORDLY',
        'meta_desc' => 'Настольные лампы, ночники, подвесные светильники и торшеры NORDLY.',
    ],
    'hranenie' => [
        'name' => 'Хранение и организация',
        'image' => 'catalog/nordly/cat-hranenie.jpg',
        'desc' => 'Корзины, органайзеры и полки из дерева, бамбука и натурального текстиля для порядка в каждом уголке дома.',
        'meta_title' => 'Хранение и организация — NORDLY',
        'meta_desc' => 'Корзины, коробки, полки и органайзеры NORDLY для аккуратного хранения.',
    ],
];

$catIds = [];
$cSort = 1;
foreach ($categories as $slug => $cat) {
    $img = esc($db, $cat['image']);
    q($db, "INSERT INTO `" . DB_PREFIX . "category` (`image`, `parent_id`, `sort_order`, `status`) VALUES ('$img', 0, $cSort, 1)");
    $cid = (int)$db->insert_id;
    $n = esc($db, $cat['name']);
    $d = esc($db, '<p>' . $cat['desc'] . '</p>');
    $mt = esc($db, $cat['meta_title']);
    $md = esc($db, $cat['meta_desc']);
    q($db, "INSERT INTO `" . DB_PREFIX . "category_description` (`category_id`, `language_id`, `name`, `description`, `meta_title`, `meta_description`, `meta_keyword`) VALUES ($cid, $langId, '$n', '$d', '$mt', '$md', '')");
    q($db, "INSERT INTO `" . DB_PREFIX . "category_path` (`category_id`, `path_id`, `level`) VALUES ($cid, $cid, 0)");
    q($db, "INSERT INTO `" . DB_PREFIX . "category_to_store` (`category_id`, `store_id`) VALUES ($cid, 0)");
    q($db, "INSERT INTO `" . DB_PREFIX . "category_to_layout` (`category_id`, `store_id`, `layout_id`) VALUES ($cid, 0, 3)");
    $kwSlug = $slug === 'hranenie' ? 'hranenie-i-organizaciya' : $slug;
    $kwEsc = esc($db, $kwSlug);
    q($db, "INSERT INTO `" . DB_PREFIX . "seo_url` (`store_id`, `language_id`, `key`, `value`, `keyword`, `sort_order`) VALUES (0, $langId, 'path', '$cid', '$kwEsc', 0)");
    foreach ($allFilterIds as $fid) {
        q($db, "INSERT INTO `" . DB_PREFIX . "category_filter` (`category_id`, `filter_id`) VALUES ($cid, $fid)");
    }
    $catIds[$slug] = $cid;
    $cSort++;
}

$products = [
    // Декор (8)
    ['cat' => 'dekor', 'sku' => 'NRD-DEC-001', 'name' => 'Керамическая ваза LUNA', 'slug' => 'keramicheskaya-vaza-luna', 'price' => 8900, 'special' => null, 'qty' => 14, 'mfg' => 'NORDLY Studio', 'img' => 'catalog/nordly/luna.jpg', 'gallery' => ['catalog/nordly/luna-2.jpg'], 'filters' => ['mat_ceramic', 'col_milk'], 'desc' => 'Матовая керамическая ваза с плавным силуэтом в духе Japandi. Подходит для сухоцветов, живых веток и как самостоятельный акцент на консоли или обеденном столе.', 'attrs' => ['Матовая керамика', 'Молочный', 'Ø 14 × 24 см', 'Декор гостиной и спальни']],
    ['cat' => 'dekor', 'sku' => 'NRD-DEC-002', 'name' => 'Ароматическая свеча WOOD', 'slug' => 'aromaticheskaya-svecha-wood', 'price' => 4500, 'special' => null, 'qty' => 22, 'mfg' => 'KOTO Craft', 'img' => 'catalog/nordly/wood.jpg', 'gallery' => [], 'filters' => ['mat_ceramic', 'col_sand'], 'desc' => 'Соевая свеча в стакане из толстого янтарного стекла с мягким древесным ароматом кедра и сандала. Время горения — около 35 часов.', 'attrs' => ['Соевый воск, стекло', 'Янтарный / песочный', 'Ø 8 × 9 см, 200 г', 'Ароматизация и вечерний уют']],
    ['cat' => 'dekor', 'sku' => 'NRD-DEC-003', 'name' => 'Декоративная подушка SOFT', 'slug' => 'dekorativnaya-podushka-soft', 'price' => 6500, 'special' => null, 'qty' => 18, 'mfg' => 'NORDLY', 'img' => 'catalog/nordly/soft.jpg', 'gallery' => [], 'filters' => ['mat_textile', 'col_beige'], 'desc' => 'Прямоугольная подушка со съёмным чехлом из плотного умягчённого льна на скрытой молнии. Приятная фактура для дивана или кресла.', 'attrs' => ['100% лён, наполнитель холлофайбер', 'Тёплый бежевый', '45 × 45 см', 'Гостиная и зона отдыха']],
    ['cat' => 'dekor', 'sku' => 'NRD-DEC-004', 'name' => 'Настенные часы MINIMAL', 'slug' => 'nastennye-chasy-minimal', 'price' => 11900, 'special' => null, 'qty' => 9, 'mfg' => 'VIND Home', 'img' => 'catalog/nordly/minimal.jpg', 'gallery' => [], 'filters' => ['mat_wood', 'col_wood'], 'desc' => 'Бесшумные настенные часы с плавным ходом стрелок и лаконичным циферблатом без цифр. Корпус выполнен из светлого натурального дерева.', 'attrs' => ['Натуральное дерево, металл', 'Натуральное дерево', 'Ø 30 × 4 см', 'Гостиная, кухня, кабинет']],
    ['cat' => 'dekor', 'sku' => 'NRD-DEC-005', 'name' => 'Поднос декоративный TRAVERTINE', 'slug' => 'podnos-dekorativnyj-travertine', 'price' => 10900, 'special' => 9200, 'qty' => 11, 'mfg' => 'NORDLY Studio', 'img' => 'catalog/nordly/travertine.jpg', 'gallery' => [], 'filters' => ['mat_other', 'col_sand'], 'desc' => 'Декоративный поднос для хранения украшений, свечей и флаконов. Нежная природная текстура подчёркивает спокойную палитру интерьера.', 'attrs' => ['Натуральный камень / дерево', 'Песочный', '28 × 16 × 2,5 см', 'Сервировка и организация мелочей']],
    ['cat' => 'dekor', 'sku' => 'NRD-DEC-006', 'name' => 'Интерьерный постер HORIZON в раме', 'slug' => 'interernyj-poster-horizon-v-rame', 'price' => 10500, 'special' => null, 'qty' => 7, 'mfg' => 'NORDLY Studio', 'img' => 'catalog/nordly/horizon.jpg', 'gallery' => [], 'filters' => ['mat_wood', 'col_beige'], 'desc' => 'Минималистичная графика на плотной хлопковой бумаге, оформленная в тонкую раму из дуба с защитным стеклом.', 'attrs' => ['Массив дуба, бумага 250 г/м², стекло', 'Бежевый / светлый дуб', '40 × 50 см', 'Настенный декор']],
    ['cat' => 'dekor', 'sku' => 'NRD-DEC-007', 'name' => 'Скульптурная статуэтка ARCH', 'slug' => 'skulpturnaya-statuetka-arch', 'price' => 7400, 'special' => null, 'qty' => 12, 'mfg' => 'KOTO Craft', 'img' => 'catalog/nordly/arch.jpg', 'gallery' => [], 'filters' => ['mat_ceramic', 'col_milk'], 'desc' => 'Декоративный арт-объект в виде двойной арки с шероховатой тактильной поверхностью. Дополнит книжную полку или рабочий стол.', 'attrs' => ['Неглазурованная керамика', 'Молочный', '16 × 7 × 21 см', 'Акцентный декор полок и столов']],
    ['cat' => 'dekor', 'sku' => 'NRD-DEC-008', 'name' => 'Подсвечник керамический PILLAR', 'slug' => 'podsvechnik-keramicheskij-pillar', 'price' => 4600, 'special' => 3800, 'qty' => 16, 'mfg' => 'KOTO Craft', 'img' => 'catalog/nordly/pillar.jpg', 'gallery' => [], 'filters' => ['mat_ceramic', 'col_olive'], 'desc' => 'Лаконичный подсвечник для тонких столовых свечей с широким блюдцем-основанием, защищающим поверхность от капель воска.', 'attrs' => ['Керамика', 'Приглушённый оливковый', 'Ø 11 × 8 см', 'Сервировка и декор']],

    // Кухня (8)
    ['cat' => 'kuhnya', 'sku' => 'NRD-KIT-001', 'name' => 'Керамическая чашка MUG', 'slug' => 'keramicheskaya-chashka-mug', 'price' => 3200, 'special' => null, 'qty' => 30, 'mfg' => 'KOTO Craft', 'img' => 'catalog/nordly/mug.jpg', 'gallery' => [], 'filters' => ['mat_ceramic', 'col_milk'], 'desc' => 'Удобная чашка из толстостенной керамики объёмом 320 мл, которая долго сохраняет тепло кофе или чая. Подходит для посудомоечной машины.', 'attrs' => ['Каменная керамика', 'Молочный', 'Ø 8,5 × 9,5 см (320 мл)', 'Подача горячих напитков']],
    ['cat' => 'kuhnya', 'sku' => 'NRD-KIT-002', 'name' => 'Набор тарелок STONE', 'slug' => 'nabor-tarelok-stone', 'price' => 14500, 'special' => null, 'qty' => 10, 'mfg' => 'NORDLY Studio', 'img' => 'catalog/nordly/stone.jpg', 'gallery' => ['catalog/nordly/stone-2.jpg'], 'filters' => ['mat_ceramic', 'col_sand'], 'desc' => 'Комплект из 4 обеденных тарелок с невысоким бортом и живой матовой глазурью. Универсальный диаметр 26 см для повседневной и праздничной сервировки.', 'attrs' => ['Каменная керамика', 'Песочный', 'Ø 26 см (4 шт.)', 'Сервировка основных блюд']],
    ['cat' => 'kuhnya', 'sku' => 'NRD-KIT-003', 'name' => 'Разделочная доска OAK', 'slug' => 'razdelochnaya-doska-oak', 'price' => 8400, 'special' => null, 'qty' => 15, 'mfg' => 'VIND Home', 'img' => 'catalog/nordly/oak.jpg', 'gallery' => [], 'filters' => ['mat_wood', 'col_wood'], 'desc' => 'Прочная разделочная и сервировочная доска из массива дуба, пропитанная пищевым минеральным маслом.', 'attrs' => ['Массив дуба', 'Натуральное дерево', '38 × 22 × 2 см', 'Нарезка и подача закусок']],
    ['cat' => 'kuhnya', 'sku' => 'NRD-KIT-004', 'name' => 'Заварочный чайник KYOTO', 'slug' => 'zavarochnyj-chajnik-kyoto', 'price' => 13500, 'special' => 11200, 'qty' => 8, 'mfg' => 'KOTO Craft', 'img' => 'catalog/nordly/kyoto.jpg', 'gallery' => [], 'filters' => ['mat_ceramic', 'col_graphite'], 'desc' => 'Керамический чайник объёмом 750 мл с деревянной ручкой и съёмным ситечком из нержавеющей стали.', 'attrs' => ['Керамика, дерево, сталь', 'Графит', 'Ø 13 × 14 см (750 мл)', 'Заваривание листового чая']],
    ['cat' => 'kuhnya', 'sku' => 'NRD-KIT-005', 'name' => 'Банка для сыпучих продуктов SEAL', 'slug' => 'banka-dlya-sypuchih-produktov-seal', 'price' => 4200, 'special' => null, 'qty' => 20, 'mfg' => 'NORDLY', 'img' => 'catalog/nordly/seal.jpg', 'gallery' => [], 'filters' => ['mat_ceramic', 'col_wood'], 'desc' => 'Ёмкость из боросиликатного стекла с бамбуковой крышкой и силиконовым уплотнителем для хранения круп, кофе или специй.', 'attrs' => ['Боросиликатное стекло, бамбук', 'Прозрачный / дерево', 'Ø 10 × 16 см (1000 мл)', 'Хранение сыпучих продуктов']],
    ['cat' => 'kuhnya', 'sku' => 'NRD-KIT-006', 'name' => 'Набор пиал BOWL (2 шт.)', 'slug' => 'nabor-pial-bowl-2-sht', 'price' => 5800, 'special' => null, 'qty' => 19, 'mfg' => 'KOTO Craft', 'img' => 'catalog/nordly/bowl.jpg', 'gallery' => [], 'filters' => ['mat_ceramic', 'col_beige'], 'desc' => 'Две глубокие керамические пиалы для супов, боулов, салатов и завтраков. Приятная матовая внешняя фактура.', 'attrs' => ['Каменная керамика', 'Бежевый', 'Ø 15 × 7 см (550 мл)', 'Подача завтраков и супов']],
    ['cat' => 'kuhnya', 'sku' => 'NRD-KIT-007', 'name' => 'Графин для воды PURE', 'slug' => 'grafin-dlya-vody-pure', 'price' => 6900, 'special' => null, 'qty' => 13, 'mfg' => 'VIND Home', 'img' => 'catalog/nordly/pure.jpg', 'gallery' => [], 'filters' => ['mat_ceramic', 'col_milk'], 'desc' => 'Лёгкий стеклянный графин с пробковой крышкой для воды, лимонадов и холодного чая. Удобно помещается в дверцу холодильника.', 'attrs' => ['Стекло, натуральная пробка', 'Прозрачный', 'Ø 9 × 26 см (1100 мл)', 'Подача воды и напитков']],
    ['cat' => 'kuhnya', 'sku' => 'NRD-KIT-008', 'name' => 'Маслёнка керамическая BUTTER', 'slug' => 'maslenka-keramicheskaya-butter', 'price' => 5400, 'special' => null, 'qty' => 11, 'mfg' => 'NORDLY', 'img' => 'catalog/nordly/butter.jpg', 'gallery' => [], 'filters' => ['mat_ceramic', 'col_milk'], 'desc' => 'Минималистичная маслёнка с крышкой из натурального дерева, которая также может использоваться как мини-доска при подаче.', 'attrs' => ['Керамика, бамбук', 'Молочный / дерево', '16 × 11 × 7 см', 'Хранение и подача сливочного масла']],

    // Текстиль (6)
    ['cat' => 'tekstil', 'sku' => 'NRD-TEX-001', 'name' => 'Хлопковый плед CLOUD', 'slug' => 'hlopkovyj-pled-cloud', 'price' => 12900, 'special' => null, 'qty' => 12, 'mfg' => 'NORDLY', 'img' => 'catalog/nordly/cloud.jpg', 'gallery' => ['catalog/nordly/cloud-2.jpg'], 'filters' => ['mat_textile', 'col_beige'], 'desc' => 'Лёгкий вафельный плед из 100% органического хлопка. Дышащая объёмная ткань дарит мягкое тепло в любое время года.', 'attrs' => ['100% органический хлопок', 'Тёплый бежевый', '150 × 200 см', 'Гостиная и спальня']],
    ['cat' => 'tekstil', 'sku' => 'NRD-TEX-002', 'name' => 'Набор банных полотенец LINEN (2 шт.)', 'slug' => 'nabor-bannyh-polotenec-linen-2-sht', 'price' => 9800, 'special' => null, 'qty' => 16, 'mfg' => 'NORDLY', 'img' => 'catalog/nordly/linen.jpg', 'gallery' => [], 'filters' => ['mat_textile', 'col_sand'], 'desc' => 'Комплект из двух мягких полотенец для лица и тела из смеси хлопка и льна с петелькой для подвешивания.', 'attrs' => ['70% хлопок, 30% лён', 'Песочный', '50×90 см и 70×140 см', 'Ванная комната']],
    ['cat' => 'tekstil', 'sku' => 'NRD-TEX-003', 'name' => 'Комплект постельного белья CALM', 'slug' => 'komplekt-postelnogo-belya-calm', 'price' => 33500, 'special' => 28900, 'qty' => 6, 'mfg' => 'NORDLY Studio', 'img' => 'catalog/nordly/calm.jpg', 'gallery' => [], 'filters' => ['mat_textile', 'col_olive'], 'desc' => 'Двуспальный комплект из умягчённого хлопкового перкаля: пододеяльник на пуговицах, простыня и две наволочки.', 'attrs' => ['100% хлопок-перкаль', 'Приглушённый оливковый', 'Пододеяльник 200×220 см, простыня 240×260 см, 2 наволочки 50×70 см', 'Спальня']],
    ['cat' => 'tekstil', 'sku' => 'NRD-TEX-004', 'name' => 'Льняная скатерть TABLE', 'slug' => 'lnyanaya-skatert-table', 'price' => 13400, 'special' => null, 'qty' => 9, 'mfg' => 'VIND Home', 'img' => 'catalog/nordly/table.jpg', 'gallery' => [], 'filters' => ['mat_textile', 'col_beige'], 'desc' => 'Благородная скатерть из плотного мытого льна, не требующая идеальной глажки — естественные складки подчёркивают фактуру ткани.', 'attrs' => ['100% умягчённый лён', 'Бежевый', '150 × 240 см', 'Сервировка обеденного стола']],
    ['cat' => 'tekstil', 'sku' => 'NRD-TEX-005', 'name' => 'Стёганое покрывало DUNE', 'slug' => 'steganoe-pokryvalo-dune', 'price' => 21500, 'special' => null, 'qty' => 5, 'mfg' => 'NORDLY', 'img' => 'catalog/nordly/dune.jpg', 'gallery' => [], 'filters' => ['mat_textile', 'col_milk'], 'desc' => 'Двустороннее стёганое покрывало с тонкой линейной простёжкой. Аккуратно застилает кровать или широкий диван.', 'attrs' => ['Хлопок, синтепон 100 г/м²', 'Молочный', '220 × 240 см', 'Спальня и гостиная']],
    ['cat' => 'tekstil', 'sku' => 'NRD-TEX-006', 'name' => 'Набор кухонных полотенец WAFFLE (3 шт.)', 'slug' => 'nabor-kuhonnyh-polotenec-waffle-3-sht', 'price' => 4900, 'special' => null, 'qty' => 24, 'mfg' => 'NORDLY', 'img' => 'catalog/nordly/waffle.jpg', 'gallery' => [], 'filters' => ['mat_textile', 'col_sand'], 'desc' => 'Практичный набор из трёх вафельных кухонных полотенец, которые быстро впитывают влагу и быстро сохнут.', 'attrs' => ['100% хлопок', 'Песочный / оливковый / молочный', '45 × 65 см (3 шт.)', 'Кухня']],

    // Освещение (5)
    ['cat' => 'osveshchenie', 'sku' => 'NRD-LGT-001', 'name' => 'Настольная лампа NORA', 'slug' => 'nastolnaya-lampa-nora', 'price' => 19900, 'special' => null, 'qty' => 8, 'mfg' => 'NORDLY Studio', 'img' => 'catalog/nordly/nora.jpg', 'gallery' => ['catalog/nordly/nora-2.jpg'], 'filters' => ['mat_ceramic', 'col_milk'], 'desc' => 'Настольная лампа с округлым керамическим основанием и тканевым абажуром из льна, создающим мягкое рассеянное свечение.', 'attrs' => ['Керамика, лён', 'Молочный / бежевый', 'Ø 26 × 38 см, цоколь E27', 'Прикроватная тумба, гостиная']],
    ['cat' => 'osveshchenie', 'sku' => 'NRD-LGT-002', 'name' => 'Ночник с тёплым светом GLOW', 'slug' => 'nochnik-s-teplym-svetom-glow', 'price' => 11500, 'special' => null, 'qty' => 14, 'mfg' => 'VIND Home', 'img' => 'catalog/nordly/glow.jpg', 'gallery' => [], 'filters' => ['mat_other', 'col_sand'], 'desc' => 'Компактный ночник из матового молочного стекла на деревянной подставке с сенсорным диммером и тёплым светом 2700K.', 'attrs' => ['Матовое стекло, ясень', 'Молочный / светлое дерево', 'Ø 15 × 17 см, USB-C', 'Спальня и детская']],
    ['cat' => 'osveshchenie', 'sku' => 'NRD-LGT-003', 'name' => 'Подвесной светильник DOME', 'slug' => 'podvesnoj-svetilnik-dome', 'price' => 28900, 'special' => 24900, 'qty' => 5, 'mfg' => 'NORDLY Studio', 'img' => 'catalog/nordly/dome.jpg', 'gallery' => [], 'filters' => ['mat_other', 'col_graphite'], 'desc' => 'Лаконичный подвесной светильник с матовым металлическим плафоном и текстильным шнуром регулируемой длины.', 'attrs' => ['Матовый алюминий, текстильный кабель', 'Графит', 'Ø 36 × 22 см, кабель 150 см', 'Освещение обеденной зоны']],
    ['cat' => 'osveshchenie', 'sku' => 'NRD-LGT-004', 'name' => 'Торшер минималистичный LINE', 'slug' => 'torsher-minimalistichnyj-line', 'price' => 34500, 'special' => null, 'qty' => 4, 'mfg' => 'VIND Home', 'img' => 'catalog/nordly/line.jpg', 'gallery' => [], 'filters' => ['mat_other', 'col_olive'], 'desc' => 'Стройный напольный светильник с поворотным плафоном для чтения и уютного бокового освещения в гостиной.', 'attrs' => ['Окрашенная сталь, латунные детали', 'Оливковый / графит', 'Ø 28 × 152 см', 'Гостиная и зона чтения']],
    ['cat' => 'osveshchenie', 'sku' => 'NRD-LGT-005', 'name' => 'Декоративная гирлянда WARM LIGHT', 'slug' => 'dekorativnaya-girlyanda-warm-light', 'price' => 5200, 'special' => null, 'qty' => 20, 'mfg' => 'NORDLY', 'img' => 'catalog/nordly/warm-light.jpg', 'gallery' => [], 'filters' => ['mat_textile', 'col_milk'], 'desc' => 'Светодиодная гирлянда с 20 хлопковыми шариками мягкого тёплого свечения. Работает от USB или батареек AA.', 'attrs' => ['Хлопковая нить, LED', 'Молочный / песочный', 'Длина 3 м (20 ламп)', 'Декор полок, зеркал и спальни']],

    // Хранение и организация (5)
    ['cat' => 'hranenie', 'sku' => 'NRD-STR-001', 'name' => 'Деревянный органайзер GRID', 'slug' => 'derevyannyj-organajzer-grid', 'price' => 7900, 'special' => null, 'qty' => 15, 'mfg' => 'VIND Home', 'img' => 'catalog/nordly/grid.jpg', 'gallery' => [], 'filters' => ['mat_wood', 'col_wood'], 'desc' => 'Настольный органайзер со съёмными перегородками из бамбука для канцелярии, гаджетов и мелочей на рабочем столе.', 'attrs' => ['Натуральный бамбук', 'Натуральное дерево', '26 × 16 × 10 см', 'Рабочий стол и прихожая']],
    ['cat' => 'hranenie', 'sku' => 'NRD-STR-002', 'name' => 'Корзина для хранения WAVE', 'slug' => 'korzina-dlya-hraneniya-wave', 'price' => 9500, 'special' => null, 'qty' => 13, 'mfg' => 'NORDLY', 'img' => 'catalog/nordly/wave.jpg', 'gallery' => [], 'filters' => ['mat_textile', 'col_sand'], 'desc' => 'Плетёная корзина из хлопкового шнура и джута с удобными ручками. Держит форму, подходит для пледов, журналов и белья.', 'attrs' => ['Хлопковый шнур, джут', 'Песочный / молочный', 'Ø 35 × 32 см', 'Хранение пледов и вещей']],
    ['cat' => 'hranenie', 'sku' => 'NRD-STR-003', 'name' => 'Коробка для хранения с крышкой BOX', 'slug' => 'korobka-dlya-hraneniya-s-kryshkoj-box', 'price' => 5600, 'special' => null, 'qty' => 18, 'mfg' => 'NORDLY', 'img' => 'catalog/nordly/box.jpg', 'gallery' => [], 'filters' => ['mat_textile', 'col_beige'], 'desc' => 'Складной тканевый короб с жёсткими стенками и крышкой, защищающей содержимое от пыли. Помещается на стандартные полки стеллажей.', 'attrs' => ['Плотный льняной текстиль, картон', 'Бежевый', '33 × 33 × 28 см', 'Гардероб и стеллажи']],
    ['cat' => 'hranenie', 'sku' => 'NRD-STR-004', 'name' => 'Настенная полка SHELF 60', 'slug' => 'nastennaya-polka-shelf-60', 'price' => 14900, 'special' => 12400, 'qty' => 7, 'mfg' => 'VIND Home', 'img' => 'catalog/nordly/shelf.jpg', 'gallery' => [], 'filters' => ['mat_wood', 'col_wood'], 'desc' => 'Прямая настенная полка из массива дуба со скрытым креплением в комплекте. Выдерживает нагрузку до 12 кг.', 'attrs' => ['Массив дуба', 'Натуральное дерево', '60 × 18 × 3 см', 'Хранение книг и декора']],
    ['cat' => 'hranenie', 'sku' => 'NRD-STR-005', 'name' => 'Органайзер для ванной TRAY', 'slug' => 'organajzer-dlya-vannoj-tray', 'price' => 6200, 'special' => null, 'qty' => 3, 'mfg' => 'NORDLY Studio', 'img' => 'catalog/nordly/tray.jpg', 'gallery' => [], 'filters' => ['mat_wood', 'col_wood'], 'desc' => 'Влагостойкий поднос-органайзер из термообработанного бамбука для дозаторов, щёток и уходовых средств в ванной.', 'attrs' => ['Влагостойкий бамбук', 'Натуральное дерево', '24 × 12 × 3 см', 'Ванная комната и туалетный столик']],
];

$featuredProductIds = [];
$featuredTargets = [
    'NRD-DEC-001', 'NRD-LGT-001', 'NRD-TEX-001', 'NRD-KIT-002',
    'NRD-STR-002', 'NRD-DEC-005', 'NRD-KIT-004', 'NRD-LGT-003',
];

$pSort = 1;
foreach ($products as $p) {
    $model = esc($db, $p['sku']);
    $img = esc($db, $p['img']);
    $mfgId = $mfgIds[$p['mfg']];
    $price = number_format((float)$p['price'], 4, '.', '');
    $qty = (int)$p['qty'];

    q($db, "INSERT INTO `" . DB_PREFIX . "product` (`model`, `location`, `variant`, `override`, `quantity`, `stock_status_id`, `image`, `manufacturer_id`, `shipping`, `price`, `points`, `tax_class_id`, `date_available`, `weight`, `weight_class_id`, `length`, `width`, `height`, `length_class_id`, `subtract`, `minimum`, `rating`, `sort_order`, `status`, `date_added`, `date_modified`) VALUES ('$model', '', '', '', $qty, 7, '$img', $mfgId, 1, '$price', 0, 0, '2026-01-01', 1.00000000, 1, 20.00000000, 20.00000000, 20.00000000, 1, 1, 1, 5, $pSort, 1, NOW(), NOW())");
    $pid = (int)$db->insert_id;

    if (in_array($p['sku'], $featuredTargets, true)) {
        $featuredProductIds[] = (string)$pid;
    }

    $nameEsc = esc($db, $p['name']);
    $descEsc = esc($db, '<p>' . $p['desc'] . '</p>');
    $mtEsc = esc($db, $p['name'] . ' — купить в NORDLY');
    $mdEsc = esc($db, $p['desc']);
    q($db, "INSERT INTO `" . DB_PREFIX . "product_description` (`product_id`, `language_id`, `name`, `description`, `tag`, `meta_title`, `meta_description`, `meta_keyword`) VALUES ($pid, $langId, '$nameEsc', '$descEsc', 'nordly', '$mtEsc', '$mdEsc', '')");

    q($db, "INSERT INTO `" . DB_PREFIX . "product_code` (`product_id`, `code`, `value`) VALUES ($pid, 'SKU', '$model')");
    q($db, "INSERT INTO `" . DB_PREFIX . "product_to_store` (`product_id`, `store_id`) VALUES ($pid, 0)");
    q($db, "INSERT INTO `" . DB_PREFIX . "product_to_category` (`product_id`, `category_id`) VALUES ($pid, {$catIds[$p['cat']]})");
    q($db, "INSERT INTO `" . DB_PREFIX . "product_to_layout` (`product_id`, `store_id`, `layout_id`) VALUES ($pid, 0, 2)");

    $slugEsc = esc($db, $p['slug']);
    q($db, "INSERT INTO `" . DB_PREFIX . "seo_url` (`store_id`, `language_id`, `key`, `value`, `keyword`, `sort_order`) VALUES (0, $langId, 'product_id', '$pid', '$slugEsc', 0)");

    foreach ($p['gallery'] as $gIdx => $gImg) {
        $gEsc = esc($db, $gImg);
        q($db, "INSERT INTO `" . DB_PREFIX . "product_image` (`product_id`, `image`, `sort_order`) VALUES ($pid, '$gEsc', " . ($gIdx + 1) . ")");
    }

    $effectivePrice = $p['special'] !== null ? (float)$p['special'] : (float)$p['price'];
    $priceFilterKey = $effectivePrice < 5000 ? 'price_low' : ($effectivePrice <= 12000 ? 'price_mid' : 'price_high');
    $productFilters = array_unique(array_merge($p['filters'], [$priceFilterKey]));
    foreach ($productFilters as $fKey) {
        if (isset($filterIds[$fKey])) {
            q($db, "INSERT INTO `" . DB_PREFIX . "product_filter` (`product_id`, `filter_id`) VALUES ($pid, {$filterIds[$fKey]})");
        }
    }

    if ($p['special'] !== null) {
        $specPrice = number_format((float)$p['special'], 4, '.', '');
        q($db, "INSERT INTO `" . DB_PREFIX . "product_discount` (`product_id`, `customer_group_id`, `quantity`, `priority`, `price`, `type`, `special`, `date_start`, `date_end`) VALUES ($pid, 1, 1, 1, '$specPrice', 'F', 1, '0000-00-00', '0000-00-00')");
    }

    $attrOrder = ['material', 'color', 'dimensions', 'purpose'];
    foreach ($attrOrder as $aIdx => $aKey) {
        $aVal = esc($db, $p['attrs'][$aIdx]);
        q($db, "INSERT INTO `" . DB_PREFIX . "product_attribute` (`product_id`, `attribute_id`, `language_id`, `text`) VALUES ($pid, {$attrIds[$aKey]}, $langId, '$aVal')");
    }

    $pSort++;
}

$infos = [
    [
        'title' => 'О магазине',
        'slug' => 'o-magazine',
        'meta_title' => 'О магазине NORDLY — Home & Lifestyle Store',
        'meta_desc' => 'Философия NORDLY, скандинавский минимализм и эстетика Japandi.',
        'body' => '<p><strong>NORDLY — Home &amp; Lifestyle Store</strong> — магазин предметов для дома, кухни, текстиля, освещения и систем хранения. Слоган бренда — «Пространство для жизни».</p>
<p>Ассортимент вдохновлён скандинавским минимализмом и эстетикой Japandi: спокойные природные оттенки, натуральные материалы, лаконичные формы и продуманная функциональность без лишнего визуального шума.</p>',
    ],
    [
        'title' => 'Доставка и оплата',
        'slug' => 'dostavka-i-oplata',
        'meta_title' => 'Доставка и оплата — NORDLY',
        'meta_desc' => 'Способы получения и оплаты заказов в магазине NORDLY.',
        'body' => '<p>Мы предлагаем удобные способы получения и оплаты заказов по г. Алматы.</p>
<h4>Способы получения</h4>
<ul>
<li><strong>Самовывоз</strong> — бесплатно (0 ₸), пункт выдачи в г. Алматы, ул. Примерная, д. 12.</li>
<li><strong>Курьерская доставка</strong> — фиксированная стоимость доставки по городу 1 500 ₸.</li>
</ul>
<h4>Способы оплаты</h4>
<ul>
<li><strong>Оплата при получении</strong> — наличными или картой курьеру либо в пункте выдачи.</li>
<li><strong>Оплата по счёту / переводом</strong> — менеджер направит реквизиты после подтверждения заказа.</li>
</ul>',
    ],
    [
        'title' => 'Политика конфиденциальности',
        'slug' => 'politika-konfidencialnosti',
        'meta_title' => 'Политика конфиденциальности — NORDLY',
        'meta_desc' => 'Условия обработки персональных данных покупателей магазина NORDLY.',
        'body' => '<p>Интернет-магазин <strong>NORDLY</strong> бережно относится к конфиденциальности данных своих покупателей.</p>
<p>Контактные данные, указанные при оформлении заказа или регистрации (имя, телефон, электронная почта, адрес доставки), используются исключительно для обработки заказа, уточнения деталей доставки и обратной связи.</p>',
    ],
];

foreach ($infos as $idx => $info) {
    q($db, "INSERT INTO `" . DB_PREFIX . "information` (`sort_order`, `status`) VALUES (" . ($idx + 1) . ", 1)");
    $iid = (int)$db->insert_id;
    $tEsc = esc($db, $info['title']);
    $bEsc = esc($db, $info['body']);
    $mtEsc = esc($db, $info['meta_title']);
    $mdEsc = esc($db, $info['meta_desc']);
    q($db, "INSERT INTO `" . DB_PREFIX . "information_description` (`information_id`, `language_id`, `title`, `description`, `meta_title`, `meta_description`, `meta_keyword`) VALUES ($iid, $langId, '$tEsc', '$bEsc', '$mtEsc', '$mdEsc', '')");
    q($db, "INSERT INTO `" . DB_PREFIX . "information_to_store` (`information_id`, `store_id`) VALUES ($iid, 0)");
    q($db, "INSERT INTO `" . DB_PREFIX . "information_to_layout` (`information_id`, `store_id`, `layout_id`) VALUES ($iid, 0, 11)");
    $sEsc = esc($db, $info['slug']);
    q($db, "INSERT INTO `" . DB_PREFIX . "seo_url` (`store_id`, `language_id`, `key`, `value`, `keyword`, `sort_order`) VALUES (0, $langId, 'information_id', '$iid', '$sEsc', 0)");
}

q($db, "INSERT INTO `" . DB_PREFIX . "seo_url` (`store_id`, `language_id`, `key`, `value`, `keyword`, `sort_order`) VALUES (0, $langId, 'route', 'extension/nordly/product/catalog', 'katalog', -1)");
q($db, "INSERT INTO `" . DB_PREFIX . "seo_url` (`store_id`, `language_id`, `key`, `value`, `keyword`, `sort_order`) VALUES (0, $langId, 'route', 'information/contact', 'kontakty', -1)");

q($db, "DELETE FROM `" . DB_PREFIX . "module` WHERE `code` = 'opencart.featured'");
$featuredSetting = json_encode([
    'name' => 'Популярные товары NORDLY',
    'product_name' => '',
    'product' => $featuredProductIds,
    'axis' => 'horizontal',
    'limit' => '8',
    'width' => '600',
    'height' => '600',
    'status' => '1',
], JSON_UNESCAPED_UNICODE);
$fsEsc = esc($db, $featuredSetting);
q($db, "INSERT INTO `" . DB_PREFIX . "module` (`name`, `code`, `setting`) VALUES ('Популярные товары NORDLY', 'opencart.featured', '$fsEsc')");
$featuredModuleId = (int)$db->insert_id;

q($db, "DELETE FROM `" . DB_PREFIX . "layout_module` WHERE `layout_id` IN (1, 3)");
q($db, "INSERT INTO `" . DB_PREFIX . "layout_module` (`layout_id`, `code`, `position`, `sort_order`) VALUES (1, 'opencart.featured.$featuredModuleId', 'content_top', 1)");
q($db, "INSERT INTO `" . DB_PREFIX . "layout_module` (`layout_id`, `code`, `position`, `sort_order`) VALUES (3, 'opencart.category', 'column_left', 1)");
q($db, "INSERT INTO `" . DB_PREFIX . "layout_module` (`layout_id`, `code`, `position`, `sort_order`) VALUES (3, 'opencart.filter', 'column_left', 2)");

$catLayoutRes = q($db, "SELECT `layout_id` FROM `" . DB_PREFIX . "layout_route` WHERE `route` = 'extension/nordly/product/catalog' LIMIT 1");
if ($catLayoutRes->num_rows > 0) {
    $catalogLayoutId = (int)$catLayoutRes->fetch_assoc()['layout_id'];
} else {
    q($db, "INSERT INTO `" . DB_PREFIX . "layout` (`name`) VALUES ('Catalog All')");
    $catalogLayoutId = (int)$db->insert_id;
    q($db, "INSERT INTO `" . DB_PREFIX . "layout_route` (`layout_id`, `store_id`, `route`) VALUES ($catalogLayoutId, 0, 'extension/nordly/product/catalog')");
}
q($db, "DELETE FROM `" . DB_PREFIX . "layout_module` WHERE `layout_id` = $catalogLayoutId");
q($db, "INSERT INTO `" . DB_PREFIX . "layout_module` (`layout_id`, `code`, `position`, `sort_order`) VALUES ($catalogLayoutId, 'opencart.category', 'column_left', 1)");
q($db, "INSERT INTO `" . DB_PREFIX . "layout_module` (`layout_id`, `code`, `position`, `sort_order`) VALUES ($catalogLayoutId, 'opencart.filter', 'column_left', 2)");

echo "Seed complete: langId=$langId, zoneId=$zoneId, categories=" . count($catIds) . ", products=" . count($products) . "\n";
