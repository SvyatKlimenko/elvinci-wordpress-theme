<?php
/**
 * Static pages.
 *
 * @package elvinci
 */

get_header();

while (have_posts()) :
    the_post(); ?>
    <article <?php post_class('article'); ?>>
        <header class="article__head container container--narrow">
            <h1 class="article__title"><?php the_title(); ?></h1>
        </header>
        <div class="article__content container container--narrow entry-content">
            <?php the_content(); ?>
        </div>
    </article>
<?php endwhile;

get_footer();
