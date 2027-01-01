<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="CourseToQuiz admin">
    <link rel="icon" href="../../../../favicon.ico">
    <title>CourseToQuiz Admin</title>
    <link href="<?php echo base_url(); ?>assets/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="<?php echo base_url(); ?>assets/css/admin.css" rel="stylesheet">
  </head>
  <body class="admin-layout">
    <header class="admin-topbar">
      <?php if (in_array(session()->get('rolename'), ['admin'], true)) : ?>
      <button class="admin-menu-btn" type="button" data-bs-toggle="offcanvas" data-bs-target="#adminNavOffcanvas"
        aria-controls="adminNavOffcanvas" aria-label="Open admin menu">
        <i class="fa fa-bars" aria-hidden="true"></i>
      </button>
      <?php endif; ?>
      <a class="admin-brand" href="<?php echo base_url(); ?>admin/welcome">
        <img class="admin-brand__logo" src="<?php echo base_url('assets/img/coursetoquiz-logo.png'); ?>" width="200" height="68" alt="CourseToQuiz">
      </a>
      <div class="admin-topbar__spacer"></div>
      <span class="admin-topbar__user"><?php echo esc(session()->get('displayname') ?: 'Admin'); ?></span>
      <a class="admin-signout" href="<?php echo base_url(); ?>logout">Sign out</a>
    </header>

    <?php if (in_array(session()->get('rolename'), ['admin'], true)) : ?>
    <div class="offcanvas offcanvas-start admin-offcanvas" tabindex="-1" id="adminNavOffcanvas" aria-labelledby="adminNavOffcanvasLabel">
      <div class="offcanvas-header">
        <a class="admin-brand" id="adminNavOffcanvasLabel" href="<?php echo base_url(); ?>admin/welcome">
          <img class="admin-brand__logo" src="<?php echo base_url('assets/img/coursetoquiz-logo.png'); ?>" width="200" height="68" alt="CourseToQuiz">
        </a>
        <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
      </div>
      <div class="offcanvas-body">
        <?= view('template/admin-nav') ?>
      </div>
    </div>
    <?php endif; ?>

    <div class="admin-shell">
      <?= view('template/sidebar') ?>
