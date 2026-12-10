<?php
/**
 * Header menu walker: plain links with the theme's classes.
 *
 * @package elvinci
 */

class Elvinci_Walker_Nav_Menu extends Walker_Nav_Menu
{
    /**
     * Start the element output.
     *
     * @param string   $output Passed by reference.
     * @param WP_Post  $item   Menu item.
     * @param int      $depth  Depth of the item.
     * @param stdClass $args   wp_nav_menu() arguments.
     * @param int      $id     Item ID.
     */
    public function start_el(&$output, $item, $depth = 0, $args = null, $id = 0)
    {
        $classes = empty($item->classes) ? [] : (array) $item->classes;
        $is_active = in_array('current-menu-item', $classes, true);

        $output .= sprintf(
            '<li id="menu-item-%d" class="header-nav__item item-%d">',
            (int) $item->ID,
            (int) $item->menu_order
        );

        $attributes = '';
        foreach (['title' => $item->attr_title, 'target' => $item->target, 'rel' => $item->xfn] as $name => $value) {
            if (!empty($value)) {
                $attributes .= ' ' . $name . '="' . esc_attr($value) . '"';
            }
        }

        $title = esc_html(apply_filters('the_title', $item->title, $item->ID));

        if ($item->url && '#' !== $item->url) {
            $item_output = sprintf(
                '<a class="header-nav__link js-link-hash%s" href="%s"%s%s>%s</a> ',
                $is_active ? ' active' : '',
                esc_url($item->url),
                $attributes,
                $is_active ? ' aria-current="page"' : '',
                $title
            );
        } else {
            $item_output = '<span class="header-nav__link disabled">' . $title . '</span>';
        }

        $output .= apply_filters('walker_nav_menu_start_el', $item_output, $item, $depth, $args);
    }
}
