<?php
/**
 * Template helpers.
 *
 * @package elvinci
 */

/**
 * URL of the logo set in Customizer, or an empty string.
 */
function elvinci_custom_logo_url(): string
{
    $image = wp_get_attachment_image_src((int) get_theme_mod('custom_logo'), 'full');

    return $image ? $image[0] : '';
}

/**
 * Inline an uploaded SVG attachment (ACF image array) with only safe SVG tags kept.
 * Uploaded files can contain scripts, so the markup is filtered with wp_kses.
 *
 * @param array $image ACF image field value.
 */
function elvinci_attachment_svg(array $image): string
{
    $path = !empty($image['ID']) ? get_attached_file((int) $image['ID']) : '';
    if (!$path || 'svg' !== strtolower(pathinfo($path, PATHINFO_EXTENSION)) || !is_readable($path)) {
        return !empty($image['url'])
            ? '<img src="' . esc_url($image['url']) . '" alt="' . esc_attr($image['alt'] ?? '') . '">'
            : '';
    }

    $shape = ['d' => true, 'fill' => true, 'stroke' => true, 'stroke-width' => true, 'stroke-linecap' => true,
        'stroke-linejoin' => true, 'fill-rule' => true, 'clip-rule' => true, 'transform' => true, 'opacity' => true,
        'cx' => true, 'cy' => true, 'r' => true, 'rx' => true, 'ry' => true, 'x' => true, 'y' => true,
        'width' => true, 'height' => true, 'points' => true, 'x1' => true, 'x2' => true, 'y1' => true, 'y2' => true,
        'class' => true, 'id' => true, 'clip-path' => true];
    $allowed = [
        'svg' => ['xmlns' => true, 'viewbox' => true, 'width' => true, 'height' => true, 'fill' => true,
            'class' => true, 'aria-hidden' => true, 'role' => true, 'focusable' => true],
        'g' => $shape, 'path' => $shape, 'circle' => $shape, 'ellipse' => $shape, 'rect' => $shape,
        'line' => $shape, 'polyline' => $shape, 'polygon' => $shape, 'defs' => [], 'title' => [],
        'clippath' => ['id' => true],
    ];

    return wp_kses((string) file_get_contents($path), $allowed);
}

/**
 * Estimated reading time in minutes (200 words per minute, at least 1).
 */
function elvinci_reading_time(int $post_id): int
{
    // Unicode-aware word count: str_word_count() only knows ASCII letters.
    $words = (int) preg_match_all('/[\p{L}\p{N}][\p{L}\p{N}\p{M}\'’-]*/u', wp_strip_all_tags((string) get_post_field('post_content', $post_id)));

    return max(1, (int) ceil($words / 200));
}

/**
 * First category of a post, or null.
 */
function elvinci_primary_category(int $post_id): ?WP_Term
{
    $categories = get_the_category($post_id);

    return $categories ? $categories[0] : null;
}

/**
 * Category label as a link.
 */
function elvinci_category_badge(int $post_id, string $extra = ''): void
{
    $category = elvinci_primary_category($post_id);
    if (!$category) {
        return;
    }
    printf(
        '<a class="badge" href="%s">%s%s</a>',
        esc_url(get_category_link($category)),
        esc_html($category->name),
        $extra ? ' · ' . esc_html($extra) : ''
    );
}

/**
 * "By Author · Date · N min read" line.
 */
function elvinci_post_meta(int $post_id, bool $compact = false): void
{
    $post = get_post($post_id);
    if (!$post) {
        return;
    }
    $minutes = elvinci_reading_time($post_id);
    $parts = [
        /* translators: %s: author name */
        sprintf(__('By %s', 'elvinci'), get_the_author_meta('display_name', (int) $post->post_author)),
        get_the_date('', $post),
        /* translators: %d: minutes */
        sprintf(_n('%d min read', '%d min read', $minutes, 'elvinci'), $minutes),
    ];
    if ($compact) {
        array_shift($parts);
    }
    echo '<p class="meta"><span>' . implode('</span><span>', array_map('esc_html', $parts)) . '</span></p>';
}

/**
 * Short excerpt for cards.
 */
function elvinci_card_excerpt(int $post_id, int $words = 22): string
{
    $post = get_post($post_id);
    $text = $post && $post->post_excerpt ? $post->post_excerpt : (string) get_post_field('post_content', $post_id);

    return wp_trim_words(wp_strip_all_tags(strip_shortcodes($text)), $words, '…');
}

/**
 * Bundled social icon (Feather icons, MIT) picked by the link's host or title.
 * The footer uses it first, so the icons work without uploaded SVG attachments.
 */
function elvinci_social_icon(string $url, string $title = ''): string
{
    $host = strtolower((string) wp_parse_url($url, PHP_URL_HOST)) . ' ' . strtolower($title);
    $icons = [
        'twitter' => '<path d="M23 3a10.9 10.9 0 0 1-3.14 1.53 4.48 4.48 0 0 0-7.86 3v1A10.66 10.66 0 0 1 3 4s-4 9 5 13a11.64 11.64 0 0 1-7 2c9 5 20 0 20-11.5a4.5 4.5 0 0 0-.08-.83A7.72 7.72 0 0 0 23 3z"/>',
        'x.com' => '<path d="M4 4l16 16M20 4L4 20"/>',
        'instagram' => '<rect x="2" y="2" width="20" height="20" rx="5" ry="5"/><path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"/><line x1="17.5" y1="6.5" x2="17.51" y2="6.5"/>',
        'facebook' => '<path d="M18 2h-3a5 5 0 0 0-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 0 1 1-1h3z"/>',
        'linkedin' => '<path d="M16 8a6 6 0 0 1 6 6v7h-4v-7a2 2 0 0 0-2-2 2 2 0 0 0-2 2v7h-4v-7a6 6 0 0 1 6-6z"/><rect x="2" y="9" width="4" height="12"/><circle cx="4" cy="4" r="2"/>',
        'github' => '<path d="M9 19c-5 1.5-5-2.5-7-3m14 6v-3.87a3.37 3.37 0 0 0-.94-2.61c3.14-.35 6.44-1.54 6.44-7A5.44 5.44 0 0 0 20 4.77 5.07 5.07 0 0 0 19.91 1S18.73.65 16 2.48a13.38 13.38 0 0 0-7 0C6.27.65 5.09 1 5.09 1A5.07 5.07 0 0 0 5 4.77a5.44 5.44 0 0 0-1.5 3.78c0 5.42 3.3 6.61 6.44 7A3.37 3.37 0 0 0 9 18.13V22"/>',
        'youtube' => '<path d="M22.54 6.42a2.78 2.78 0 0 0-1.94-2C18.88 4 12 4 12 4s-6.88 0-8.6.46a2.78 2.78 0 0 0-1.94 2A29 29 0 0 0 1 11.75a29 29 0 0 0 .46 5.33A2.78 2.78 0 0 0 3.4 19c1.72.46 8.6.46 8.6.46s6.88 0 8.6-.46a2.78 2.78 0 0 0 1.94-2 29 29 0 0 0 .46-5.25 29 29 0 0 0-.46-5.33z"/><polygon points="9.75 15.02 15.5 11.75 9.75 8.48 9.75 15.02"/>',
    ];
    foreach ($icons as $key => $shape) {
        if (str_contains($host, $key)) {
            return '<svg class="social__icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" focusable="false">' . $shape . '</svg>';
        }
    }

    return '';
}
