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
            'icon' => 'block-default',
            'keywords' => array('Slider Block'),
            'example' => array(
                'attributes' => array(
                    'mode' => 'preview',
                    'data' => array(
                        'image' => '<img src="' . get_template_directory_uri() . '/blocks/slider-block.jpg" style="width:100%;display: block; margin: 0 auto;">'
                    ),
                ),
            ),
        )
    );

    acf_register_block_type(
        array(
            'supports' => array( 'anchor' => true ),
            'name' => 'posts_grid_layout',
            'title' => __('Posts grid layout','elvinci'),
            'render_template' => 'blocks/posts-grid-layout-block.php',
            'icon' => 'block-default',
            'keywords' => array('Posts grid layout','grid','posts'),
            'example' => array(
                'attributes' => array(
                    'mode' => 'preview',
                    'data' => array(
                        'image' => '<img src="' . get_template_directory_uri() . '/blocks/posts-grid-layout-block.jpg" style="width:100%;display: block; margin: 0 auto;">'
                    ),
                ),
            ),
        )
    );
}
