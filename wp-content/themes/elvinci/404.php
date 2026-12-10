<?php
/**
 * 404 page.
 *
 * @package elvinci
 */

get_header();
?>
    <section class="section section--first">
        <div class="container container--narrow not-found">
            <p class="kicker">404</p>
            <h1 class="list-head__title"><?php esc_html_e('Page not found', 'elvinci'); ?></h1>
            <p><?php esc_html_e('The page you are looking for does not exist or was moved.', 'elvinci'); ?></p>
            <?php get_search_form(); ?>
            <a class="button" href="<?php echo esc_url(home_url('/')); ?>"><?php esc_html_e('Back to the home page', 'elvinci'); ?></a>
        </div>
    </section>
<?php
get_footer();
