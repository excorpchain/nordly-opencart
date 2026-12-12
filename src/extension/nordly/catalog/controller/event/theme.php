<?php
namespace Opencart\Catalog\Controller\Extension\Nordly\Event;

class Theme extends \Opencart\System\Engine\Controller {
	private function isEnabled(): bool {
		return (bool)$this->config->get('theme_nordly_status');
	}

	public function onView(string &$route, array &$data, string &$code): void {
		if (!$this->isEnabled() || str_starts_with($route, 'extension/')) {
			return;
		}

		$candidate = DIR_EXTENSION . 'nordly/catalog/view/template/' . $route . '.twig';
		if (is_file($candidate)) {
			$route = 'extension/nordly/' . $route;
		}
	}

	public function onHeader(string &$route, array &$data, string &$code): void {
		if (!$this->isEnabled()) {
			return;
		}

		$data['styles'][] = [
			'href'  => 'https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;500;600&family=Manrope:wght@400;500;600&display=swap',
			'rel'   => 'stylesheet',
			'media' => 'screen'
		];
		$data['styles'][] = [
			'href'  => 'extension/nordly/catalog/view/stylesheet/nordly.css?v=3',
			'rel'   => 'stylesheet',
			'media' => 'screen'
		];

		$lang = $this->config->get('config_language');
		$data['nordly_catalog'] = $this->url->link('extension/nordly/product/catalog', 'language=' . $lang);
		$data['nordly_about'] = $this->url->link('information/information', 'language=' . $lang . '&information_id=1');
		$data['nordly_delivery'] = $this->url->link('information/information', 'language=' . $lang . '&information_id=2');
		$data['nordly_contact'] = $this->url->link('information/contact', 'language=' . $lang);

		$this->load->model('catalog/category');
		$this->load->model('catalog/product');

		$data['nordly_categories'] = [];
		foreach ($this->model_catalog_category->getCategories(0) as $category) {
			$data['nordly_categories'][] = [
				'name' => $category['name'],
				'href' => $this->url->link('product/category', 'language=' . $lang . '&path=' . $category['category_id'])
			];
		}

		if ($this->customer->isLogged()) {
			$this->load->model('account/wishlist');
			$data['nordly_wishlist_count'] = $this->model_account_wishlist->getTotalWishlist($this->customer->getId());
		} else {
			$data['nordly_wishlist_count'] = isset($this->session->data['wishlist']) ? count($this->session->data['wishlist']) : 0;
		}
	}

	public function onFooter(string &$route, array &$data, string &$code): void {
		if (!$this->isEnabled()) {
			return;
		}

		$lang = $this->config->get('config_language');
		$data['nordly_name'] = $this->config->get('config_name');
		$data['nordly_address'] = nl2br((string)$this->config->get('config_address'));
		$data['nordly_telephone'] = $this->config->get('config_telephone');
		$data['nordly_email'] = $this->config->get('config_email');
		$data['nordly_open'] = $this->config->get('config_open');
		$data['nordly_catalog'] = $this->url->link('extension/nordly/product/catalog', 'language=' . $lang);

		$this->load->model('catalog/category');
		$data['nordly_categories'] = [];
		foreach ($this->model_catalog_category->getCategories(0) as $category) {
			$data['nordly_categories'][] = [
				'name' => $category['name'],
				'href' => $this->url->link('product/category', 'language=' . $lang . '&path=' . $category['category_id'])
			];
		}
	}

	public function onHome(string &$route, array &$data, string &$code): void {
		if (!$this->isEnabled()) {
			return;
		}

		$lang = $this->config->get('config_language');
		$this->load->model('catalog/category');
		$this->load->model('catalog/product');
		$this->load->model('tool/image');

		$data['nordly_hero_image'] = 'image/catalog/nordly/hero-nordly.jpg';
		$data['nordly_catalog'] = $this->url->link('extension/nordly/product/catalog', 'language=' . $lang);
		$data['nordly_about'] = $this->url->link('information/information', 'language=' . $lang . '&information_id=1');
		$data['nordly_delivery'] = $this->url->link('information/information', 'language=' . $lang . '&information_id=2');

		$data['nordly_categories'] = [];
		foreach ($this->model_catalog_category->getCategories(0) as $category) {
			$thumb = $category['image']
				? $this->model_tool_image->resize(html_entity_decode($category['image'], ENT_QUOTES, 'UTF-8'), 600, 450)
				: $this->model_tool_image->resize('placeholder.png', 600, 450);

			$total = $this->model_catalog_product->getTotalProducts(['filter_category_id' => $category['category_id']]);

			$data['nordly_categories'][] = [
				'name'  => $category['name'],
				'count' => $total,
				'thumb' => $thumb,
				'href'  => $this->url->link('product/category', 'language=' . $lang . '&path=' . $category['category_id'])
			];
		}

		$data['nordly_advantages'] = [
			['title' => 'Спокойная эстетика', 'text' => 'Выверенная палитра и лаконичные формы в духе скандинавского минимализма и Japandi.'],
			['title' => 'Природные материалы', 'text' => 'Керамика, массив дуба, бамбук, органический хлопок и умягчённый лён.'],
			['title' => 'Продуманное хранение', 'text' => 'Функциональные детали для кухни, гостиной, спальни и рабочего пространства.'],
			['title' => 'Удобное получение', 'text' => 'Бесплатный самовывоз в Алматы и бережная курьерская доставка до двери.']
		];
	}

