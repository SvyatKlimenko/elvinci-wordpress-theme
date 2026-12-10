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
 * Inline an SVG that ships with the theme (assets/img), read from disk.
 */
function elvinci_theme_svg(string $file): string
{
    $path = get_template_directory() . '/assets/img/' . basename($file);

    return is_readable($path) ? (string) file_get_contents($path) : '';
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
 * Print a <picture> with a WebP source when WebP Express has generated one.
 *
 * @param string $url   Image URL.
 * @param string $alt   Alt text; defaults to the file name.
 * @param string $class Class for the <picture> element.
 */
function elvinci_picture(string $url, string $alt = '', string $class = 'd-flex'): void
{
    $webp_url = elvinci_webp_url($url);
    $webp_path = ABSPATH . ltrim((string) wp_parse_url($webp_url, PHP_URL_PATH), '/');
    $image = wp_get_attachment_image_src(attachment_url_to_postid($url), 'full');
    $alt = '' !== $alt ? $alt : pathinfo($url, PATHINFO_FILENAME);

    echo '<picture class="' . esc_attr($class) . '">';
    if (file_exists($webp_path)) {
        echo '<source srcset="' . esc_url($webp_url) . '" type="image/webp">';
    }
    printf(
        '<img src="%s" alt="%s"%s loading="lazy">',
        esc_url($url),
        esc_attr($alt),
        $image ? sprintf(' width="%d" height="%d"', (int) $image[1], (int) $image[2]) : ''
    );
    echo '</picture>';
}

/**
 * WebP Express stores converted images under wp-content/webp-express/webp-images.
 */
function elvinci_webp_url(string $url): string
{
    $from = str_contains($url, 'wp-content/themes') ? 'wp-content/themes' : 'wp-content/uploads';

    return str_replace($from, 'wp-content/webp-express/webp-images/' . substr($from, strlen('wp-content/')), $url) . '.webp';
}
