<?php
$logoUrl = base_url('assets/img/coursetoquiz-logo.png');
$schoolUrl = base_url('assets/img/school.png');
$loggedIn = (bool) session()->get('userId') || (bool) session()->get('adminId');
?>
<main class="about-page">
  <section class="about-hero" style="--about-hero-image: url('<?php echo esc($schoolUrl, 'attr'); ?>');">
    <div class="about-hero__overlay" aria-hidden="true"></div>
    <div class="container about-hero__inner">
      <img class="about-hero__logo" src="<?php echo esc($logoUrl); ?>" width="260" height="88" alt="CourseToQuiz">
      <p class="about-hero__eyebrow">An Algobasket learning platform</p>
      <h1 class="about-hero__title">About CourseToQuiz</h1>
      <p class="about-hero__lead">A focused place to study courses, practice with quizzes, and move toward certification.</p>
      <div class="about-hero__actions">
        <a class="btn btn-primary btn-lg" href="<?php echo base_url(); ?>browse-course">Browse courses</a>
        <a class="btn btn-success btn-lg" href="<?php echo base_url(); ?>browse-quiz">Browse quizzes</a>
        <a class="btn btn-outline-light btn-lg" href="<?php echo base_url(); ?>membership-plan">View membership</a>
      </div>
    </div>
  </section>

  <section class="about-section">
    <div class="container">
      <div class="row g-4 g-lg-5 align-items-center">
        <div class="col-lg-7">
          <h2 class="about-section__title">Courses and quizzes in one place</h2>
          <p>CourseToQuiz brings structured learning paths together with interactive quizzes so you can learn by doing. Browse categories, open a course, and challenge yourself with practice or graded quizzes when you are ready.</p>
          <p>Learners can track progress after creating an account. Membership plans unlock additional quiz attempts and certification-oriented features described on the Membership page.</p>
          <p class="mb-0">CourseToQuiz is developed by Algobasket as a learning platform for students, professionals, and teams who want clear paths from study to assessment.</p>
        </div>
        <div class="col-lg-5">
          <figure class="about-figure mb-0">
            <img src="<?php echo esc($schoolUrl); ?>" alt="School illustration used across CourseToQuiz" width="640" height="360">
          </figure>
        </div>
      </div>
    </div>
  </section>

  <section class="about-section about-section--muted">
    <div class="container">
      <h2 class="about-section__title text-center">What you can do here</h2>
      <p class="about-section__subtitle text-center">Study a course, check what you remember, and keep a record of your work.</p>
      <div class="row g-4">
        <div class="col-md-6 col-xl-3">
          <article class="about-card h-100">
            <span class="about-card__icon" aria-hidden="true"><i class="fa fa-graduation-cap"></i></span>
            <h3 class="h5">Browse courses</h3>
            <p>Explore categories, open a published course, and follow the material at your own pace.</p>
            <a href="<?php echo base_url(); ?>browse-course">Browse courses</a>
          </article>
        </div>
        <div class="col-md-6 col-xl-3">
          <article class="about-card h-100">
            <span class="about-card__icon about-card__icon--green" aria-hidden="true"><i class="fa fa-gamepad"></i></span>
            <h3 class="h5">Practice quizzes</h3>
            <p>Practice quizzes let you try questions without affecting certification scores. Free fun quizzes are available to try.</p>
            <a href="<?php echo base_url(); ?>browse-quiz">Browse quizzes</a>
          </article>
        </div>
        <div class="col-md-6 col-xl-3">
          <article class="about-card h-100">
            <span class="about-card__icon about-card__icon--amber" aria-hidden="true"><i class="fa fa-check-square-o"></i></span>
            <h3 class="h5">Graded quizzes</h3>
            <p>Graded quizzes record your score. Some graded features may require an active membership.</p>
            <a href="<?php echo base_url(); ?>membership-plan">View membership</a>
          </article>
        </div>
        <div class="col-md-6 col-xl-3">
          <article class="about-card h-100">
            <span class="about-card__icon about-card__icon--slate" aria-hidden="true"><i class="fa fa-line-chart"></i></span>
            <h3 class="h5">Track progress</h3>
            <p>Create an account to keep quiz history and course activity on your dashboard.</p>
            <?php if ($loggedIn) : ?>
              <a href="<?php echo base_url(); ?>welcome">Open dashboard</a>
            <?php else : ?>
              <a href="<?php echo base_url(); ?>auth/register">Create an account</a>
            <?php endif; ?>
          </article>
        </div>
      </div>
    </div>
  </section>

  <section class="about-section">
    <div class="container">
      <h2 class="about-section__title text-center">How learning works</h2>
      <p class="about-section__subtitle text-center">Three simple steps to start learning on CourseToQuiz.</p>
      <div class="row g-4">
        <div class="col-md-4">
          <a href="<?php echo base_url(); ?>browse-course" class="about-step">
            <span class="about-step__num">1</span>
            <h3 class="h5">Browse a course</h3>
            <p>Explore topics, open a course page, and follow the material at your pace.</p>
          </a>
        </div>
        <div class="col-md-4">
          <a href="<?php echo base_url(); ?>browse-quiz" class="about-step">
            <span class="about-step__num">2</span>
            <h3 class="h5">Take the quiz</h3>
            <p>Practice with quizzes tied to courses, then try a graded attempt when you are ready.</p>
          </a>
        </div>
        <div class="col-md-4">
          <a href="<?php echo base_url(); ?>membership-plan" class="about-step">
            <span class="about-step__num">3</span>
            <h3 class="h5">Get certified</h3>
            <p>Choose a membership plan when you want certification-oriented features and graded quiz access.</p>
          </a>
        </div>
      </div>
    </div>
  </section>

  <section class="about-section about-section--muted">
    <div class="container">
      <h2 class="about-section__title text-center">Who it is for</h2>
      <p class="about-section__subtitle text-center">Built for people who want a clear path from study to assessment.</p>
      <div class="row g-4">
        <div class="col-md-4">
          <article class="about-audience h-100">
            <h3 class="h5">Students</h3>
            <p class="mb-0">Follow a published course, then use practice quizzes to review before a graded attempt.</p>
          </article>
        </div>
        <div class="col-md-4">
          <article class="about-audience h-100">
            <h3 class="h5">Professionals</h3>
            <p class="mb-0">Return to course material, check understanding with quizzes, and compare membership options when you need more attempts.</p>
          </article>
        </div>
        <div class="col-md-4">
          <article class="about-audience h-100">
            <h3 class="h5">Teams</h3>
            <p class="mb-0">Use the same course and quiz path so people can study, practice, and move toward certification together.</p>
          </article>
        </div>
      </div>
    </div>
  </section>

  <section class="about-section">
    <div class="container">
      <div class="row g-4 align-items-stretch">
        <div class="col-lg-6">
          <div class="about-panel h-100">
            <p class="about-panel__kicker">Membership</p>
            <h2 class="h4">Plans for practice and certification</h2>
            <p>Plan names, prices, and included features are listed on the Membership page. The current Basic Plan includes:</p>
            <ul class="about-feature-list">
              <li>10 Real Quiz</li>
              <li>Unlimited Test Quiz</li>
              <li>Preparation Notes</li>
              <li>Video Notes</li>
            </ul>
            <p class="mb-3">Until online billing is enabled, you can still browse courses and use practice quizzes according to each plan’s description.</p>
            <a class="btn btn-primary" href="<?php echo base_url(); ?>membership-plan">View membership</a>
          </div>
        </div>
        <div class="col-lg-6">
          <div class="about-panel about-panel--dark h-100">
            <p class="about-panel__kicker">Algobasket</p>
            <h2 class="h4">Published by Algobasket Production</h2>
            <p>CourseToQuiz is developed by Algobasket. Content is provided for training and may be updated. Course and quiz materials are for personal learning unless a course page states otherwise.</p>
            <p class="mb-3">Questions about courses, quizzes, accounts, or membership can go to the contact page. Include your account email when asking about billing or quiz history.</p>
            <div class="d-flex flex-wrap gap-2">
              <a class="btn btn-light" href="<?php echo base_url(); ?>contact">Contact us</a>
              <a class="btn btn-outline-light" href="<?php echo base_url(); ?>faq">Read the FAQ</a>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <section class="about-cta">
    <div class="container">
      <div class="about-cta__band">
        <h2 class="h3 mb-2">Ready to start learning?</h2>
        <p class="mb-4">Browse a course, try a quiz, or create an account to track progress.</p>
        <div class="about-cta__actions">
          <a class="btn btn-light btn-lg" href="<?php echo base_url(); ?>browse-course">Browse courses</a>
          <a class="btn btn-outline-light btn-lg" href="<?php echo base_url(); ?>browse-quiz">Browse quizzes</a>
          <?php if (! $loggedIn) : ?>
            <a class="btn btn-warning btn-lg" href="<?php echo base_url(); ?>auth/register">Sign up</a>
          <?php else : ?>
            <a class="btn btn-warning btn-lg" href="<?php echo base_url(); ?>welcome">Open dashboard</a>
          <?php endif; ?>
        </div>
      </div>
    </div>
  </section>
</main>
