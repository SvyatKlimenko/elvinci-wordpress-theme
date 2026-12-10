<?php
/**
 * ACF block: posts grid with a heading.
 *
 * @package elvinci
 */

$section_title = get_field('title');
$featured_posts = get_field('posts');
?>
<?php if (!empty($section_title) || $featured_posts) : ?>
    <section class="section section--block">
        <?php if (!empty($section_title)) : ?>
            <div class="section-title">
                <h2><?php echo esc_html($section_title); ?></h2>
            </div>
        <?php endif; ?>
        <?php if ($featured_posts) : ?>
            <div class="cards">
                <?php foreach ($featured_posts as $featured_post) {
                    get_template_part('template-parts/post-card', null, ['post_id' => (int) $featured_post->ID]);
                } ?>
            </div>
        <?php endif; ?>
    </section>
<?php endif; ?>
