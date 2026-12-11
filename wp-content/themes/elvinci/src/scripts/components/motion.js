// Reading progress bar on single posts and a one-time reveal for cards and sections.
export function readingProgress() {
    const bar = document.querySelector('.js-progress span');
    const article = document.querySelector('.article');
    if (!bar || !article) {
        return;
    }
    let ticking = false;
    const update = () => {
        const rect = article.getBoundingClientRect();
        const total = rect.height - window.innerHeight;
        const done = total > 0 ? Math.min(Math.max(-rect.top / total, 0), 1) : 1;
        bar.style.transform = `scaleX(${done})`;
        ticking = false;
    };
    window.addEventListener('scroll', () => {
        if (!ticking) {
            ticking = true;
            window.requestAnimationFrame(update);
        }
    }, {passive: true});
    update();
}

export function reveal() {
    const items = document.querySelectorAll('.card, .by-topic__col, .pick__inner, .journal__inner, .post-nav a');
    if (!items.length || !('IntersectionObserver' in window)
        || window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
        return;
    }
    const observer = new IntersectionObserver((entries) => {
        entries.forEach((entry) => {
            if (entry.isIntersecting) {
                entry.target.classList.add('is-visible');
                observer.unobserve(entry.target);
            }
        });
    }, {rootMargin: '0px 0px -8% 0px'});
    items.forEach((item, index) => {
        item.classList.add('reveal');
        item.style.transitionDelay = `${(index % 3) * 80}ms`;
        observer.observe(item);
    });
    document.documentElement.classList.add('js-reveal-ready');
}
