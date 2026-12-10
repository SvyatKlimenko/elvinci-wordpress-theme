<?php
if (function_exists('acf_register_block_type')) {
    add_action('acf/init', 'elvinci_register_acf_blocks');
}

function elvinci_register_acf_blocks()
{
    acf_register_block_type(
        array(
            'supports' => array( 'anchor' => true ),
            'name' => 'slider-block',
            'title' => __('Slider Block','elvinci'),
            'render_template' => 'blocks/slider-block.php',
            'icon' => 'images-alt2',
            'keywords' => array('Slider Block'),
            'enqueue_assets' => 'elvinci_block_assets',
        )
    );

    acf_register_block_type(
        array(
            'supports' => array( 'anchor' => true ),
            'name' => 'posts_grid_layout',
            'title' => __('Posts grid layout','elvinci'),
            'render_template' => 'blocks/posts-grid-layout-block.php',
            'icon' => 'grid-view',
            'keywords' => array('Posts grid layout','grid','posts'),
            'enqueue_assets' => 'elvinci_block_assets',
        )
    );
}

/**
 * Front-end script for the slider block, also loaded in the block editor preview.
 */
function elvinci_block_assets()
{
    if (is_admin()) {
        wp_enqueue_script('elvinci-main', get_template_directory_uri() . '/assets/js/scripts.js', ['jquery'], ELVINCI_VERSION, true);
    }
}
