import "../styles/style.scss";

import initHeader from "./components/headerInit";
import sliderWithTextBlock from "./components/sliderWithTextBlock";

$(function () {
    $('body').addClass('loaded');
    initHeader();
    sliderWithTextBlock('.js-slider-with-text');
});
