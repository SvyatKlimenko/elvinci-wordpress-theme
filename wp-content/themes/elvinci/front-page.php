<?php
/**
 * Front page.
 *
 * With ACF Pro active, the page content (ACF slider and posts grid blocks) is shown.
 * Without it, the same magazine layout is built from the latest posts, so the theme
 * works out of the box. The editor's pick, topic columns and journal band follow in both cases.
 *
 * @package elvinci
 */

get_header();

$use_blocks = function_exists('acf_register_block_type') && is_page() && has_blocks(get_queried_object_id());

if ($use_blocks) : ?>
    <div class="container page-blocks">
        <?php while (have_posts()) :
            the_post();
            the_content();
        endwhile; ?>
    </div>
    <?php get_template_part('template-parts/home-sections'); ?>
<?php else : ?>
    <h1 class="screen-reader-text"><?php bloginfo('name'); ?></h1>
    <?php
    $sticky = get_option('sticky_posts', []);
    // Only published sticky posts (a sticky draft or trashed post stays in the option).
    $sticky = $sticky ? get_posts(['post__in' => array_map('intval', $sticky), 'fields' => 'ids', 'numberposts' => 3, 'ignore_sticky_posts' => true]) : [];
    $latest = get_posts([
        'numberposts' => 10,
        'fields' => 'ids',
        'ignore_sticky_posts' => true,
        'post__not_in' => $sticky,
    ]);
    $featured = array_slice(array_merge($sticky, $latest), 0, 3);
    // With few posts, repeat the featured ones in the list rather than leave gaps.
    $rest = array_values(array_diff($latest, $featured));
    if (count($rest) < 6) {
        $rest = $latest;
    }

    get_template_part('template-parts/hero-slider', null, ['post_ids' => $featured]);
    ?>
    <section class="section">
        <div class="container">
            <div class="section-title">
                <h2><?php esc_html_e('Latest posts', 'elvinci'); ?></h2>
            </div>
            <div class="cards">
                <?php foreach (array_slice($rest, 0, 6) as $post_id) {
                    get_template_part('template-parts/post-card', null, ['post_id' => $post_id]);
                } ?>
            </div>
            <?php $posts_page = (int) get_option('page_for_posts'); ?>
            <a class="button button--ghost section__more" href="<?php echo esc_url($posts_page ? get_permalink($posts_page) : home_url('/?s=')); ?>">
                <?php esc_html_e('All posts', 'elvinci'); ?>
            </a>
        </div>
    </section>
    <?php get_template_part('template-parts/home-sections', null, ['exclude' => $featured]); ?>
<?php endif;

get_footer();
