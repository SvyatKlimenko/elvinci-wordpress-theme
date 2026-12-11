<?php
/**
 * Admin polish: an "Editorial desk" dashboard widget, cover and reading-time
 * columns in the posts list, a branded login screen and a quieter dashboard.
 *
 * @package elvinci
 */

/**
 * Dashboard: drop the welcome panel, the WordPress news feed and Quick Draft,
 * and put the editorial widget first.
 */
add_action('wp_dashboard_setup', function () {
    remove_action('welcome_panel', 'wp_welcome_panel');
    remove_meta_box('dashboard_primary', 'dashboard', 'side');
    remove_meta_box('dashboard_quick_press', 'dashboard', 'side');
    remove_meta_box('dashboard_site_health', 'dashboard', 'normal');

    wp_add_dashboard_widget('elvinci_editorial_desk', __('Editorial desk', 'elvinci'), 'elvinci_editorial_desk_widget');

    // The desk gets the first column; "At a Glance" and "Activity" move to the second.
    global $wp_meta_boxes;
    $normal = $wp_meta_boxes['dashboard']['normal']['core'] ?? [];
    $side = $wp_meta_boxes['dashboard']['side']['core'] ?? [];
    foreach (['dashboard_right_now', 'dashboard_activity'] as $box) {
        if (isset($normal[$box])) {
            $side[$box] = $normal[$box];
            unset($normal[$box]);
        }
    }
    $wp_meta_boxes['dashboard']['normal']['core'] = $normal;
    $wp_meta_boxes['dashboard']['side']['core'] = $side;
});

/**
 * Editorial desk: post counts, words published, stories per topic,
 * the latest posts with covers and posts that still miss something.
 */
