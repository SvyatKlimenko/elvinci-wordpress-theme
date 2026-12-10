<?php
/**
 * ACF block: image slider with a title and text per slide.
 *
 * @package elvinci
 */
?>
<?php if (have_rows('slides')) : ?>
    <section class="hero hero--block">
        <div class="hero__slider swiper-container js-slider-with-text">
            <div class="swiper-wrapper">
                <?php
                $slide_index = 0;
                while (have_rows('slides')) : the_row();
                    $image = get_sub_field('image'); ?>
                    <div class="swiper-slide hero__slide">
                        <?php if (!empty($image['url'])) : ?>
                            <img class="hero__image" src="<?php echo esc_url($image['url']); ?>" alt="<?php echo esc_attr($image['alt'] ?? ''); ?>" <?php echo 0 === $slide_index ? '' : 'loading="lazy"'; ?>>
                        <?php endif; ?>
                        <div class="hero__content">
                            <h2 class="hero__title"><?php echo esc_html(get_sub_field('title')); ?></h2>
                            <p class="hero__excerpt"><?php echo esc_html(get_sub_field('description')); ?></p>
                        </div>
                    </div>
                    <?php $slide_index++;
                endwhile; ?>
            </div>
            <?php get_template_part('template-parts/slider-controls'); ?>
        </div>
    </section>
<?php endif; ?>
