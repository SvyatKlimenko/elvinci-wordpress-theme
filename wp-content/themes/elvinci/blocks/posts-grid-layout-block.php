<?php
/**
 * ACF block: posts grid with a heading and a "read more" link per post.
 *
 * @package elvinci
 */

$section_title = get_field('title');
$featured_posts = get_field('posts');
$button_name = get_field('cta_button_name') ?: __('Read more', 'elvinci');
?>
<?php if (!empty($section_title)) : ?>
    <section class="posts-grid-layout d-flex-column pt-90 pb-90">
        <h2 class="h1"><?php echo esc_html($section_title); ?></h2>
        <?php if ($featured_posts): ?>
            <div class="posts-grid-layout__wrapper">
                <?php foreach ($featured_posts as $featured_post):
                    $permalink = get_permalink($featured_post->ID);
                    $title = get_the_title($featured_post->ID);
                    ?>
                    <div class="posts-grid-layout__item">
                        <a href="<?php echo esc_url($permalink); ?>" class="posts-grid-layout__item__img">
                            <?php
                            $thumbnail = get_the_post_thumbnail_url($featured_post->ID);
                            if ($thumbnail) {
                                elvinci_picture($thumbnail, $title);
                            }
                            ?>
                            <span class="posts-grid-layout__item__tag">
                                <?php
                                $post_tags = get_the_tags($featured_post->ID);
                                if ($post_tags) {
                                    echo esc_html(implode(' ', wp_list_pluck($post_tags, 'name')));
                                }
                                ?>
                            </span>
                        </a>
                        <div class="posts-grid-layout__item__info">
                            <div class="posts-grid-layout__item__info--date small-text"><?php echo esc_html(get_the_date('d.m.Y', $featured_post->ID)); ?></div>
                            <div class="posts-grid-layout__item__info--author small-text"><?php echo esc_html(get_the_author_meta('display_name', $featured_post->post_author)); ?></div>
                        </div>
                        <a class="posts-grid-layout__item__title h2 title-decor"
                           href="<?php echo esc_url($permalink); ?>"><?php echo esc_html($title); ?></a>
                        <p class="posts-grid-layout__item__description <?php echo empty($featured_post->post_excerpt) ? 'mb-0' : ''; ?>"><?php echo esc_html($featured_post->post_excerpt); ?></p>
                        <a class="cta-button link"
                           href="<?php echo esc_url($permalink); ?>"><?php echo esc_html($button_name); ?>
                            <span class="cta-button__arrow" aria-hidden="true"><?php echo elvinci_theme_svg('cta-arrow.svg'); // Theme file. ?></span>
                        </a>
                    </div>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>
    </section>
<?php endif; ?>
