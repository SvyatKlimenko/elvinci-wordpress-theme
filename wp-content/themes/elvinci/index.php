<?php
/**
 * Post lists: blog page, categories, tags, search, and the generic fallback.
 *
 * @package elvinci
 */

get_header();

if (is_search()) {
    /* translators: %s: search query */
    $list_title = '' !== get_search_query() ? sprintf(__('Results for “%s”', 'elvinci'), get_search_query()) : __('All posts', 'elvinci');
} elseif (is_archive()) {
    $list_title = wp_strip_all_tags(get_the_archive_title());
} else {
    $list_title = __('Latest posts', 'elvinci');
}
?>
    <section class="section section--first">
        <div class="container">
            <header class="list-head">
                <p class="kicker"><?php echo is_search() ? esc_html__('Search', 'elvinci') : esc_html__('Archive', 'elvinci'); ?></p>
                <h1 class="list-head__title"><?php echo esc_html($list_title); ?></h1>
                <?php if (is_archive() && get_the_archive_description()) : ?>
                    <div class="list-head__text"><?php echo wp_kses_post(get_the_archive_description()); ?></div>
                <?php endif; ?>
            </header>

            <?php if (have_posts()) : ?>
                <div class="cards">
                    <?php while (have_posts()) :
                        the_post();
                        get_template_part('template-parts/post-card', null, ['post_id' => get_the_ID()]);
                    endwhile; ?>
                </div>
                <?php the_posts_pagination(['mid_size' => 1, 'prev_text' => '←', 'next_text' => '→']); ?>
            <?php else : ?>
                <p class="empty"><?php esc_html_e('Nothing found. Try another search.', 'elvinci'); ?></p>
                <?php get_search_form(); ?>
            <?php endif; ?>
        </div>
    </section>
<?php
get_footer();
