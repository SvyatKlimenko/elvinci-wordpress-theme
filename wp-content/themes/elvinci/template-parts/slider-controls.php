<?php
/**
 * Prev / next buttons and dots for the hero slider.
 *
 * @package elvinci
 */
?>
<button type="button" class="hero__arrow hero__arrow--prev swiper-button-prev" aria-label="<?php esc_attr_e('Previous slide', 'elvinci'); ?>">
    <svg viewBox="0 0 24 24" width="18" height="18" aria-hidden="true"><path d="M15 5l-7 7 7 7" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
</button>
<button type="button" class="hero__arrow hero__arrow--next swiper-button-next" aria-label="<?php esc_attr_e('Next slide', 'elvinci'); ?>">
    <svg viewBox="0 0 24 24" width="18" height="18" aria-hidden="true"><path d="M9 5l7 7-7 7" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
</button>
<div class="hero__dots swiper-pagination"></div>
