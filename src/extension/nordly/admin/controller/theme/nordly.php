<?php
namespace Opencart\Admin\Controller\Extension\Nordly\Theme;

class Nordly extends \Opencart\System\Engine\Controller {
	public function index(): void {
		$this->load->language('extension/nordly/theme/nordly');

		$this->document->setTitle($this->language->get('heading_title'));

		$store_id = isset($this->request->get['store_id']) ? (int)$this->request->get['store_id'] : 0;

		$data['breadcrumbs'] = [
			[
				'text' => $this->language->get('text_home'),
				'href' => $this->url->link('common/dashboard', 'user_token=' . $this->session->data['user_token'])
			],
			[
				'text' => $this->language->get('text_extension'),
				'href' => $this->url->link('marketplace/extension', 'user_token=' . $this->session->data['user_token'] . '&type=theme')
			],
			[
				'text' => $this->language->get('heading_title'),
				'href' => $this->url->link('extension/nordly/theme/nordly', 'user_token=' . $this->session->data['user_token'] . '&store_id=' . $store_id)
			]
		];

		$data['save'] = $this->url->link('extension/nordly/theme/nordly.save', 'user_token=' . $this->session->data['user_token'] . '&store_id=' . $store_id);
		$data['back'] = $this->url->link('marketplace/extension', 'user_token=' . $this->session->data['user_token'] . '&type=theme');

		$this->load->model('setting/setting');
		$setting_info = $this->model_setting_setting->getSetting('theme_nordly', $store_id);

		$data['theme_nordly_status'] = $setting_info['theme_nordly_status'] ?? 0;

		$data['header'] = $this->load->controller('common/header');
		$data['column_left'] = $this->load->controller('common/column_left');
		$data['footer'] = $this->load->controller('common/footer');

		$this->response->setOutput($this->load->view('extension/nordly/theme/nordly', $data));
	}

	public function save(): void {
		$this->load->language('extension/nordly/theme/nordly');

		$json = [];
		$store_id = isset($this->request->get['store_id']) ? (int)$this->request->get['store_id'] : 0;

		if (!$this->user->hasPermission('modify', 'extension/nordly/theme/nordly')) {
			$json['error'] = $this->language->get('error_permission');
		}

		if (!$json) {
			$this->load->model('setting/setting');
			$this->model_setting_setting->editSetting('theme_nordly', $this->request->post, $store_id);
			$json['success'] = $this->language->get('text_success');
		}

		$this->response->addHeader('Content-Type: application/json');
		$this->response->setOutput(json_encode($json));
	}
}
