<?php
$sections = [
    'about' => [
        'title' => 'About CourseToQuiz',
        'lead'  => 'A focused place to study courses, practice with quizzes, and move toward certification.',
        'body'  => [
            'CourseToQuiz brings structured learning paths together with interactive quizzes so you can learn by doing. Browse categories, open a course, and challenge yourself with practice or graded quizzes when you are ready.',
            'Learners can track progress after creating an account. Membership plans unlock additional quiz attempts and certification-oriented features described on the Membership page.',
            'CourseToQuiz is developed by Algobasket as a learning platform for students, professionals, and teams who want clear paths from study to assessment.',
        ],
        'contact_card' => false,
    ],
    'contact' => [
        'title' => 'Contact us',
        'lead'  => 'We are happy to help with courses, quizzes, accounts, and membership questions.',
        'body'  => [
            'Use the contact details in the panel on this page. Include your account email when asking about billing or quiz history so we can help faster.',
            'We typically respond on business days. For urgent access issues, mention the course or quiz name you were using.',
        ],
        'contact_card' => true,
    ],
    'faq' => [
        'title' => 'Frequently asked questions',
        'lead'  => 'Quick answers about getting started on CourseToQuiz.',
        'body'  => [
            '<strong>How do I start?</strong> Create a free account from the login page, then browse courses and open any published course.',
            '<strong>What is a practice quiz?</strong> Practice quizzes let you try questions without affecting certification scores.',
            '<strong>What is a graded quiz?</strong> Graded quizzes record your score. Some graded features may require an active membership.',
            '<strong>Where do I see membership options?</strong> Open the Membership page from the main menu to compare plans and features.',
        ],
        'contact_card' => false,
    ],
    'license' => [
        'title' => 'Content licence',
        'lead'  => 'How course and quiz materials may be used.',
        'body'  => [
            'Course and quiz content on CourseToQuiz is for personal learning unless a course page states otherwise.',
            'You may not scrape, bulk download, or republish questions or media without written permission.',
            'Third-party open-source software included with the platform remains under its original licences.',
        ],
        'contact_card' => false,
    ],
    'subscription' => [
        'title' => 'Subscription terms',
        'lead'  => 'How membership plans work on CourseToQuiz.',
        'body'  => [
            'Plan names, prices, and included features are shown on the Membership page.',
            'When online billing is enabled for your organisation, renewals and cancellations follow the policy displayed at checkout.',
            'Until payment is enabled, you can still browse courses and use practice quizzes according to each plan’s description.',
        ],
        'contact_card' => false,
    ],
    'legal_notice' => [
        'title' => 'Legal notice',
        'lead'  => 'Publisher information.',
        'body'  => [
            'CourseToQuiz is published by Algobasket Production.',
            'Content is provided for training purposes and may be updated without notice.',
            'Formal legal notices may be sent using the contact details on the Contact page.',
        ],
        'contact_card' => false,
    ],
    'privacy_policy' => [
        'title' => 'Privacy policy',
        'lead'  => 'How we handle information related to your learning account.',
        'body'  => [
            'We store the account details you provide (such as name, email, and username) to sign you in and personalise your dashboard.',
            'Quiz attempts and course activity are linked to your account so you can review history and progress.',
            'If you choose social sign-in, we receive your verified email from that provider to create or match your account.',
            'We do not sell personal information. Contact us to request access or deletion where applicable law allows.',
        ],
        'contact_card' => false,
    ],
];

$data = $sections[$section] ?? null;
if ($data === null) {
    ?>
    <main class="static-page">
      <div class="container py-5 text-center">
        <h1 class="h3">Page not found</h1>
        <p class="text-muted">That page is not available. Return to the <a href="<?php echo base_url(); ?>">homepage</a>.</p>
      </div>
    </main>
    <?php
    return;
}
?>
<main class="static-page">
  <div class="container py-4 py-md-5">
    <div class="static-page__hero text-center mx-auto col-lg-10">
      <h1 class="display-6 fw-bold mb-3"><?php echo esc($data['title']); ?></h1>
      <p class="lead text-muted"><?php echo esc($data['lead']); ?></p>
    </div>
    <div class="row justify-content-center g-4">
      <div class="<?php echo ! empty($data['contact_card']) ? 'col-lg-7' : 'col-lg-9'; ?>">
        <div class="static-page__body">
          <?php foreach ($data['body'] as $paragraph) : ?>
            <p class="mb-3"><?php echo $paragraph; ?></p>
          <?php endforeach; ?>
          <div class="static-page__actions d-flex flex-wrap gap-2 justify-content-center justify-content-lg-start mt-4">
            <a class="btn btn-primary" href="<?php echo base_url(); ?>browse-course">Browse courses</a>
            <a class="btn btn-outline-primary" href="<?php echo base_url(); ?>membership-plan">View membership</a>
          </div>
        </div>
      </div>
      <?php if (! empty($data['contact_card'])) : ?>
      <div class="col-lg-4">
        <aside class="static-page__contact-card card shadow-sm border-0">
          <div class="card-body">
            <h2 class="h5 fw-semibold mb-3">Get in touch</h2>
            <p class="mb-2"><i class="fa fa-envelope text-primary" aria-hidden="true"></i>
              <a href="mailto:support@algobasket.com">support@algobasket.com</a></p>
            <p class="mb-2 text-muted small">Algobasket Production<br>Learning &amp; assessment support</p>
            <p class="mb-0 text-muted small">Replies on business days. This site does not send email from a form on this page — use your mail app to write us.</p>
          </div>
        </aside>
      </div>
      <?php endif; ?>
    </div>
  </div>
</main>