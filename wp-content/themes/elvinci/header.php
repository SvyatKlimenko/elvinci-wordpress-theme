<?php
/**
 * Site header.
 *
 * @package elvinci
 */

?>
<!DOCTYPE html>
<html <?php language_attributes(); ?>>
<head>
    <meta charset="<?php bloginfo('charset'); ?>">
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <link rel="profile" href="https://gmpg.org/xfn/11">
    <?php wp_head(); ?>
</head>
<body <?php body_class(); ?>>
<?php wp_body_open(); ?>
<a class="skip-link screen-reader-text" href="#main"><?php esc_html_e('Skip to content', 'elvinci'); ?></a>
<div class="main-wrapper">
    <header class="header js-header">
        <div class="container header__inner">
            <a class="brand" href="<?php echo esc_url(home_url('/')); ?>">
                <?php $logo_url = elvinci_custom_logo_url(); ?>
                <?php if ($logo_url) : ?>
                    <img class="brand__logo" src="<?php echo esc_url($logo_url); ?>" alt="<?php echo esc_attr(get_bloginfo('name')); ?>">
                <?php else : ?>
                    <span class="brand__name"><?php bloginfo('name'); ?></span>
                    <?php if (get_bloginfo('description')) : ?>
                        <span class="brand__tagline"><?php bloginfo('description'); ?></span>
                    <?php endif; ?>
                <?php endif; ?>
            </a>
            <nav class="nav js-nav" id="site-nav" aria-label="<?php esc_attr_e('Main', 'elvinci'); ?>">
                <?php
                wp_nav_menu([
                    'walker' => new Elvinci_Walker_Nav_Menu(),
                    'container' => false,
                    'menu_class' => 'nav__list',
                    'theme_location' => 'primary-menu',
                    'fallback_cb' => false,
                ]);
                ?>
                <div class="nav__search"><?php get_search_form(); ?></div>
            </nav>
            <button type="button" class="burger js-nav-btn" aria-controls="site-nav" aria-expanded="false"
                    aria-label="<?php esc_attr_e('Menu', 'elvinci'); ?>">
                <span></span><span></span><span></span>
            </button>
        </div>
    </header>
    <main class="main" id="main" tabindex="-1">
