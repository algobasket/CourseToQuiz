<main class="admin-main" role="main">
  <div class="admin-page-header">
    <div>
      <p class="admin-page-kicker">Overview</p>
      <h1>Dashboard</h1>
      <p class="admin-page-lead">Live totals from the CourseToQuiz catalog, learners, quizzes, and payments.</p>
    </div>
  </div>

  <div class="admin-stat-grid">
    <article class="admin-stat-card">
      <p class="admin-stat-card__label">Users</p>
      <p class="admin-stat-card__value"><?php echo (int) $userReports['total_user']; ?></p>
      <p class="admin-stat-card__hint"><?php echo (int) $userReports['blocked_user']; ?> blocked · <?php echo (int) $userReports['online_user']; ?> online</p>
    </article>
    <article class="admin-stat-card">
      <p class="admin-stat-card__label">Courses</p>
      <p class="admin-stat-card__value"><?php echo (int) $courseReports['total_course']; ?></p>
      <p class="admin-stat-card__hint"><?php echo (int) $courseReports['total_course_subscribed']; ?> subscribed</p>
    </article>
    <article class="admin-stat-card">
      <p class="admin-stat-card__label">Questions</p>
      <p class="admin-stat-card__value"><?php echo (int) $quizReports['total_questions']; ?></p>
      <p class="admin-stat-card__hint"><?php echo (int) $quizReports['total_quiz']; ?> quizzes</p>
    </article>
    <article class="admin-stat-card">
      <p class="admin-stat-card__label">Payments</p>
      <p class="admin-stat-card__value"><?php echo (int) $paymentReports['total_payment']; ?></p>
      <p class="admin-stat-card__hint"><?php echo (int) $paymentReports['pending_payment']; ?> pending · <?php echo (int) $paymentReports['failed_payment']; ?> failed</p>
    </article>
  </div>

  <div class="admin-report-grid">
    <section class="admin-panel">
      <h2>User report</h2>
      <div class="admin-metric-row">
        <div class="admin-metric"><span>Total users</span><strong><?php echo (int) $userReports['total_user']; ?></strong></div>
        <div class="admin-metric"><span>Blocked users</span><strong><?php echo (int) $userReports['blocked_user']; ?></strong></div>
        <div class="admin-metric"><span>Online users</span><strong><?php echo (int) $userReports['online_user']; ?></strong></div>
      </div>
      <a href="<?php echo base_url(); ?>admin/user" class="btn btn-primary">User Report</a>
    </section>
    <section class="admin-panel">
      <h2>Quiz report</h2>
      <div class="admin-metric-row">
        <div class="admin-metric"><span>Total quizzes</span><strong><?php echo (int) $quizReports['total_quiz']; ?></strong></div>
        <div class="admin-metric"><span>Total questions</span><strong><?php echo (int) $quizReports['total_questions']; ?></strong></div>
        <div class="admin-metric"><span>Answers given</span><strong><?php echo (int) $quizReports['total_answers_given']; ?></strong></div>
      </div>
      <a href="<?php echo base_url(); ?>admin/quiz" class="btn btn-primary">Quiz Report</a>
    </section>
    <section class="admin-panel">
      <h2>Course report</h2>
      <div class="admin-metric-row admin-metric-row--two">
        <div class="admin-metric"><span>Total courses</span><strong><?php echo (int) $courseReports['total_course']; ?></strong></div>
        <div class="admin-metric"><span>Courses subscribed</span><strong><?php echo (int) $courseReports['total_course_subscribed']; ?></strong></div>
      </div>
      <a href="<?php echo base_url(); ?>admin/courses" class="btn btn-primary">Course Report</a>
    </section>
    <section class="admin-panel">
      <h2>Payments report</h2>
      <div class="admin-metric-row">
        <div class="admin-metric"><span>Total payments</span><strong><?php echo (int) $paymentReports['total_payment']; ?></strong></div>
        <div class="admin-metric"><span>Pending payments</span><strong><?php echo (int) $paymentReports['pending_payment']; ?></strong></div>
        <div class="admin-metric"><span>Failed payments</span><strong><?php echo (int) $paymentReports['failed_payment']; ?></strong></div>
      </div>
      <a href="<?php echo base_url(); ?>admin/payment" class="btn btn-primary">Payments Report</a>
    </section>
  </div>
</main>
