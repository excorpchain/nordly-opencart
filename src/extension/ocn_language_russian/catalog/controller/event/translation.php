<?php
namespace Opencart\Catalog\Controller\Extension\OcnLanguageRussian\Event;
/**
 * Applies Design > Language Editor overrides to Russian phrases.
 *
 * The Language Editor lists Russian files from the extension directory, so it
 * saves the route as extension/ocn_language_russian/<route>. The core
 * event/translation looks the overrides up by the route the storefront loads
 * (<route>), so it never finds them. This handler runs after it and looks the
 * same route up with the extension prefix.
 */
class Translation extends \Opencart\System\Engine\Controller
{
	private const EXTENSION = 'ocn_language_russian';

	/**
	 * Trigger: catalog/language/ * /after (without spaces)
	 *
	 * @param string       $route
	 * @param string       $prefix
	 * @param string       $code
	 * @param array<mixed> $output
	 */
	public function index(string &$route, string &$prefix = '', string &$code = '', &$output = []): void
	{
		$language_id = (int)$this->config->get('config_language_id');

		if (!$language_id) {
			return;
		}

		// Overrides are stored per language_id of the current language only,
		// like the core event: skip explicit loads of another language.
		if ($code !== '' && $code !== (string)$this->config->get('config_language')) {
			return;
		}

		$this->load->model('localisation/language');

		$language_info = $this->model_localisation_language->getLanguage($language_id);

		if (empty($language_info['extension']) || $language_info['extension'] !== self::EXTENSION) {
			return;
		}

		$extension = 'extension/' . self::EXTENSION . '/';

		// The core event already looked up routes that carry the prefix.
		if (str_starts_with($route, $extension)) {
			return;
		}

		$this->load->model('design/translation');

		$results = $this->model_design_translation->getTranslations($extension . $route);

		foreach ($results as $result) {
			$key = $prefix ? $prefix . '_' . $result['key'] : $result['key'];

			$this->language->set($key, html_entity_decode($result['value'], ENT_QUOTES, 'UTF-8'));
		}
	}
}
