<?php
$isAdminArea = (service('uri')->getSegment(1) ?? '') === 'admin';
?>
<?php if ($isAdminArea) { ?>
<?= view('template/admin-header') ?>
<?= view($page) ?>
<?= view('template/admin-footer') ?>
<?php } else { ?>
<?= view('template/header', ['load_landing_css' => $load_landing_css ?? false]) ?>
<div class="site-layout__main<?= in_array(($page ?? ''), ['auth', 'forgot'], true) ? ' site-layout__main--auth' : '' ?>" id="siteMain">
<?= view($page) ?>
</div>
<?= view('template/footer') ?>
<?php } ?>
