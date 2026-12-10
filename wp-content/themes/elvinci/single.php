<?php
/**
 * Single post.
 *
 * @package elvinci
 */

get_header();

while (have_posts()) :
    the_post();
    $post_id = get_the_ID();
    ?>
    <article <?php post_class('article'); ?>>
        <header class="article__head container container--narrow">
            <?php elvinci_category_badge($post_id); ?>
            <h1 class="article__title"><?php the_title(); ?></h1>
            <?php elvinci_post_meta($post_id); ?>
        </header>
        <?php if (has_post_thumbnail()) : ?>
            <figure class="article__cover container">
                <?php the_post_thumbnail('full', ['loading' => 'eager', 'fetchpriority' => 'high', 'sizes' => '(min-width: 1240px) 1200px, 100vw']); ?>
            </figure>
        <?php endif; ?>
        <div class="article__content container container--narrow entry-content">
            <?php the_content(); ?>
        </div>
        <?php $post_tags = get_the_tags(); ?>
        <?php if ($post_tags) : ?>
            <footer class="container container--narrow">
                <ul class="tags">
                    <?php foreach ($post_tags as $term) : ?>
                        <li><a class="tag" href="<?php echo esc_url(get_tag_link($term)); ?>"><?php echo esc_html(ltrim($term->name, '#')); ?></a></li>
                    <?php endforeach; ?>
                </ul>
            </footer>
        <?php endif; ?>
    </article>

    <?php
    $more = get_posts(['numberposts' => 3, 'fields' => 'ids', 'post__not_in' => [$post_id]]);
    if ($more) : ?>
        <section class="section section--tint">
            <div class="container">
                <div class="section-title">
                    <h2><?php esc_html_e('More stories', 'elvinci'); ?></h2>
                </div>
                <div class="cards">
                    <?php foreach ($more as $more_id) {
                        get_template_part('template-parts/post-card', null, ['post_id' => $more_id]);
                    } ?>
                </div>
            </div>
        </section>
    <?php endif;
endwhile;

get_footer();
