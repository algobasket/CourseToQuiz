<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="CourseToQuiz — courses, quizzes, and certification">
    <link rel="icon" href="../../../../favicon.ico">
    <title>CourseToQuiz</title>
    <link href="<?php echo base_url(); ?>assets/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link href="<?php echo base_url(); ?>assets/css/album.css" rel="stylesheet">
    <link href="<?php echo base_url(); ?>assets/css/style.css" rel="stylesheet">
    <link href="<?php echo base_url(); ?>assets/css/site-chrome.css" rel="stylesheet">
    <?php if (! empty($load_landing_css)) : ?>
    <link href="<?php echo base_url(); ?>assets/css/landing-home.css" rel="stylesheet">
    <?php endif; ?>
    <?php if ((service('uri')->getSegment(1) ?? '') === 'membership-plan') : ?>
    <link href="<?php echo base_url(); ?>assets/css/membership.css" rel="stylesheet">
    <?php endif; ?>
    <link rel="stylesheet" href="<?php echo base_url(); ?>assets/vegas/vegas.min.css">
  </head>
  <body class="site-layout">
    <?php
    $uri = service('uri');
    $seg1 = $uri->getSegment(1) ?? '';
    $isAdmin = (bool) session()->get('adminId');
    $isCustomer = (bool) session()->get('userId');
    $loggedIn = $isAdmin || $isCustomer;
    $navActive = static function (array $segments) use ($seg1): string {
        return in_array($seg1, $segments, true) ? ' active' : '';
    };
    ?>
    <header>
      <nav class="navbar navbar-expand-lg navbar-dark bg-dark site-navbar">
        <div class="container">
          <a class="navbar-brand site-brand" href="<?php echo base_url(); ?>">
            <img class="site-brand__logo" src="<?php echo base_url('assets/img/coursetoquiz-logo.png'); ?>" width="200" height="68" alt="CourseToQuiz">
          </a>
          <button class="navbar-toggler" type="button" data-bs-toggle="offcanvas" data-bs-target="#mainSiteNav"
            aria-controls="mainSiteNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
          </button>
          <div class="offcanvas offcanvas-start site-nav-offcanvas" tabindex="-1" id="mainSiteNav"
            aria-labelledby="mainSiteNavLabel">
            <div class="offcanvas-header">
              <a class="site-brand site-nav-offcanvas__brand" id="mainSiteNavLabel" href="<?php echo base_url(); ?>">
                <img class="site-brand__logo" src="<?php echo base_url('assets/img/coursetoquiz-logo.png'); ?>" width="200" height="68" alt="CourseToQuiz">
              </a>
              <button type="button" class="btn-close btn-close-white" data-bs-dismiss="offcanvas" aria-label="Close"></button>
            </div>
            <div class="offcanvas-body">
              <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                  <a class="nav-link<?php echo $seg1 === '' ? ' active' : ''; ?>" href="<?php echo base_url(); ?>">Home</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link<?php echo $navActive(['browse-course', 'show-course', 'courses']); ?>" href="<?php echo base_url(); ?>browse-course">Courses</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link<?php echo $navActive(['browse-quiz', 'show-quiz', 'quiz']); ?>" href="<?php echo base_url(); ?>browse-quiz">Quizzes</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link<?php echo $navActive(['membership-plan']); ?>" href="<?php echo base_url(); ?>membership-plan">Membership</a>
                </li>
                <li class="nav-item">
                  <a class="nav-link<?php echo $navActive(['about']); ?>" href="<?php echo base_url(); ?>about">About</a>
                </li>
              </ul>
              <ul class="navbar-nav mb-2 mb-lg-0 align-items-lg-center">
                <?php if ($loggedIn) : ?>
                  <li class="nav-item dropdown d-none d-lg-block">
                    <a class="nav-link dropdown-toggle btn btn-primary btn-sm text-white px-3" href="#" role="button"
                      data-bs-toggle="dropdown" aria-expanded="false">
                      <?php echo esc(session()->get('displayname') ?: 'Account'); ?>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                      <?php if ($isAdmin) : ?>
                        <li><a class="dropdown-item" href="<?php echo base_url(); ?>admin/welcome">Admin dashboard</a></li>
                        <li><hr class="dropdown-divider"></li>
                      <?php else : ?>
                        <li><a class="dropdown-item" href="<?php echo base_url(); ?>welcome">Dashboard</a></li>
                      <?php endif; ?>
                      <li><a class="dropdown-item" href="<?php echo base_url(); ?>welcome/myAccount">My Account</a></li>
                      <li><a class="dropdown-item" href="<?php echo base_url(); ?>welcome/myProfile">My Profile</a></li>
                      <li><a class="dropdown-item" href="<?php echo base_url(); ?>welcome/setting">Setting</a></li>
                      <li><hr class="dropdown-divider"></li>
                      <li><a class="dropdown-item" href="<?php echo base_url(); ?>logout">Sign out</a></li>
                    </ul>
                  </li>
                <?php else : ?>
                  <li class="nav-item">
                    <a class="nav-link<?php echo $navActive(['auth']); ?>" href="<?php echo base_url(); ?>auth/login">Login</a>
                  </li>
                  <li class="nav-item">
                    <a class="btn btn-outline-light btn-sm ms-lg-2 site-nav-signup" href="<?php echo base_url(); ?>auth/register">Sign up</a>
                  </li>
                <?php endif; ?>
              </ul>
              <?php if ($loggedIn) : ?>
                <ul class="navbar-nav site-nav-account d-lg-none">
                  <li class="nav-item site-nav-account__name">
                    <?php echo esc(session()->get('displayname') ?: 'Account'); ?>
                  </li>
                  <?php if ($isAdmin) : ?>
                    <li class="nav-item">
                      <a class="nav-link" href="<?php echo base_url(); ?>admin/welcome">Admin dashboard</a>
                    </li>
                  <?php else : ?>
                    <li class="nav-item">
                      <a class="nav-link" href="<?php echo base_url(); ?>welcome">Dashboard</a>
                    </li>
                  <?php endif; ?>
                  <li class="nav-item">
                    <a class="nav-link" href="<?php echo base_url(); ?>welcome/myAccount">My Account</a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link" href="<?php echo base_url(); ?>welcome/myProfile">My Profile</a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link" href="<?php echo base_url(); ?>welcome/setting">Setting</a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link" href="<?php echo base_url(); ?>logout">Sign out</a>
                  </li>
                </ul>
              <?php endif; ?>
            </div>
          </div>
        </div>
      </nav>
    </header>

    <?php if (session()->get('rolename')) {
        echo view('template/sidebar');
    } ?>