<?php
/**
 * Elvinci theme setup.
 *
 * @package elvinci
 */

define('ELVINCI_VERSION', wp_get_theme()->get('Version') ?: '2.0.0');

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
        add_theme_support('html5', ['search-form', 'comment-form', 'comment-list', 'gallery', 'caption', 'style', 'script', 'navigation-widgets']);
        add_theme_support('responsive-embeds');
        add_theme_support('wp-block-styles');
        add_theme_support('editor-styles');
        add_editor_style('assets/styles/styles.css');

        // Widest content column, used by embeds and images in posts.
        $GLOBALS['content_width'] = 760;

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
    wp_enqueue_style('elvinci-style', $uri . '/assets/styles/styles.css', ['elvinci-normalize'], ELVINCI_VERSION);

    wp_enqueue_script('elvinci-main', $uri . '/assets/js/scripts.js', ['jquery'], ELVINCI_VERSION, true);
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
 * Admin polish: dashboard widget, posts list columns, login screen.
 */
require get_template_directory() . '/inc/admin.php';



/**
 * ACF field value, or null when ACF Pro is not installed (the theme then falls back
 * to native WordPress data). A wrapper instead of stub functions, so installing ACF
 * later does not clash with functions the theme declared.
 *
 * @param string     $selector Field name.
 * @param int|string $post_id  Post ID or 'option'.
 * @return mixed
 */
function elvinci_field(string $selector, $post_id = false)
{
    return function_exists('get_field') ? get_field($selector, $post_id) : null;
}

/**
 * Theme favicon when no Site Icon is set in the Customizer.
 */
add_action('wp_head', function () {
    if (!has_site_icon()) {
        echo '<link rel="icon" href="' . esc_url(get_template_directory_uri() . '/assets/favicon.svg') . '" type="image/svg+xml">' . "\n";
    }
});

/**
 * Archive headings show only the term name ("Travel", not "Category: Travel").
 */
add_filter('get_the_archive_title_prefix', '__return_empty_string');

/**
 * The theme has no comment template: posts are a read-only demo, so comments stay closed.
 */
add_filter('comments_open', '__return_false');
add_filter('pings_open', '__return_false');
