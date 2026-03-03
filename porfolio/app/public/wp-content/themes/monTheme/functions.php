<?php
 
// Définition du namespace
namespace MonTheme;
 
function mathilde_assets() {
    wp_enqueue_style('main-style', get_stylesheet_uri());
    wp_enqueue_style('google-fonts', 'https://fonts.googleapis.com/css2?family=Libre+Franklin&display=swap', [], null);
}

function init()
{
    add_theme_support('title-tag');
    add_theme_support('post-thumbnails');
    add_action('wp_enqueue_scripts', 'MonTheme\register_assets');
    add_theme_support('menus');
    register_nav_menu('header', 'Menu principal');

    add_theme_support('custom-logo', [
        'height'      => 100,
        'width'       => 300,
        'flex-height' => true,
        'flex-width'  => true,
    ]);
    add_image_size('ma_dimension', 150, 100, true);
    if (has_post_thumbnail()) {
        the_post_thumbnail('ma_dimension');
    }

}

function types()
{
    //* Création de l'onglet projet, totalement administrable
    register_post_type('projets', [
        'labels' => [
            'singular_name' => 'Projet',
            'plural_name' => 'Projets',
            'name' => 'Projets',
            'search_items' => 'Rechercher un projet',
            'all_items' => 'Tous les projets',
            'edit_item' => 'Modifier un projet',
            'update_item' => 'Mettre à jour un projet',
            'add_new_item' => 'Ajouter un projet',
            'new_item_name' => 'Nouveau projet',
            'not_found' => 'Aucun projet trouvé',
            'menu_name' => 'Projets',
        ],
        'public' => true,
        'menu_icon' => 'dashicons-desktop',
        'supports' => ['title', 'editor', 'thumbnail', 'excerpt', 'author', 'comments'],
        'show_in_rest' => true,
        'has_archive' => true,
    ]);
}
add_action('init', 'MonTheme\types');
 
function register_assets()
{
wp_register_style('style', get_template_directory_uri().'/style.css', [], '1.0.0');
    wp_enqueue_style('style');

    wp_enqueue_style('main-style', get_stylesheet_uri(), [], '1.0.0');

    //* Chargement du JS
    wp_enqueue_script( 
        'mon-script-principal',
        get_template_directory_uri().('/assets/js/script.js'),
        [],
        '1.0.0',
        true
    );
}
add_action('wp_enqueue_scripts', 'MonTheme\register_assets');

add_action('after_setup_theme', __NAMESPACE__ . '\\init'); 

add_action('after_switch_theme', function () {
    flush_rewrite_rules();
});

add_action('switch_theme', function () {
    flush_rewrite_rules();
});

function taxonomy()
{
    //* Création du sous-menu des compétence, administrable dans Projets et assignable à ces derniers
    register_taxonomy('competence', 'projets', [
         'labels' => [
            'singular_name' => 'Compétence',
            'plural_name' => 'Compétences',
            'name' => 'Compétences',
            'search_items' => 'Rechercher une comptétence',
            'all_items' => 'Toutes les compétences',
            'edit_item' => 'Modifier une compétence',
            'update_item' => 'Mettre à jour une compétence',
            'add_new_item' => 'Ajouter une compétence',
            'new_item_name' => 'Nouvelle compétence',
            'not_found' => 'Aucune compétence trouvée',
            'menu_name' => 'Compétences',
            'rewrite' => ['slug' => 'competence'],
        ],
        'hierarchical' => false, // Les options sont affichées comme des tags et non des cases à cocher
        'show_admin_column' => true, // Affiche la colonne dans la liste des posts
        'show_in_rest' => true,
    ]);
    //* Création de la même chose pour avoir une liste d'objectifs
        register_taxonomy('objectif', 'projets', [
         'labels' => [
            'singular_name' => 'Objectif',
            'plural_name' => 'Objectifs',
            'name' => 'Objectifs',
            'search_items' => 'Rechercher un objectif',
            'all_items' => 'Tous les objectifs',
            'edit_item' => 'Modifier un objectif',
            'update_item' => 'Mettre à jour un objectif',
            'add_new_item' => 'Ajouter un objectif',
            'new_item_name' => 'Nouvel objectif',
            'not_found' => 'Aucune objectif trouvé',
            'menu_name' => 'Objectifs',
            'rewrite' => ['slug' => 'objectif'],
        ],
        'hierarchical' => false,
        'show_admin_column' => true,
        'show_in_rest' => true,
    ]);
}

add_action('init', 'MonTheme\taxonomy');

function add_meta_save_link()
{
    add_meta_box('save_link', 'Réglage Visites', 'MonTheme\save_link_option', ['projets'], 'side');

}
add_action('add_meta_boxes', 'MonTheme\add_meta_save_link');

function save_link_meta($post_id)
{
    if (isset($_POST['save_link'])) {
        update_post_meta($post_id, 'link', $_POST['save_link']);
    }
}
 
add_action('save_post', 'MonTheme\save_link_meta');

function save_link_option()
{
    //* Permet d'assigner le lien spécifique d'un projet dans chaque bouton
    $value = get_post_meta(get_the_ID(), 'link', true) ?? "";
    ?>
        <input type="text" name="save_link" id="link" value="<?= $value; ?>">
        <label for="link">GitHub</label>
    <?php
}

function update_link()
{
    // Récupération de l'ID du post actuel
    $post_id = get_the_ID();
    // Récupération de la valeur du meta show_link
    $show_link = get_post_meta($post_id, 'link', true) ?? false;
    // Si la valeur du meta show_link est true, on incrémente le meta link
    if ($show_link) {
        // Récupération de la valeur précédente
        $link = get_post_meta($post_id, 'link', true) ?? "";
    }
}
 
add_action('wp_head', 'MonTheme\update_link');

function add_link_column($columns)
{
    $columns['link'] = 'lien';
    return $columns;
}
add_filter('manage_post_posts_columns', 'MonTheme\add_link_column');

function add_link_column_content($column, $post_id)
{
    if ($column === 'link') {
        echo get_post_meta($post_id, 'link', true);
    }
}
add_action('manage_post_posts_custom_column', 'MonTheme\add_link_column_content', 10, 2);

require_once 'optionFooterPage.php';
$optionsFooterPage = new OptionsFooterPage();
$optionsFooterPage->register();