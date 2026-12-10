// Mobile menu: toggles the panel, keeps focus inside it while open and makes the
// rest of the page inert, closes on Escape, on a link click and on resize to desktop.
const headerMenu = () => {
    const header = $('.js-header'),
        navBtn = $('.js-nav-btn'),
        nav = $('.js-nav'),
        outside = $('main, footer');

    const setOpen = (open) => {
        header.toggleClass('open-menu', open);
        navBtn.attr('aria-expanded', open ? 'true' : 'false');
        $('body').toggleClass('menu-open', open);
        outside.prop('inert', open);
        if (open) {
            // The panel fades in from visibility: hidden, so wait until it can take focus.
            window.setTimeout(() => nav.find('a, input, button').first().trigger('focus'), 60);
        }
    };

    navBtn.on('click', () => setOpen(!header.hasClass('open-menu')));
    nav.on('click', 'a', () => {
        if (header.hasClass('open-menu')) {
            setOpen(false);
        }
    });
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
