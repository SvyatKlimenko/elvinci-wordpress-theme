import headerMenu from "./headerMenu";

const initHeader = () => {
    const header = $('.js-header');
    const onScroll = () => header.toggleClass('is-scrolled', (window.scrollY || 0) > 8);

    headerMenu();
    onScroll();
    $(window).on('scroll', onScroll);
};

export default initHeader;
