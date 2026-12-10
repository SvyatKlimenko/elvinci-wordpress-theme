const headerMenu = () => {
    const header = $('.js-header'),
        navBtn = $('.js-nav-btn');

    const setOpen = (open) => {
        header.toggleClass('open-menu', open);
        navBtn.attr('aria-expanded', open ? 'true' : 'false');
        $('body').toggleClass('menu-open', open);
    };

    navBtn.on('click', () => setOpen(!header.hasClass('open-menu')));
    $(document).on('keydown', (event) => {
        if (event.key === 'Escape' && header.hasClass('open-menu')) {
            setOpen(false);
            navBtn.trigger('focus');
        }
    });
    $(window).on('resize', () => {
        if (window.innerWidth > 991 && header.hasClass('open-menu')) {
            setOpen(false);
        }
    });
};
export default headerMenu;
