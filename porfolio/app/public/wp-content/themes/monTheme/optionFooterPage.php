<?php
 
 
namespace MonTheme;
 
class OptionsFooterPage
{
    public function register()
    {
        add_action('admin_menu', [$this, 'add_menu']);
        add_action('admin_init', [$this, 'register_settings']);
    }
 
     public function register_settings()
    {
        // Enregistrement des paramètres
        register_setting('pied_de_page_group', 'telephone');
        register_setting('pied_de_page_group', 'mail');
        register_setting('pied_de_page_group', 'adresse');
        register_setting('pied_de_page_group', 'linkedin');
 
        // Ajout d'une section
        add_settings_section('pied_de_page_section_infos', 'Informations du pied de page', [$this, 'render_section_infos'], 'pied_de_page_page');
 
        // Ajout des champs
        add_settings_field('pied_de_page_field_telephone', 'Téléphone', [$this, 'render_field_telephone'], 'pied_de_page_page', 'pied_de_page_section_infos');
        add_settings_field('pied_de_page_field_mail', 'Mail', [$this, 'render_field_mail'], 'pied_de_page_page', 'pied_de_page_section_infos');
        add_settings_field('pied_de_page_field_adresse', 'Adresse', [$this, 'render_field_adresse'], 'pied_de_page_page', 'pied_de_page_section_infos');
        add_settings_field('pied_de_page_field_Linkedin', 'Linkedin', [$this, 'render_field_linkedin'], 'pied_de_page_page', 'pied_de_page_section_infos');
    }

        public function add_menu()
    {
      add_options_page(
        'Gestion du pied de page', // Titre de la page
        'Pied de page', // Nom de la page dans le menu
        'manage_options', // Capacité requise pour accéder à la page
        'pied-de-page-slug', // Slug de la page
        [$this, 'render'] // Fonction qui affiche le contenu de la page
      );
    }

    public function render()
    {
        ?>
        <div class="wrap">
            <h1>Gestion du pied de page</h1>
            <form action="options.php" method="post">
                <?php 
                settings_fields('pied_de_page_group'); 
                
                do_settings_sections('pied_de_page_page'); 
                
                submit_button(); 
                ?>
            </form>
        </div>
        <?php
    }
 
    public function render_section_infos()
    {
        echo '<p>Informations de contact qui s\'afficheront dans le pied de page</p>';
    }
 
    public function render_field_telephone()
    {
        echo '<input type="tel" name="telephone" value="' . esc_attr(get_option('telephone')) . '" placeholder="Pour avoir de super appels">';
    }
 
    public function render_field_mail()
    {
        echo '<input type="text" name="mail" value="' . esc_attr(get_option('mail')) . '" placeholder="Pense à regarder tes spams après">';
    }

    public function render_field_linkedin()
    {
        echo '<input type="text" name="linkedin" value="' . esc_attr(get_option('linkedin')) . '" placeholder="Faut bien le mettre">';
    }
 
    public function render_field_adresse()
    {
        echo '<input type="text" name="adresse" value="' . esc_attr(get_option('adresse')) . '" placeholder="On reste vague">';
    }
}