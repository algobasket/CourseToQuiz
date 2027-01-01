<main class="admin-main" role="main">
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Configuration</p>
      <h1>Settings</h1>
      <p class="admin-page-lead">Update payment, site, quiz, and social configuration for CourseToQuiz.</p>
    </div>
  </div>

  <div class="admin-setting-grid">
    <section class="admin-setting-card">
      <h3>Payment API</h3>
      <p>Edit the site payment gateway settings.</p>
      <a href="<?php echo base_url(); ?>admin/setting/payment" class="btn btn-primary">Payment Config</a>
    </section>
    <section class="admin-setting-card">
      <h3>Site maintenance</h3>
      <p>Take the site offline for maintenance and set the public message.</p>
      <a href="<?php echo base_url(); ?>admin/setting/maintainance" class="btn btn-primary">Maintenance Config</a>
    </section>
    <section class="admin-setting-card">
      <h3>Frontend setting</h3>
      <p>Manage frontend titles, descriptions, and page settings.</p>
      <a href="<?php echo base_url(); ?>admin/setting/frontend" class="btn btn-primary">Site Config</a>
    </section>
    <section class="admin-setting-card">
      <h3>Quiz setting</h3>
      <p>Configure quiz timing and attempt options.</p>
      <a href="<?php echo base_url(); ?>admin/setting/quiz" class="btn btn-primary">Quiz Config</a>
    </section>
    <section class="admin-setting-card">
      <h3>Social API configuration</h3>
      <p>Manage social login API settings.</p>
      <a href="<?php echo base_url(); ?>admin/setting/social" class="btn btn-primary">Social Config</a>
    </section>
  </div>
</main>
