<?php
 
get_header();

if (have_posts()) { //grosse boucle qui s'adapte à la page en tant que tel
?>
    <ul>
        <?php
        while (have_posts()) {
            the_post(); // Obligatoire pour éviter une boucle infinie
            ?>
            <li>
            <?php
            ?>
        </li>
        <?php
        }
        ?>
    </ul>
    <?= paginate_links(['type' => 'list']); ?> 
<?php
}
 
get_footer();
