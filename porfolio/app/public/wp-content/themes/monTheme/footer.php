<footer>
    <p>&copy; <?= date('Y'); ?> Mathilde Marco - Portfolio</p>
<?php 
//* Mise à dispo de plusieurs champs de pieds de page modifiables dans Réglages -> pied de page. Mai je ne vais ne pas me servir de tous
        $tel = get_option('telephone');
        $mail = get_option('mail');
        $linkedin = get_option('linkedin');
        $adresse = get_option('adresse');
        ?>

        <?php if ($tel || $adresse || $mail || $linkedin) : ?>
            <div class="footer-contact">
                <?php if ($tel) : ?>
                    <span><?= esc_html($tel); ?></span>
                <?php endif; ?>

                <?php if ($tel && $mail) echo ' | '; ?>

                <?php if ($mail) : ?>
                    <span><?= esc_html($mail); ?></span>
                <?php endif; ?>

                <?php if ($mail && $linkedin) echo ' | '; ?>

                <?php if ($linkedin) : ?>
                    <a href="<?= esc_url($linkedin); ?>" class="btn-linkedin" target="_blank">LinkedIn</a>
                <?php endif; ?>
            </div>
        <?php endif; ?>

    </div>
</footer>

<?php wp_footer(); ?>
</body>
 
</html>