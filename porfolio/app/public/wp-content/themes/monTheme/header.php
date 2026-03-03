<!DOCTYPE html>
<html lang="fr">
 
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <?php wp_head(); ?>
</head>
 
<body <?php body_class(); ?>>
    <div class="overlay-menu-mobile"></div>
    <header>
        <nav class="bandeau">

            <div class="close">
                    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="size-6">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M6 18 18 6M6 6l12 12" />
                    </svg>
                </div>

            <h1>Bienvenue !</h1>
            <ul>
                <li><a href="<?= home_url(); ?>">Accueil</a></li>
                <li><a href="<?= get_post_type_archive_link('projets'); ?>">Projets</a></li>
                <li><a href="<?= home_url('/contact/'); ?>">Contact</a></li>
            </ul>
        </nav>

        <div class="burger">
                <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="size-6">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M3.75 6.75h16.5M3.75 12h16.5m-16.5 5.25h16.5" />
                </svg>
            </div>

    </header>
    <svg class="svg-defs none">
    <defs>
        <clipPath id="clip-path">
        <circle id="mask-circle" cx="50%" cy="50%" r="150" fill="red"/>
        </clipPath>
    </defs>
    </svg>
    <!-- Je déclare au navigateur qu'il doit utiliser la grammaire officielle du SVG (xmlns) pour comprendre les formes à l'intérieur -->
    <svg class="svg-background-layer" xmlns="http://www.w3.org/2000/svg"> 
        <circle id="spotlight-circle" cx="50%" cy="50%" r="150" fill="rgba(187, 67, 67, 0.695)" />
    </svg>