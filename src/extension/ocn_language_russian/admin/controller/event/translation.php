<?php
namespace Opencart\Admin\Controller\Extension\OcnLanguageRussian\Event;
/**
 * Design > Language Editor: show phrases of a language extension under the
 * same routes the storefront loads.
 *
 * For a language whose oc_language.extension is set, the core editor lists its
 * files as extension/<extension>/<route> and saves that route. The storefront
 * loads <route>, so the core event/translation never matches, and for
 * extension/opencart/... the prefixed route does not fit oc_translation.route
 * (varchar 64). These handlers drop the prefix in the editor, so the saved
 * route is the one the storefront loads, exactly as for a core language.
 *
 * Works for any language extension: the prefix comes from the language record.
 */
class Translation extends \Opencart\System\Engine\Controller
{
	/**
	 * Trigger: admin/controller/design/translation.path/after
	 *
	 * Rewrites the route list: extension/<extension>/<route> becomes <route>.
	 */
	public function path(string &$route = '', array &$args = [], &$output = null): void
	{
		$language_info = $this->extensionLanguage((int)($this->request->get['language_id'] ?? 0));

		if (!$language_info) {
			return;
		}

		$paths = json_decode($this->response->getOutput(), true);

		if (!is_array($paths)) {
			return;
		}

		$prefix = 'extension/' . $language_info['extension'] . '/';
		$result = [];

		foreach ($paths as $path) {
			if (!is_string($path)) {
				continue;
			}

			if (str_starts_with($path, $prefix)) {
				$path = substr($path, strlen($prefix));
			}

			$result[$path] = $path;
		}

		$this->response->setOutput(json_encode(array_values($result)));
	}

	/**
	 * Trigger: admin/controller/design/translation.translation/before
	 *
	 * The core action reads keys from catalog/language/<code>/<route>.php,
	 * which a language extension does not have. Point it at the extension file.
	 */
	public function translation(string &$route = '', array &$args = []): void
	{
		$language_info = $this->extensionLanguage((int)($this->request->get['language_id'] ?? 0));

		if (!$language_info) {
			return;
		}

		$path = (string)($this->request->get['path'] ?? '');
		$prefix = 'extension/' . $language_info['extension'] . '/';

		if ($path === '' || str_starts_with($path, $prefix) || !preg_match('/^[a-zA-Z0-9_\-]+(\/[a-zA-Z0-9_\-]+)*$/', $path)) {
			return;
		}

		$file = DIR_EXTENSION . $language_info['extension'] . '/catalog/language/' . $language_info['code'] . '/' . $path . '.php';

		if (is_file($file)) {
			$this->request->get['path'] = $prefix . $path;
		}
	}

	/**
	 * Trigger: admin/view/design/translation_form/before
	 *
	 * A record saved before the fix keeps the prefixed route. The rewritten
	 * route list no longer has it, so the form would select the first route
	 * and saving would move the record. Show it under the short route instead.
	 */
	public function form(string &$route = '', array &$data = [], &$code = '', &$output = ''): void
	{
		if (empty($data['route']) || empty($data['language_id'])) {
			return;
		}

		$language_info = $this->extensionLanguage((int)$data['language_id']);

		if (!$language_info) {
			return;
		}

		$prefix = 'extension/' . $language_info['extension'] . '/';

		if (str_starts_with((string)$data['route'], $prefix)) {
			$data['route'] = substr((string)$data['route'], strlen($prefix));
		}
	}

	/**
	 * @return array<string, mixed> the language record when it is a language extension
	 */
	private function extensionLanguage(int $language_id): array
	{
		if (!$language_id) {
			return [];
		}

		$this->load->model('localisation/language');

		$language_info = $this->model_localisation_language->getLanguage($language_id);

		if (empty($language_info['extension']) || empty($language_info['code'])) {
			return [];
		}

		if (!preg_match('/^[a-z0-9_]+$/', (string)$language_info['extension']) || !preg_match('/^[a-z]{2}(-[a-z]{2})?$/i', (string)$language_info['code'])) {
			return [];
		}

		return $language_info;
	}
}
