<?php
/**
 * Home page sections below the hero and the latest posts:
 * editor's pick, one column per topic and a short "about the journal" band.
 * Built from native WordPress data, so they work with or without ACF Pro.
 *
 * @package elvinci
 */

// Editor's pick: the newest sticky post, otherwise the longest recent post that is not
// already in the hero (the three newest posts and any ids the caller passes).
$pick_id = 0;
$in_hero = array_map('intval', (array) ($args['exclude'] ?? []));
$sticky = get_option('sticky_posts', []);
if ($sticky) {
    $pick_id = (int) (get_posts(['post__in' => array_map('intval', $sticky), 'fields' => 'ids', 'numberposts' => 1, 'ignore_sticky_posts' => true])[0] ?? 0);
}
if (!$pick_id) {
    $recent = get_posts(['numberposts' => 12, 'fields' => 'ids', 'ignore_sticky_posts' => true]);
    $in_hero = array_merge($in_hero, array_slice($recent, 0, 3));
    $recent = array_diff($recent, $in_hero);
    $longest = 0;
    foreach ($recent as $recent_id) {
        $words = str_word_count(wp_strip_all_tags((string) get_post_field('post_content', $recent_id)));
        if ($words > $longest && has_post_thumbnail($recent_id)) {
            $longest = $words;
            $pick_id = (int) $recent_id;
        }
    }
}

$topic_terms = get_terms(['taxonomy' => 'category', 'hide_empty' => true, 'orderby' => 'count', 'order' => 'DESC', 'number' => 3]);
$topic_tags = get_terms(['taxonomy' => 'post_tag', 'hide_empty' => true]);
$post_count = (int) wp_count_posts()->publish;
$topic_count = is_wp_error($topic_terms) ? 0 : count(get_terms(['taxonomy' => 'category', 'hide_empty' => true, 'fields' => 'ids']));
?>

<?php if ($pick_id) :
    $pick_link = get_permalink($pick_id);
    $pick_title = get_the_title($pick_id); ?>
    <section class="section pick" aria-labelledby="pick-title">
        <div class="container pick__inner">
            <a class="pick__media" href="<?php echo esc_url($pick_link); ?>" tabindex="-1" aria-hidden="true">
                <?php echo get_the_post_thumbnail($pick_id, 'large', ['alt' => '', 'loading' => 'lazy', 'sizes' => '(min-width: 992px) 640px, 100vw']); ?>
            </a>
            <div class="pick__body">
                <p class="kicker"><?php esc_html_e("Editor's pick", 'elvinci'); ?></p>
                <h2 class="pick__title" id="pick-title"><a href="<?php echo esc_url($pick_link); ?>"><?php echo esc_html($pick_title); ?></a></h2>
                <p class="pick__excerpt"><?php echo esc_html(elvinci_card_excerpt($pick_id, 40)); ?></p>
                <?php elvinci_post_meta($pick_id); ?>
                <a class="button" href="<?php echo esc_url($pick_link); ?>">
                    <?php esc_html_e('Read the story', 'elvinci'); ?><span class="screen-reader-text">: <?php echo esc_html($pick_title); ?></span>
                </a>
            </div>
        </div>
    </section>
<?php endif; ?>

<?php if (!is_wp_error($topic_terms) && $topic_terms) : ?>
    <section class="section section--tint by-topic" aria-labelledby="by-topic-title">
        <div class="container">
            <div class="section-title">
                <h2 id="by-topic-title"><?php esc_html_e('Read by topic', 'elvinci'); ?></h2>
            </div>
            <div class="by-topic__grid">
                <?php foreach ($topic_terms as $term) :
                    $term_posts = get_posts(['numberposts' => 3, 'fields' => 'ids', 'cat' => $term->term_id, 'ignore_sticky_posts' => true]);
                    if (!$term_posts) {
                        continue;
                    }
                    $lead_id = (int) array_shift($term_posts); ?>
                    <div class="by-topic__col">
                        <a class="by-topic__head" href="<?php echo esc_url(get_term_link($term)); ?>">
                            <span><?php echo esc_html($term->name); ?></span>
                            <span class="by-topic__count">
                                <?php
                                /* translators: %d: number of stories in the topic. */
                                echo esc_html(sprintf(_n('%d story', '%d stories', (int) $term->count, 'elvinci'), (int) $term->count));
                                ?>
                            </span>
                        </a>
                        <a class="by-topic__lead" href="<?php echo esc_url(get_permalink($lead_id)); ?>">
                            <span class="by-topic__media">
                                <?php echo get_the_post_thumbnail($lead_id, 'medium_large', ['alt' => '', 'loading' => 'lazy', 'sizes' => '(min-width: 992px) 380px, 100vw']); ?>
                            </span>
                            <span class="by-topic__title"><?php echo esc_html(get_the_title($lead_id)); ?></span>
                        </a>
                        <?php if ($term_posts) : ?>
                            <ul class="by-topic__list">
                                <?php foreach ($term_posts as $more_id) : ?>
                                    <li>
                                        <a href="<?php echo esc_url(get_permalink($more_id)); ?>"><?php echo esc_html(get_the_title($more_id)); ?></a>
                                        <span class="by-topic__time">
                                            <?php
                                            /* translators: %d: minutes. */
                                            echo esc_html(sprintf(__('%d min read', 'elvinci'), elvinci_reading_time((int) $more_id)));
                                            ?>
                                        </span>
                                    </li>
                                <?php endforeach; ?>
                            </ul>
                        <?php endif; ?>
                    </div>
                <?php endforeach; ?>
            </div>
            <?php if (!is_wp_error($topic_tags) && $topic_tags) : ?>
                <ul class="tags">
                    <?php foreach ($topic_tags as $term) : ?>
                        <li><a class="tag-pill" href="<?php echo esc_url(get_term_link($term)); ?>"><?php echo esc_html(ltrim($term->name, '#')); ?></a></li>
                    <?php endforeach; ?>
                </ul>
            <?php endif; ?>
        </div>
    </section>
<?php endif; ?>

<section class="section journal" aria-labelledby="journal-title">
    <div class="container">
        <div class="journal__inner">
        <div class="journal__text">
            <p class="kicker"><?php esc_html_e('About the journal', 'elvinci'); ?></p>
            <h2 class="journal__title" id="journal-title"><?php esc_html_e('Short reads for slow evenings', 'elvinci'); ?></h2>
            <p><?php echo esc_html(get_bloginfo('description')); ?>. <?php esc_html_e('One new story every couple of weeks: what worked, what did not, and the photos to go with it.', 'elvinci'); ?></p>
            <a class="button button--ghost" href="<?php echo esc_url(get_feed_link()); ?>"><?php esc_html_e('Follow by RSS', 'elvinci'); ?></a>
        </div>
        <dl class="journal__stats">
            <div>
                <dt><?php esc_html_e('Stories', 'elvinci'); ?></dt>
                <dd><?php echo esc_html((string) $post_count); ?></dd>
            </div>
            <div>
                <dt><?php esc_html_e('Topics', 'elvinci'); ?></dt>
                <dd><?php echo esc_html((string) $topic_count); ?></dd>
            </div>
            <div>
                <dt><?php esc_html_e('Since', 'elvinci'); ?></dt>
                <dd><?php
                    $first = get_posts(['numberposts' => 1, 'order' => 'ASC', 'fields' => 'ids', 'ignore_sticky_posts' => true]);
                    echo esc_html($first ? get_the_date('Y', $first[0]) : wp_date('Y'));
                ?></dd>
            </div>
        </dl>
        </div>
    </div>
</section>
