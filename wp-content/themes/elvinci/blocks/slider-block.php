<?php
/**
 * ACF block: image slider with a title and text per slide.
 *
 * @package elvinci
 */
?>
<?php if (have_rows('slides')) : ?>
    <section class="slider-with-text pt-90 pb-90">
        <div class="swiper-container js-slider-with-text">
            <div class="swiper-wrapper">
                <?php
                while (have_rows('slides')) : the_row();
                ?>
                    <div class="swiper-slide">
                        <div class="slider-with-text__img">
                        <?php
                        $image = get_sub_field('image');
                        if (!empty($image['url'])) {
                            elvinci_picture($image['url'], $image['alt'] ?? '');
                        }
                        ?>
                         </div>
                        <div class="slider-with-text__info">
                        <h2 class="title title-decor mr-10"><?php echo esc_html(get_sub_field('title')); ?></h2>
                        <p class="description"><?php echo esc_html(get_sub_field('description')); ?></p>
                        </div>
                    </div>
                <?php endwhile; ?>
            </div>
            <!-- Add Arrows -->
            <div class="swiper-buttons-wrapper">
                <button type="button" class="swiper-button-next swiper-custom-button swiper-button-black" aria-label="<?php esc_attr_e('Next slide', 'elvinci'); ?>">
                    <?php echo elvinci_theme_svg('slider-arrow.svg'); // Theme file. ?>
                </button>
                <button type="button" class="swiper-button-prev swiper-custom-button swiper-button-black" aria-label="<?php esc_attr_e('Previous slide', 'elvinci'); ?>">
                    <?php echo elvinci_theme_svg('slider-arrow.svg'); // Theme file. ?>
                </button>
            </div>
        </div>
    </section>
<?php endif; ?>

