<?php
/**
 * Categories and tags strip.
 *
 * @package elvinci
 */

$topic_categories = get_terms(['taxonomy' => 'category', 'hide_empty' => true]);
$topic_tags = get_terms(['taxonomy' => 'post_tag', 'hide_empty' => true]);
if (is_wp_error($topic_categories) || (!$topic_categories && !$topic_tags)) {
    return;
}
?>
<section class="section section--tint">
    <div class="container topics">
        <div class="section-title">
            <h2><?php esc_html_e('Browse topics', 'elvinci'); ?></h2>
        </div>
        <ul class="topics__list">
            <?php foreach ($topic_categories as $term) : ?>
                <li>
                    <a class="topics__item" href="<?php echo esc_url(get_term_link($term)); ?>">
                        <span><?php echo esc_html($term->name); ?></span>
                        <span class="topics__count"><?php echo esc_html((string) $term->count); ?></span>
                    </a>
                </li>
            <?php endforeach; ?>
        </ul>
        <?php if (!is_wp_error($topic_tags) && $topic_tags) : ?>
            <ul class="tags">
                <?php foreach ($topic_tags as $term) : ?>
                    <li><a class="tag-pill" href="<?php echo esc_url(get_term_link($term)); ?>"><?php echo esc_html(ltrim($term->name, '#')); ?></a></li>
                <?php endforeach; ?>
            </ul>
        <?php endif; ?>
    </div>
</section>
