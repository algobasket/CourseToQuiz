<?php
$sections = [
    'about' => [
        'title' => 'About CourseToQuiz',
        'lead'  => 'CourseToQuiz helps learners study structured courses, practice with quizzes, and work toward certification — built by Algobasket.',
        'body'  => [
            'Whether you are refreshing Linux skills or exploring a new topic, you can browse published courses, attempt practice and graded quizzes, and track progress from your dashboard.',
            'Instructors and administrators can manage categories, questions, and subscription plans from the admin area. Demo accounts are available on the login page for customers and admins.',
            'We are continually improving the platform on CodeIgniter 4 with a modern, mobile-friendly experience.',
        ],
    ],
    'contact' => [
        'title' => 'Contact us',
        'lead'  => 'Questions about courses, billing, or your account? Reach the Algobasket team using the details below.',
        'body'  => [
            'Reach your site administrator by email using the address configured for your deployment.',
            'For membership or certification questions, mention your account email so we can find your profile quickly.',
            'This form is informational only — CourseToQuiz does not send mail from this page yet. Please use your email client to contact us.',
        ],
    ],
    'faq' => [
        'title' => 'Frequently asked questions',
        'lead'  => 'Quick answers about browsing, quizzes, and membership.',
        'body'  => [
            '<strong>How do I start learning?</strong> Create an account or use the demo login, then open Browse courses and select a course.',
            '<strong>What is the difference between test and real quizzes?</strong> Test quizzes help you practice; real quizzes count toward scores and certification readiness.',
            '<strong>Do I need a membership?</strong> Many features are free to try. Paid plans on the Membership page unlock additional quiz attempts and materials listed in each plan.',
            '<strong>Can I use Google sign-in?</strong> When your administrator configures Google OAuth environment variables, you can sign in with Google from the login page.',
        ],
    ],
    'license' => [
        'title' => 'Content licence',
        'lead'  => 'How course materials and platform content may be used.',
        'body'  => [
            'Course text, quiz questions, and media in CourseToQuiz are provided for personal learning unless otherwise stated on a course page.',
            'Redistribution, scraping, or republishing of quiz content without permission is not allowed.',
            'Open-source components used by this application retain their original licences (see project repository notices).',
        ],
    ],
    'subscription' => [
        'title' => 'Subscription terms',
        'lead'  => 'Overview of membership billing and access.',
        'body'  => [
            'Paid plans are described on the Membership page, including price, currency, and included features.',
            'Access continues for the billing period shown at signup. Cancel or change plans according to your organisation’s billing policy when payment integration is enabled.',
            'Free trial or demo accounts may have limited quiz attempts. Check your dashboard for current entitlements.',
        ],
    ],
    'legal_notice' => [
        'title' => 'Legal notice',
        'lead'  => 'Publisher information for this learning platform.',
        'body'  => [
            'CourseToQuiz is operated by Algobasket Production as an educational technology demonstration and learning product.',
            'Information on this site is provided in good faith for training purposes and may be updated without notice.',
            'For formal legal requests, contact your site administrator using the address on the Contact page.',
        ],
    ],
    'privacy_policy' => [
        'title' => 'Privacy policy',
        'lead'  => 'How we handle account and learning activity data.',
        'body'  => [
            'We store account details you provide (such as name, email, and username) to authenticate you and personalise your dashboard.',
            'Quiz attempts and course progress are associated with your user record so you can resume learning and view history.',
            'If Google sign-in is enabled, we receive your verified email address from Google to create or match your account. OAuth secrets are kept in server environment variables, not in the repository.',
            'We do not sell personal data. Contact your administrator to request export or deletion where applicable.',
        ],
    ],
];

$data = $sections[$section] ?? null;
if ($data === null) {
    return;
}
?>
<main class="static-page">
  <div class="container py-4 py-md-5">
    <div class="static-page__hero text-center mx-auto col-lg-10">
      <h1 class="display-6 fw-bold mb-3"><?php echo esc($data['title']); ?></h1>
      <p class="lead text-muted"><?php echo esc($data['lead']); ?></p>
    </div>
    <div class="static-page__body mx-auto col-lg-9">
      <?php foreach ($data['body'] as $paragraph) : ?>
        <p class="mb-3"><?php echo $paragraph; ?></p>
      <?php endforeach; ?>
      <p class="mt-4 mb-0">
        <a class="btn btn-outline-primary" href="<?php echo base_url(); ?>browse-course">Browse courses</a>
        <a class="btn btn-link" href="<?php echo base_url(); ?>membership-plan">View membership</a>
      </p>
    </div>
  </div>
</main>