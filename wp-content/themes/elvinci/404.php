<?php
/**
 * 404 page.
 *
 * @package elvinci
 */

get_header();
?>
    <section class="section pt-after-header">
        <h1><?php esc_html_e('Page not found', 'elvinci'); ?></h1>
        <p><?php esc_html_e('The page you are looking for does not exist or was moved.', 'elvinci'); ?></p>
        <a class="cta-button link" href="<?php echo esc_url(home_url('/')); ?>"><?php esc_html_e('Back to the home page', 'elvinci'); ?></a>
    </section>
<?php
get_footer();