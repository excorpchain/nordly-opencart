<?php
namespace Opencart\Catalog\Controller\Extension\Nordly\Product;

class Catalog extends \Opencart\System\Engine\Controller {
	public function index(): void {
		$this->load->language('product/category');
		$this->load->model('catalog/category');
		$this->load->model('catalog/product');
		$this->load->model('tool/image');

		$lang = $this->config->get('config_language');
		$lang_id = (int)$this->config->get('config_language_id');

		$this->document->setTitle('Каталог товаров — NORDLY');
		$this->document->setDescription('Полный каталог товаров NORDLY для дома: декор, кухня, текстиль, освещение и системы хранения.');

		$filter = isset($this->request->get['filter']) ? (string)$this->request->get['filter'] : '';
		$sort = isset($this->request->get['sort']) ? (string)$this->request->get['sort'] : 'p.sort_order';
		$order = isset($this->request->get['order']) ? (string)$this->request->get['order'] : 'ASC';
		$page = isset($this->request->get['page']) ? max(1, (int)$this->request->get['page']) : 1;
		$limit = (isset($this->request->get['limit']) && (int)$this->request->get['limit'] > 0)
			? min(100, (int)$this->request->get['limit'])
			: (int)$this->config->get('config_pagination');

		$data['breadcrumbs'] = [
			[
				'text' => $this->language->get('text_home'),
				'href' => $this->url->link('common/home', 'language=' . $lang)
			],
			[
				'text' => 'Каталог',
				'href' => $this->url->link('extension/nordly/product/catalog', 'language=' . $lang)
			]
		];

		$data['heading_title'] = 'Каталог товаров';
		$data['description'] = '<p>Предметы для дома в эстетике скандинавского минимализма и Japandi: натуральные материалы, спокойные оттенки и функциональные формы.</p>';

		$data['categories'] = [];
		foreach ($this->model_catalog_category->getCategories(0) as $category) {
			$thumb = $category['image']
				? $this->model_tool_image->resize(html_entity_decode($category['image'], ENT_QUOTES, 'UTF-8'), 600, 450)
				: $this->model_tool_image->resize('placeholder.png', 600, 450);

			$data['categories'][] = [
				'name'  => $category['name'],
				'count' => $this->model_catalog_product->getTotalProducts(['filter_category_id' => $category['category_id']]),
				'thumb' => $thumb,
				'href'  => $this->url->link('product/category', 'language=' . $lang . '&path=' . $category['category_id'])
			];
		}

		$url = '';
		if ($filter !== '') {
			$url .= '&filter=' . $filter;
		}
		if (isset($this->request->get['limit'])) {
			$url .= '&limit=' . $limit;
		}

		$filter_data = [
			'filter_filter' => $filter,
			'sort'          => $sort,
			'order'         => $order,
			'start'         => ($page - 1) * $limit,
			'limit'         => $limit
		];

		$product_total = $this->model_catalog_product->getTotalProducts($filter_data);
		$results = $this->model_catalog_product->getProducts($filter_data);

		$data['products'] = [];
		foreach ($results as $result) {
			$image = $result['image']
				? $this->model_tool_image->resize(html_entity_decode($result['image'], ENT_QUOTES, 'UTF-8'), $this->config->get('config_image_product_width'), $this->config->get('config_image_product_height'))
				: $this->model_tool_image->resize('placeholder.png', $this->config->get('config_image_product_width'), $this->config->get('config_image_product_height'));

			$price = ($this->customer->isLogged() || !$this->config->get('config_customer_price'))
				? $this->currency->format($this->tax->calculate($result['price'], $result['tax_class_id'], $this->config->get('config_tax')), $this->session->data['currency'])
				: false;

			$special = (float)$result['special']
				? $this->currency->format($this->tax->calculate($result['special'], $result['tax_class_id'], $this->config->get('config_tax')), $this->session->data['currency'])
				: false;

			$tax = $this->config->get('config_tax')
				? $this->currency->format((float)$result['special'] ? $result['special'] : $result['price'], $this->session->data['currency'])
				: false;

			$product_data = [
				'product_id'  => $result['product_id'],
				'thumb'       => $image,
				'name'        => $result['name'],
				'description' => oc_substr(trim(strip_tags(html_entity_decode($result['description'], ENT_QUOTES, 'UTF-8'))), 0, $this->config->get('config_product_description_length')) . '..',
				'price'       => $price,
				'special'     => $special,
				'tax'         => $tax,
				'minimum'     => $result['minimum'] > 0 ? $result['minimum'] : 1,
				'rating'      => $result['rating'],
				'href'        => $this->url->link('product/product', 'language=' . $lang . '&product_id=' . $result['product_id'])
			];

			$data['products'][] = $this->load->controller('product/thumb', $product_data);
		}

		$data['sorts'] = [
			[
				'text'  => $this->language->get('text_default'),
				'value' => 'p.sort_order-ASC',
				'href'  => $this->url->link('extension/nordly/product/catalog', 'language=' . $lang . '&sort=p.sort_order&order=ASC' . $url)
			],
			[
				'text'  => $this->language->get('text_name_asc'),
				'value' => 'pd.name-ASC',
				'href'  => $this->url->link('extension/nordly/product/catalog', 'language=' . $lang . '&sort=pd.name&order=ASC' . $url)
			],
			[
				'text'  => $this->language->get('text_name_desc'),
				'value' => 'pd.name-DESC',
				'href'  => $this->url->link('extension/nordly/product/catalog', 'language=' . $lang . '&sort=pd.name&order=DESC' . $url)
			],
			[
				'text'  => $this->language->get('text_price_asc'),
				'value' => 'p.price-ASC',
				'href'  => $this->url->link('extension/nordly/product/catalog', 'language=' . $lang . '&sort=p.price&order=ASC' . $url)
			],
			[
				'text'  => $this->language->get('text_price_desc'),
				'value' => 'p.price-DESC',
				'href'  => $this->url->link('extension/nordly/product/catalog', 'language=' . $lang . '&sort=p.price&order=DESC' . $url)
			],
		];

		$url_limit = '';
		if ($filter !== '') {
			$url_limit .= '&filter=' . $filter;
		}
		if ($sort) {
			$url_limit .= '&sort=' . $sort;
		}
		if ($order) {
			$url_limit .= '&order=' . $order;
		}

		$data['limits'] = [];
		$limits = array_unique([(int)$this->config->get('config_pagination'), 24, 48]);
		sort($limits);
		foreach ($limits as $value) {
			$data['limits'][] = [
				'text'  => $value,
				'value' => $value,
				'href'  => $this->url->link('extension/nordly/product/catalog', 'language=' . $lang . $url_limit . '&limit=' . $value)
			];
		}

		$url_page = $url_limit;
		if (isset($this->request->get['limit'])) {
			$url_page .= '&limit=' . $limit;
		}

		$data['pagination'] = $this->load->controller('common/pagination', [
			'total' => $product_total,
			'page'  => $page,
			'limit' => $limit,
			'url'   => $this->url->link('extension/nordly/product/catalog', 'language=' . $lang . $url_page . '&page={page}')
		]);

		$data['results'] = sprintf(
			$this->language->get('text_pagination'),
			($product_total) ? (($page - 1) * $limit) + 1 : 0,
			((($page - 1) * $limit) > ($product_total - $limit)) ? $product_total : ((($page - 1) * $limit) + $limit),
			$product_total,
			ceil($product_total / $limit)
		);

		$fgQuery = $this->db->query("SELECT fg.filter_group_id, fgd.name FROM `" . DB_PREFIX . "filter_group` fg JOIN `" . DB_PREFIX . "filter_group_description` fgd ON fg.filter_group_id = fgd.filter_group_id WHERE fgd.language_id = '" . $lang_id . "' ORDER BY fg.sort_order ASC");
		$data['filter_groups'] = [];
		foreach ($fgQuery->rows as $fg) {
			$fQuery = $this->db->query("SELECT f.filter_id, fd.name FROM `" . DB_PREFIX . "filter` f JOIN `" . DB_PREFIX . "filter_description` fd ON f.filter_id = fd.filter_id WHERE f.filter_group_id = '" . (int)$fg['filter_group_id'] . "' AND fd.language_id = '" . $lang_id . "' ORDER BY f.sort_order ASC");
			$children = [];
			foreach ($fQuery->rows as $f) {
				$cnt = $this->model_catalog_product->getTotalProducts(['filter_filter' => $f['filter_id']]);
				$children[] = [
					'filter_id' => $f['filter_id'],
					'name'      => $f['name'] . ($this->config->get('config_product_count') ? ' (' . $cnt . ')' : '')
				];
			}
			$data['filter_groups'][] = [
				'filter_group_id' => $fg['filter_group_id'],
				'name'            => $fg['name'],
				'filter'          => $children
			];
		}

		$data['filter_selected'] = $filter !== '' ? explode(',', $filter) : [];
		$data['filter_action'] = str_replace('&amp;', '&', $this->url->link('extension/nordly/product/catalog', 'language=' . $lang . ($sort ? '&sort=' . $sort : '') . ($order ? '&order=' . $order : '') . (isset($this->request->get['limit']) ? '&limit=' . $limit : '')));
		$data['filter_reset'] = $this->url->link('extension/nordly/product/catalog', 'language=' . $lang);

		$data['sort'] = $sort;
		$data['order'] = $order;
		$data['limit'] = $limit;
		$data['continue'] = $this->url->link('extension/nordly/product/catalog', 'language=' . $lang);

		$data['column_left'] = $this->load->controller('common/column_left');
		$data['column_right'] = $this->load->controller('common/column_right');
		$data['content_top'] = $this->load->controller('common/content_top');
		$data['content_bottom'] = $this->load->controller('common/content_bottom');
		$data['footer'] = $this->load->controller('common/footer');
		$data['header'] = $this->load->controller('common/header');

		$this->response->setOutput($this->load->view('extension/nordly/product/catalog', $data));
	}
}
