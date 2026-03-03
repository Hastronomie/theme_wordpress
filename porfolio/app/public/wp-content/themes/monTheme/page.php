<?php
get_header();
?>
<h1><?= the_title(); ?></h1>
<?php
if (has_post_thumbnail()) {
    the_post_thumbnail();
}
?>
<p><?= the_content(); ?></p>
<?php
get_footer();