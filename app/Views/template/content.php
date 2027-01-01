<?php if (in_array(session()->get('rolename'), ['admin'], true)) { ?>
<?= view('template/admin-header') ?>
<?php } else { ?>
<?= view('template/header', ['load_landing_css' => $load_landing_css ?? false]) ?>
<?php } ?>

<div class="site-layout__main<?= (($page ?? '') === 'auth') ? ' site-layout__main--auth' : '' ?>" id="siteMain">
<?= view($page) ?>
</div>

<?php if (in_array(session()->get('rolename'), ['admin'], true)) { ?>
<?= view('template/admin-footer') ?>
<?php } else { ?>
<?= view('template/footer') ?>
<?php } ?>