<?php get_header();?>

<main class="with-sidebar">
    
    <?php 
    //* Je sécurise les posts dans une variable pour éviter de toucher à la boucle principale
    global $wp_query;
    $lesprojets = $wp_query->posts; 
    
    if (empty($lesprojets)) {
        echo '<p>Aucun projet trouvé. Vérifiez que vos projets sont bien publiés.</p>';
        echo '</main>';
        get_footer();
        exit;
    }
    ?>

    <aside class="sommaire">
        <h3>Sommaire :</h3>
        <ul>
            <?php foreach ($lesprojets as $projets) : ?>
                <li>
                    <a href="#post-<?= $projets->ID; ?>"><?= get_the_title($projets); ?></a>
                </li>
            <?php endforeach; ?>
        </ul>
    </aside>

    <section class="project">
        <?php foreach ($lesprojets as $post) : 
            //* Je récupère les projets créés, affiche leur nom, tags (compétences), leur image de mide en avant pour image d'illustration et un 
            //* bouton vers leurs liens tout ça modifiable depuis leur page 
            setup_postdata($post); 
            
            $github = get_post_meta(get_the_ID(), 'github_url', true);
        ?>
            <article id="post-<?php the_ID(); ?>" <?php post_class(); ?>>
                
                <h2><?php the_title(); ?></h2>
                
                <div class="project-content">
                    <p><strong>Langages :</strong> <?php
                        $terms = get_the_terms(get_the_ID(), 'competence');

                        if ($terms && !is_wp_error($terms)) {
                            $noms_competences = wp_list_pluck($terms, 'name');
                            echo esc_html(implode(', ', $noms_competences));
                        }
                    ?></p>
                    <div class="project-row">
                    
                        <?php if (has_post_thumbnail()) : ?>
                            <div class="project-img">
                                <?php the_post_thumbnail('medium'); ?>
                            </div>
                        <?php endif; ?>

                        <div class="project-text">
                            <?php the_content(); ?>
                        </div>

                    </div>

                    <?php
                    $github = get_post_meta(get_the_ID(), 'link', true) ?? false;

                    if (!empty($github)) : ?>
                        <a href="<?= esc_url($github); ?>" class="btn-git" target="_blank">Voir sur GitHub</a>                    <?php endif; ?>
                </div>

            </article>
        <?php endforeach; wp_reset_postdata(); ?>
    </section>

</main>

<?php get_footer(); ?>