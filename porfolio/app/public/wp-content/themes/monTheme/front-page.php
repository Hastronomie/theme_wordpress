<?php
get_header();
?>

<main>
    <section class="presentation">
    
        <?php
        //* Permet de changer ma photo de profil via la photo mise en avant de la page d'acceuil
        if (has_post_thumbnail()) : 
            the_post_thumbnail('large', ['class' => 'profil-img']); 

        else : ?>
            <img src="<?= get_theme_file_uri('assets/images/profil.webp'); ?>" alt="Mathilde" class="profil-img">
        <?php endif; ?>

        <div class="presentation-content">
            <button id="btnAccueil" ><?php bloginfo('name'); ?></button>
            <div class="presentation-text">
                <?php 
                // * Permet de changer ma bio via la page d'accueil aussi
                if (have_posts()) : while (have_posts()) : the_post(); 
                    the_content(); 
                endwhile; endif; 
                ?>
            </div>
        </div>
    </section>

    <p id="hiddenMessage" class="none">Je suis un message caché hihi (〜￣▽￣)〜<p>

    <section class="skills">
        <div class="container-column">
            <h3>Mes compétences :</h3>
            <ul>
                <?php 
                //* Récupération dynamique de toutes les compétences utilisées
                $competences = get_terms(['taxonomy' => 'competence', 'hide_empty' => false]);
                foreach ($competences as $competence) : ?>
                    <li><?= esc_html($competence->name); ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
        
        <div class="container-column">
            <h3>Mes objectifs :</h3>
            <ul>
                <?php 
                //*Pareil
                $objectifs = get_terms(['taxonomy' => 'objectif', 'hide_empty' => false]);
                foreach ($objectifs as $objectif) : ?>
                    <li><?= esc_html($objectif->name); ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    </section>
</main>

<?php get_footer(); ?>