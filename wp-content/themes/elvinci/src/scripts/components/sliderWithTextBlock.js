import Swiper from 'swiper';
import {Navigation, Pagination, Autoplay, EffectFade, A11y} from 'swiper/modules';

const sliderWithTextBlock = (container) => {
    const reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    const initializedSlider = (block) => {
        const el = block instanceof Element ? block : (block && block[0]) || block;
        if (!el || el.swiper) {
            return;
        }
        // eslint-disable-next-line no-new
        new Swiper(el, {
            modules: [Navigation, Pagination, Autoplay, EffectFade, A11y],
            effect: 'fade',
            fadeEffect: {crossFade: true},
            speed: reduceMotion ? 0 : 600,
            grabCursor: true,
            loop: el.querySelectorAll('.swiper-slide').length > 1,
            autoplay: reduceMotion ? false : {delay: 7000, disableOnInteraction: true, pauseOnMouseEnter: true},
            a11y: {enabled: true},
            navigation: {
                nextEl: el.querySelector('.swiper-button-next'),
                prevEl: el.querySelector('.swiper-button-prev'),
            },
            pagination: {
                el: el.querySelector('.swiper-pagination'),
                clickable: true,
            },
        });
    };
    $(container).each((i, el) => initializedSlider(el));
    if (window.acf) {
        window.acf.addAction('render_block_preview/type=slider-block', ($block) => {
            const el = $block.find ? $block.find('.js-slider-with-text')[0] : null;
            if (el) initializedSlider(el);
        });
    }
};
export default sliderWithTextBlock;
