<?php
/**
 * Featured posts slider. Expects $args['post_ids'].
 *
 * @package elvinci
 */

$hero_ids = $args['post_ids'] ?? [];
if (!$hero_ids) {
    return;
}
?>
<section class="hero" aria-label="<?php esc_attr_e('Featured stories', 'elvinci'); ?>">
    <div class="container">
        <div class="hero__slider swiper-container js-slider-with-text">
            <div class="swiper-wrapper">
                <?php foreach ($hero_ids as $index => $hero_id) : ?>
                    <article class="swiper-slide hero__slide">
                        <?php
                        echo get_the_post_thumbnail($hero_id, 'full', array_merge(
                            ['class' => 'hero__image', 'alt' => '', 'sizes' => '(min-width: 1240px) 1200px, 100vw'],
                            0 === $index ? ['fetchpriority' => 'high', 'loading' => 'eager'] : ['loading' => 'lazy']
                        ));
                        ?>
                        <div class="hero__content">
                            <?php elvinci_category_badge($hero_id, __('Featured story', 'elvinci')); ?>
                            <h2 class="hero__title"><a href="<?php echo esc_url(get_permalink($hero_id)); ?>"><?php echo esc_html(get_the_title($hero_id)); ?></a></h2>
                            <p class="hero__excerpt"><?php echo esc_html(elvinci_card_excerpt($hero_id, 26)); ?></p>
                            <?php elvinci_post_meta($hero_id); ?>
                        </div>
                    </article>
                <?php endforeach; ?>
            </div>
            <?php get_template_part('template-parts/slider-controls'); ?>
        </div>
    </div>
</section>