function elvinci_editorial_desk_widget(): void
{
    $counts = wp_count_posts();
    $published = get_posts(['numberposts' => -1, 'fields' => 'ids', 'post_status' => 'publish']);
    $words = 0;
    $missing = [];
    foreach ($published as $post_id) {
        $words += str_word_count(wp_strip_all_tags((string) get_post_field('post_content', $post_id)));
        $gaps = [];
        if (!has_post_thumbnail($post_id)) {
            $gaps[] = __('cover image', 'elvinci');
        }
        if (!has_excerpt($post_id)) {
            $gaps[] = __('excerpt', 'elvinci');
        }
        if (!get_the_tags($post_id)) {
            $gaps[] = __('tags', 'elvinci');
        }
        if ($gaps) {
            $missing[$post_id] = $gaps;
        }
    }
    $terms = get_terms(['taxonomy' => 'category', 'hide_empty' => true, 'orderby' => 'count', 'order' => 'DESC']);
    $max = 1;
    if (!is_wp_error($terms)) {
        foreach ($terms as $term) {
            $max = max($max, (int) $term->count);
        }
    }
    $latest = get_posts(['numberposts' => 3, 'post_status' => ['publish', 'future', 'draft'], 'fields' => 'ids']);
    ?>
    <div class="elv-desk">
        <ul class="elv-desk__stats">
            <li><strong><?php echo esc_html(number_format_i18n((int) $counts->publish)); ?></strong><span><?php esc_html_e('Published', 'elvinci'); ?></span></li>
            <li><strong><?php echo esc_html(number_format_i18n((int) $counts->draft)); ?></strong><span><?php esc_html_e('Drafts', 'elvinci'); ?></span></li>
            <li><strong><?php echo esc_html(number_format_i18n((int) $counts->future)); ?></strong><span><?php esc_html_e('Scheduled', 'elvinci'); ?></span></li>
            <li><strong><?php echo esc_html(number_format_i18n($words)); ?></strong><span><?php esc_html_e('Words live', 'elvinci'); ?></span></li>
        </ul>

        <?php if (!is_wp_error($terms) && $terms) : ?>
            <h3 class="elv-desk__heading"><?php esc_html_e('Stories per topic', 'elvinci'); ?></h3>
            <ul class="elv-desk__bars">
                <?php foreach ($terms as $term) : ?>
                    <li>
                        <a href="<?php echo esc_url(admin_url('edit.php?category_name=' . $term->slug)); ?>"><?php echo esc_html($term->name); ?></a>
                        <span class="elv-desk__bar"><span style="width: <?php echo esc_attr((string) round(100 * (int) $term->count / $max)); ?>%"></span></span>
                        <span class="elv-desk__num"><?php echo esc_html((string) $term->count); ?></span>
                    </li>
                <?php endforeach; ?>
            </ul>
        <?php endif; ?>

        <h3 class="elv-desk__heading"><?php esc_html_e('Latest', 'elvinci'); ?></h3>
        <ul class="elv-desk__latest">
            <?php foreach ($latest as $post_id) :
                $status = get_post_status($post_id); ?>
                <li>
                    <span class="elv-desk__thumb"><?php echo get_the_post_thumbnail($post_id, 'thumbnail', ['alt' => '']); ?></span>
                    <span class="elv-desk__title">
                        <a href="<?php echo esc_url((string) get_edit_post_link($post_id)); ?>"><?php echo esc_html(get_the_title($post_id)); ?></a>
                        <span><?php
                            echo esc_html(get_the_date('', $post_id));
                            echo ' · ';
                            /* translators: %d: minutes. */
                            echo esc_html(sprintf(__('%d min read', 'elvinci'), elvinci_reading_time((int) $post_id)));
                        ?></span>
                    </span>
                    <?php if ('publish' !== $status) : ?>
                        <span class="elv-desk__status"><?php echo esc_html(get_post_status_object($status)->label ?? $status); ?></span>
                    <?php endif; ?>
                </li>
            <?php endforeach; ?>
        </ul>

        <h3 class="elv-desk__heading"><?php esc_html_e('Needs attention', 'elvinci'); ?></h3>
        <?php if ($missing) : ?>
            <ul class="elv-desk__todo">
                <?php foreach (array_slice($missing, 0, 4, true) as $post_id => $gaps) : ?>
                    <li>
                        <a href="<?php echo esc_url((string) get_edit_post_link($post_id)); ?>"><?php echo esc_html(get_the_title($post_id)); ?></a>
                        <?php /* translators: %s: list of missing fields. */ ?>
                        <span><?php echo esc_html(sprintf(__('No %s', 'elvinci'), implode(', ', $gaps))); ?></span>
                    </li>
                <?php endforeach; ?>
            </ul>
        <?php else : ?>
            <p class="elv-desk__ok"><?php esc_html_e('Every published story has a cover, an excerpt and tags.', 'elvinci'); ?></p>
        <?php endif; ?>

        <p class="elv-desk__actions">
            <a class="button button-primary" href="<?php echo esc_url(admin_url('post-new.php')); ?>"><?php esc_html_e('Write a story', 'elvinci'); ?></a>
            <a class="button" href="<?php echo esc_url(admin_url('edit-tags.php?taxonomy=category')); ?>"><?php esc_html_e('Topics', 'elvinci'); ?></a>
            <a class="button" href="<?php echo esc_url(home_url('/')); ?>"><?php esc_html_e('View site', 'elvinci'); ?></a>
        </p>
    </div>
    <?php
}

/**
 * Posts list: a cover thumbnail before the title and the reading time after it.
 */
add_filter('manage_post_posts_columns', function (array $columns): array {
    $result = [];
    foreach ($columns as $key => $label) {
        if ('title' === $key) {
            $result['elvinci_cover'] = '<span class="screen-reader-text">' . esc_html__('Cover', 'elvinci') . '</span>';
        }
        $result[$key] = $label;
        if ('title' === $key) {
            $result['elvinci_reading'] = esc_html__('Reading time', 'elvinci');
        }
    }
    return $result;
});

add_action('manage_post_posts_custom_column', function (string $column, int $post_id): void {
    if ('elvinci_cover' === $column) {
        $thumb = get_the_post_thumbnail($post_id, 'thumbnail', ['alt' => '']);
        echo $thumb ?: '<span class="elv-nocover" aria-label="' . esc_attr__('No cover image', 'elvinci') . '">—</span>'; // Core markup.
    }
    if ('elvinci_reading' === $column) {
        /* translators: %d: minutes. */
        echo esc_html(sprintf(__('%d min', 'elvinci'), elvinci_reading_time($post_id)));
    }
}, 10, 2);

/**
 * Admin styles for the widget and the posts list. Small enough to stay inline.
 */
