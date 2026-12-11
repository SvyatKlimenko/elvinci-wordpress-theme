<?php
/**
 * Search form.
 *
 * @package elvinci
 */

$search_id = wp_unique_id('search-');
?>
<form role="search" method="get" class="search-box" action="<?php echo esc_url(home_url('/')); ?>">
    <label class="screen-reader-text" for="<?php echo esc_attr($search_id); ?>"><?php esc_html_e('Search', 'elvinci'); ?></label>
    <svg class="search-box__icon" viewBox="0 0 24 24" width="16" height="16" aria-hidden="true"><circle cx="11" cy="11" r="7" fill="none" stroke="currentColor" stroke-width="2"/><path d="M20 20l-4-4" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
    <input class="search-box__input" type="search" id="<?php echo esc_attr($search_id); ?>" name="s"
           value="<?php echo esc_attr(get_search_query()); ?>" placeholder="<?php esc_attr_e('Search…', 'elvinci'); ?>">
</form>
