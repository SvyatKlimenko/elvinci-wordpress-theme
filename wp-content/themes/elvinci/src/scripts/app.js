import "../styles/style.scss";

import initHeader from "./components/headerInit";
import sliderWithTextBlock from "./components/sliderWithTextBlock";
import {readingProgress, reveal} from "./components/motion";

$(function () {
    $('body').addClass('loaded');
    initHeader();
    sliderWithTextBlock('.js-slider-with-text');
    readingProgress();
    reveal();
});
