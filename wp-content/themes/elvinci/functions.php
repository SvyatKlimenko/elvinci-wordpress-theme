<?php
/**
 * Elvinci theme setup.
 *
 * @package elvinci
 */

define('ELVINCI_VERSION', wp_get_theme()->get('Version') ?: '1.1.0');

if (!function_exists('elvinci_setup')) :
    /**
     * Sets up theme defaults and registers support for various WordPress features.
     *
     * Note that this function is hooked into the after_setup_theme hook, which
     * runs before the init hook. The init hook is too late for some features, such
     * as indicating support for post thumbnails.
     */
    function elvinci_setup()
    {
        load_theme_textdomain('elvinci', get_template_directory() . '/languages');

        // Add default posts and comments RSS feed links to head.
        add_theme_support('automatic-feed-links');

        /*
         * Let WordPress manage the document title.
         * By adding theme support, we declare that this theme does not use a
         * hard-coded <title> tag in the document head, and expect WordPress to
         * provide it for us.
         */
        add_theme_support('title-tag');

        /*
         * Enable support for Post Thumbnails on posts and pages.
         *
         * @link https://developer.wordpress.org/themes/functionality/featured-images-post-thumbnails/
         */
        add_theme_support('post-thumbnails');

        // This theme uses wp_nav_menu() in one location.
        register_nav_menus(
            array(
                'primary-menu' => esc_html__('Primary', 'elvinci'),
                'footer-menu' => esc_html__('Footer', 'elvinci'),
            )
        );

        // Add theme support for selective refresh for widgets.
        add_theme_support('customize-selective-refresh-widgets');

        /**
         * Add support for core custom logo.
         *
         * @link https://codex.wordpress.org/Theme_Logo
         */
        add_theme_support(
            'custom-logo',
            array(
                'height' => 250,
                'width' => 250,
                'flex-width' => true,
                'flex-height' => true,
            )
        );

    }
endif;
add_action('after_setup_theme', 'elvinci_setup');

/**
 * Enqueue scripts and styles.
 */
function elvinci_scripts()
{
    $uri = get_template_directory_uri();

    wp_enqueue_style('elvinci-fonts', $uri . '/assets/fonts/stylesheet.css', [], ELVINCI_VERSION);
    wp_enqueue_style('elvinci-normalize', $uri . '/assets/styles/normalize.css', [], ELVINCI_VERSION);
    wp_enqueue_style('swiper', 'https://cdnjs.cloudflare.com/ajax/libs/Swiper/9.2.4/swiper-bundle.min.css', [], '9.2.4');
    wp_enqueue_style('elvinci-style', $uri . '/assets/styles/styles.css', ['elvinci-normalize', 'swiper'], ELVINCI_VERSION);

    wp_enqueue_script('swiper', 'https://cdnjs.cloudflare.com/ajax/libs/Swiper/9.2.4/swiper-bundle.min.js', [], '9.2.4', true);
    wp_enqueue_script('elvinci-main', $uri . '/assets/js/scripts.js', ['jquery', 'swiper'], ELVINCI_VERSION, true);
}

add_action('wp_enqueue_scripts', 'elvinci_scripts');

if (function_exists('acf_add_options_page')) {
    acf_add_options_page(array(
        'page_title' => 'Theme General Settings',
        'menu_title' => 'Theme Settings',
        'menu_slug' => 'theme-general-settings',
        'capability' => 'manage_options',
        'redirect' => false
    ));
}
/**
 * ACF blocks for the block editor.
 */
require get_template_directory() . '/inc/acf-blocks.php';

/**
 * Helpers.
 */
require get_template_directory() . '/inc/helpers.php';

/**
 * Menus Customizations.
 */
require get_template_directory() . '/inc/menus.php';



/**
 * Fallbacks so the theme still renders when ACF Pro is not installed
 * (for example before ACF_PRO_KEY is set). ACF content is simply skipped.
 */
add_action('after_setup_theme', function () {
    if (function_exists('get_field')) {
        return;
    }
    function get_field($selector = '', $post_id = false, $format_value = true) { return null; }
    function get_sub_field($selector = '', $format_value = true) { return null; }
    function the_sub_field($selector = '', $format_value = true) {}
    function have_rows($selector = '', $post_id = false) { return false; }
    function the_row($format = false) { return false; }
});
