<?php
/**
 * Site footer.
 *
 * @package elvinci
 */

$footer_excerpt = elvinci_field('footer_excerpt', 'option');
$socials_title = elvinci_field('socials_title', 'option');
$socials = elvinci_field('socials', 'option');
if (empty($socials)) {
    // Without ACF Pro the footer still shows the demo's social links.
    $socials = [
        ['link' => ['title' => 'Twitter', 'url' => 'https://twitter.com/', 'target' => '_blank']],
        ['link' => ['title' => 'Instagram', 'url' => 'https://www.instagram.com/', 'target' => '_blank']],
        ['link' => ['title' => 'Facebook', 'url' => 'https://www.facebook.com/', 'target' => '_blank']],
    ];
}
$footer_categories = get_terms(['taxonomy' => 'category', 'hide_empty' => false, 'orderby' => 'name']);
?>
    </main>
    <footer class="footer">
        <div class="container footer__grid">
            <div class="footer__about">
                <a class="brand brand--footer" href="<?php echo esc_url(home_url('/')); ?>">
                    <span class="brand__name"><?php bloginfo('name'); ?></span>
                </a>
                <p class="footer__text"><?php echo esc_html($footer_excerpt ?: get_bloginfo('description')); ?></p>
                <a class="footer__rss" href="<?php echo esc_url(get_feed_link()); ?>"><?php esc_html_e('RSS feed', 'elvinci'); ?></a>
            </div>
            <?php if (!is_wp_error($footer_categories) && $footer_categories) : ?>
                <div>
                    <h2 class="footer__heading"><?php esc_html_e('Categories', 'elvinci'); ?></h2>
                    <ul class="footer__links">
                        <?php foreach ($footer_categories as $term) : ?>
                            <li><a href="<?php echo esc_url(get_term_link($term)); ?>"><?php echo esc_html($term->name); ?></a></li>
                        <?php endforeach; ?>
                    </ul>
                </div>
            <?php endif; ?>
            <?php $footer_recent = get_posts(['numberposts' => 3, 'fields' => 'ids']); ?>
            <?php if ($footer_recent) : ?>
                <div>
                    <h2 class="footer__heading"><?php esc_html_e('Recent', 'elvinci'); ?></h2>
                    <ul class="footer__links footer__links--small">
                        <?php foreach ($footer_recent as $recent_id) : ?>
                            <li><a href="<?php echo esc_url(get_permalink($recent_id)); ?>"><?php echo esc_html(get_the_title($recent_id)); ?></a></li>
                        <?php endforeach; ?>
                    </ul>
                </div>
            <?php endif; ?>
            <?php if (has_nav_menu('footer-menu')) : ?>
                <div>
                    <h2 class="footer__heading"><?php esc_html_e('Pages', 'elvinci'); ?></h2>
                    <?php wp_nav_menu(['theme_location' => 'footer-menu', 'container' => false, 'menu_class' => 'footer__links', 'depth' => 1]); ?>
                </div>
            <?php endif; ?>
            <?php if (!empty($socials)) : ?>
                <div>
                    <h2 class="footer__heading"><?php echo esc_html($socials_title ?: __('Follow us', 'elvinci')); ?></h2>
                    <div class="social">
                        <?php foreach ($socials as $social) :
                            $link = $social['link'] ?? [];
                            $target = !empty($link['target']) ? $link['target'] : '_self'; ?>
                            <a href="<?php echo esc_url($link['url'] ?? ''); ?>" class="social__item"
                               target="<?php echo esc_attr($target); ?>"
                               <?php echo '_blank' === $target ? 'rel="noopener noreferrer"' : ''; ?>
                               aria-label="<?php echo esc_attr($link['title'] ?? __('Social link', 'elvinci')); ?>">
                                <?php
                                $icon = elvinci_social_icon((string) ($link['url'] ?? ''), (string) ($link['title'] ?? ''));
                                if ('' === $icon && is_array($social['icon'] ?? null)) {
                                    $icon = elvinci_attachment_svg($social['icon']);
                                }
                                echo $icon ?: esc_html(mb_substr((string) ($link['title'] ?? '?'), 0, 1)); // Static or sanitized SVG markup.
                                ?>
                            </a>
                        <?php endforeach; ?>
                    </div>
                </div>
            <?php endif; ?>
        </div>
        <div class="container">
            <div class="footer__bottom">
                <p>© <?php echo esc_html(wp_date('Y')); ?> <?php bloginfo('name'); ?></p>
                <p><?php esc_html_e('Built on WordPress with the Elvinci theme.', 'elvinci'); ?></p>
            </div>
        </div>
    </footer>
</div>
<?php wp_footer(); ?>
</body>
</html>