	public function onThumb(string &$route, array &$data, string &$code): void {
		if (!$this->isEnabled() || empty($data['product_id'])) {
			return;
		}

		$this->load->model('catalog/product');
		$info = $this->model_catalog_product->getProduct((int)$data['product_id']);
		if (!$info) {
			return;
		}

		$data['sku'] = $info['model'];
		$data['in_stock'] = (int)$info['quantity'] > 0;
		$data['stock_label'] = $data['in_stock'] ? 'В наличии' : 'Нет в наличии';

		if ((float)$info['special'] > 0 && (float)$info['price'] > 0) {
			$data['discount_percent'] = (int)round((1 - ((float)$info['special'] / (float)$info['price'])) * 100);
		} else {
			$data['discount_percent'] = 0;
		}
	}

	public function onProduct(string &$route, array &$data, string &$code): void {
		if (!$this->isEnabled() || empty($data['product_id'])) {
			return;
		}

		$this->load->model('catalog/product');
		$info = $this->model_catalog_product->getProduct((int)$data['product_id']);
		if (!$info) {
			return;
		}

		$data['sku'] = $info['model'];
		$data['quantity_available'] = (int)$info['quantity'];
		$data['in_stock'] = (int)$info['quantity'] > 0;
		$data['stock_text'] = $data['in_stock']
			? 'В наличии (' . (int)$info['quantity'] . ' шт.)'
			: 'Нет в наличии';
	}

	public function onCheckoutRegister(string &$route, array &$data, string &$code): void {
		if (!$this->isEnabled()) {
			return;
		}

		if (!isset($this->session->data['customer']['customer_id']) && !empty($data['config_checkout_guest'])) {
			$data['account'] = 0;
		}

		if (empty($data['shipping_country_id'])) {
			$data['shipping_country_id'] = (int)$this->config->get('config_country_id');
		}
		if (empty($data['shipping_zone_id'])) {
			$data['shipping_zone_id'] = (int)$this->config->get('config_zone_id');
		}
	}

	public function onCheckoutSuccessController(): void {
		if (isset($this->session->data['order_id'])) {
			$this->session->data['nordly_last_order_id'] = (int)$this->session->data['order_id'];
		}
	}

	public function onSuccessView(string &$route, array &$data, string &$code): void {
		if (!$this->isEnabled()) {
			return;
		}

		if (!empty($this->session->data['nordly_last_order_id'])) {
			$data['nordly_order_id'] = (int)$this->session->data['nordly_last_order_id'];
			unset($this->session->data['nordly_last_order_id']);
		} else {
			$data['nordly_order_id'] = 0;
		}

		$data['nordly_catalog'] = $this->url->link('extension/nordly/product/catalog', 'language=' . $this->config->get('config_language'));
	}

	public function onOrderHistory(string &$route, array &$args): void {
		$order_id = (int)($args[0] ?? 0);
		$order_status_id = (int)($args[1] ?? 0);
		$comment = trim((string)($args[2] ?? ''));
		$notify = !empty($args[3]) ? 'yes' : 'no';

		$line = sprintf(
			"[%s] order_id=%d status_id=%d notify=%s comment=%s\n",
			date('Y-m-d H:i:s'),
			$order_id,
			$order_status_id,
			$notify,
			str_replace(["\r", "\n"], ' ', $comment)
		);
		file_put_contents(DIR_LOGS . 'mail.log', $line, FILE_APPEND | LOCK_EX);
	}

	public function onShippingLanguage(string &$route, string &$prefix, string &$code, array &$output): void {
		if (str_contains($route, 'shipping/pickup')) {
			$this->language->set('heading_title', 'Самовывоз');
			$this->language->set('text_description', 'Самовывоз (г. Алматы, ул. Примерная, д. 12)');
		} elseif (str_contains($route, 'shipping/flat')) {
			$this->language->set('heading_title', 'Курьерская доставка');
			$this->language->set('text_description', 'Курьерская доставка');
		}
	}

	public function onPaymentLanguage(string &$route, string &$prefix, string &$code, array &$output): void {
		if (str_contains($route, 'payment/cod')) {
			$this->language->set('heading_title', 'Оплата при получении');
		} elseif (str_contains($route, 'payment/bank_transfer')) {
			$this->language->set('heading_title', 'Оплата по счёту / переводом');
			$this->language->set('text_instruction', 'Информация об оплате');
			$this->language->set('text_description', 'После подтверждения заказа менеджер свяжется с вами и направит реквизиты для оплаты.');
			$this->language->set('text_payment', 'Заказ поступит в обработку сразу после подтверждения.');
		}
	}
}