add_action('admin_head', function () {
    $screen = get_current_screen();
    if (!$screen || !in_array($screen->id, ['dashboard', 'edit-post'], true)) {
        return;
    }
    ?>
    <style>
        .elv-desk__stats{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;margin:4px 0 18px;padding:0}
        .elv-desk__stats li{margin:0;padding:12px;border:1px solid #dcd9d1;border-radius:8px;background:#f6f5f1}
        .elv-desk__stats strong{display:block;font-size:22px;line-height:1.1;color:#111318}
        .elv-desk__stats span{font-size:12px;color:#5c616c}
        .elv-desk__heading{margin:18px 0 8px!important;font-size:11px!important;font-weight:600!important;letter-spacing:.1em;text-transform:uppercase;color:#5c616c!important}
        .elv-desk__bars li{display:grid;grid-template-columns:110px 1fr 24px;gap:10px;align-items:center;margin:0 0 6px}
        .elv-desk__bar{height:8px;border-radius:4px;background:#eceae3;overflow:hidden}
        .elv-desk__bar span{display:block;height:100%;border-radius:4px;background:#2446d8}
        .elv-desk__num{text-align:right;font-weight:600}
        .elv-desk__latest li{display:flex;gap:10px;align-items:center;margin:0;padding:8px 0;border-top:1px solid #f0eee8}
        .elv-desk__thumb{flex:0 0 44px;width:44px;height:44px;border-radius:6px;overflow:hidden;background:#eceae3}
        .elv-desk__thumb img{width:100%;height:100%;object-fit:cover}
        .elv-desk__title{display:flex;flex-direction:column;flex:1;min-width:0}
        .elv-desk__title a{font-weight:600}
        .elv-desk__title span{font-size:12px;color:#5c616c}
        .elv-desk__status{padding:2px 8px;border-radius:999px;background:#fff4d6;font-size:11px;font-weight:600}
        .elv-desk__todo li{display:flex;justify-content:space-between;gap:12px;margin:0;padding:6px 0;border-top:1px solid #f0eee8}
        .elv-desk__todo span{font-size:12px;color:#b45309}
        .elv-desk__ok{color:#15803d}
        .elv-desk__actions{display:flex;flex-wrap:wrap;gap:8px;margin:18px 0 0}
        .column-elvinci_cover{width:64px}
        .column-elvinci_cover img{width:52px;height:52px;border-radius:6px;object-fit:cover;display:block}
        .column-elvinci_reading{width:110px}
        .elv-nocover{display:flex;align-items:center;justify-content:center;width:52px;height:52px;border-radius:6px;background:#eceae3;color:#5c616c}
        @media (max-width:782px){.elv-desk__stats{grid-template-columns:repeat(2,1fr)}.column-elvinci_cover,.column-elvinci_reading{display:none}}
    </style>
    <?php
});

/**
 * Login screen in the journal's colours, with the site name instead of the WordPress logo.
 */
add_action('login_enqueue_scripts', function () {
    ?>
    <style>
        body.login{background:#f6f5f1;color:#111318}
        body.login h1.wp-login-logo a{width:auto;height:auto;margin-bottom:28px;background:none;text-indent:0;overflow:visible;font:800 28px/1.1 'Arial Narrow',system-ui,sans-serif;letter-spacing:.02em;text-transform:uppercase;color:#111318}
        body.login h1.wp-login-logo a::after{content:'Editor sign-in';display:block;margin-top:8px;font:600 11px/1 system-ui,sans-serif;letter-spacing:.16em;color:#2446d8}
        body.login form#loginform,body.login form#lostpasswordform{border:1.5px solid #111318;border-radius:14px;box-shadow:8px 8px 0 #2446d8}
        body.login form input[type=text],body.login form input[type=password]{border-color:#dcd9d1;border-radius:8px}
        body.login form input[type=text]:focus,body.login form input[type=password]:focus{border-color:#2446d8;box-shadow:0 0 0 1px #2446d8}
        body.login.wp-core-ui .button-primary{background:#111318;border-color:#111318;border-radius:8px}
        body.login.wp-core-ui .button-primary:hover,body.login.wp-core-ui .button-primary:focus{background:#2446d8;border-color:#2446d8}
        body.login #backtoblog a,body.login #nav a{color:#5c616c}
        body.login .message,body.login .notice{border-left-color:#2446d8}
    </style>
    <?php
});
add_filter('login_headerurl', fn () => home_url('/'));
add_filter('login_headertext', fn () => get_bloginfo('name'));

/**
 * Footer line in the admin.
 */
add_filter('admin_footer_text', function () {
    return esc_html__('Elvinci Journal · theme and admin tweaks by Sviatoslav Klymenko', 'elvinci');
});
