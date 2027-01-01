<?php
$uri = service('uri');
$seg2 = $uri->getSegment(2) ?? '';
$seg3 = $uri->getSegment(3) ?? '';
$navActive = static function (bool $on): string {
    return $on ? ' is-active' : '';
};
$isDashboard = in_array($seg2, ['welcome', 'reports', ''], true);
$isPaid = $seg2 === 'subscription' && str_starts_with($seg3, 'paid_subscribers');
$isPlans = $seg2 === 'subscription' && ! $isPaid;
?>
<p class="admin-sidebar__label">Manage</p>
<nav class="admin-nav" aria-label="Admin">
  <a class="admin-nav__link<?php echo $navActive($isDashboard); ?>" href="<?php echo base_url(); ?>admin/welcome">
    <i class="fa fa-home" aria-hidden="true"></i>
    Dashboard
  </a>
  <a class="admin-nav__link<?php echo $navActive($seg2 === 'category'); ?>" href="<?php echo base_url(); ?>admin/category">
    <i class="fa fa-folder-open" aria-hidden="true"></i>
    Category
  </a>
  <a class="admin-nav__link<?php echo $navActive($seg2 === 'courses'); ?>" href="<?php echo base_url(); ?>admin/courses">
    <i class="fa fa-book" aria-hidden="true"></i>
    Courses
  </a>
  <a class="admin-nav__link<?php echo $navActive($seg2 === 'quiz'); ?>" href="<?php echo base_url(); ?>admin/quiz">
    <i class="fa fa-question-circle" aria-hidden="true"></i>
    Quiz
  </a>
  <a class="admin-nav__link<?php echo $navActive($seg2 === 'quiz' && $seg3 === 'results'); ?>" href="<?php echo base_url(); ?>admin/quiz">
    <i class="fa fa-bar-chart" aria-hidden="true"></i>
    Quiz Results
  </a>
  <a class="admin-nav__link<?php echo $navActive($seg2 === 'answer'); ?>" href="<?php echo base_url(); ?>admin/answer">
    <i class="fa fa-th-large" aria-hidden="true"></i>
    Options
  </a>
  <a class="admin-nav__link<?php echo $navActive($seg2 === 'question'); ?>" href="<?php echo base_url(); ?>admin/question">
    <i class="fa fa-clipboard" aria-hidden="true"></i>
    Question Bank
  </a>
  <a class="admin-nav__link<?php echo $navActive($seg2 === 'user'); ?>" href="<?php echo base_url(); ?>admin/user">
    <i class="fa fa-user" aria-hidden="true"></i>
    Users
  </a>
  <a class="admin-nav__link<?php echo $navActive($isPaid); ?>" href="<?php echo base_url(); ?>admin/subscription/paid_subscribers">
    <i class="fa fa-id-card" aria-hidden="true"></i>
    Paid Subscribers
  </a>
  <a class="admin-nav__link<?php echo $navActive($isPlans); ?>" href="<?php echo base_url(); ?>admin/subscription/plans">
    <i class="fa fa-tags" aria-hidden="true"></i>
    Subscription Plan
  </a>
  <a class="admin-nav__link<?php echo $navActive($seg2 === 'payment'); ?>" href="<?php echo base_url(); ?>admin/payment">
    <i class="fa fa-credit-card" aria-hidden="true"></i>
    Payment
  </a>
  <a class="admin-nav__link<?php echo $navActive($seg2 === 'setting'); ?>" href="<?php echo base_url(); ?>admin/setting">
    <i class="fa fa-cog" aria-hidden="true"></i>
    Setting
  </a>
</nav>
