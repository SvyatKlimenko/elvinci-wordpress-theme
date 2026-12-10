<?php
/**
 * Post card: thumbnail on the left, category, title, excerpt, meta.
 * Expects $args['post_id'].
 *
 * @package elvinci
 */

$card_id = (int) ($args['post_id'] ?? get_the_ID());
$permalink = get_permalink($card_id);
$card_title = get_the_title($card_id);
?>
<article class="card">
    <a class="card__media" href="<?php echo esc_url($permalink); ?>" tabindex="-1" aria-hidden="true">
        <?php echo get_the_post_thumbnail($card_id, 'medium', ['alt' => '', 'loading' => 'lazy', 'sizes' => '140px']); ?>
    </a>
    <div class="card__body">
        <?php elvinci_category_badge($card_id); ?>
        <h3 class="card__title"><a href="<?php echo esc_url($permalink); ?>"><?php echo esc_html($card_title); ?></a></h3>
        <p class="card__excerpt"><?php echo esc_html(elvinci_card_excerpt($card_id, 16)); ?></p>
        <?php elvinci_post_meta($card_id, true); ?>
        <a class="read-more" href="<?php echo esc_url($permalink); ?>">
            <?php esc_html_e('Read more', 'elvinci'); ?><span class="screen-reader-text">: <?php echo esc_html($card_title); ?></span>
            <span aria-hidden="true">→</span>
        </a>
    </div>
</article>
