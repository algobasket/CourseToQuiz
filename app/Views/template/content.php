<?php if (in_array(session()->get('rolename'), ['admin'], true)) { ?>
<?= view('template/admin-header') ?>
<?php } else { ?>
<?= view('template/header') ?>
<?php } ?>

<?= view($page) ?>

<?php if (in_array(session()->get('rolename'), ['admin'], true)) { ?>
<?= view('template/admin-footer') ?>
<?php } else { ?>
<?= view('template/footer') ?>
<?php } ?>