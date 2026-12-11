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
        <?php $bio = get_the_author_meta('description'); ?>
        <?php if ($bio) : ?>
            <aside class="author-box container container--narrow" aria-label="<?php esc_attr_e('About the author', 'elvinci'); ?>">
                <span class="author-box__initials" aria-hidden="true"><?php
                    echo esc_html(mb_substr(get_the_author_meta('first_name') ?: get_the_author(), 0, 1) . mb_substr((string) get_the_author_meta('last_name'), 0, 1));
                ?></span>
                <div>
                    <p class="author-box__name"><?php the_author(); ?></p>
                    <p class="author-box__bio"><?php echo esc_html($bio); ?></p>
                </div>
            </aside>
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
