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
        <?php $recent = get_posts(['numberposts' => 3, 'fields' => 'ids']); ?>
        <?php if ($recent) : ?>
            <div class="container not-found__more">
                <div class="section-title">
                    <h2><?php esc_html_e('Recent stories', 'elvinci'); ?></h2>
                </div>
                <div class="cards">
                    <?php foreach ($recent as $recent_id) {
                        get_template_part('template-parts/post-card', null, ['post_id' => $recent_id]);
                    } ?>
                </div>
            </div>
        <?php endif; ?>
    </section>
<?php
get_footer();
