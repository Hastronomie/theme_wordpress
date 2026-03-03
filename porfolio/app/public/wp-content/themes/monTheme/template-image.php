<?php
/*
Template Name: Image full width
Template Post Type: page, post
*/
 
get_header();
?>
<div class="container mx-auto">
    <h1 class='text-3xl font-bold'><?= the_title(); ?></h1>
    <h2>Cette page utilise le template 'template-image.php'</h2>
    <?php
    if (has_post_thumbnail()) {
        the_post_thumbnail('full', ['class' => 'full-width']);
    }
    ?>
    <p><?= the_content(); ?></p>
</div>
<?php
get_footer();