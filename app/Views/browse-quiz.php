<div class="browse-page">
<div class="container py-3 py-md-4">
<nav class="public-breadcrumb-nav" aria-label="breadcrumb">
<ol class="breadcrumb public-breadcrumb browse-breadcrumb">
  <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>">Home</a></li>
  <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>browse-quiz">Quizzes</a></li>
  <?php if (! empty($_GET['category'])) : ?>
    <li class="breadcrumb-item active" aria-current="page"><?php echo esc(ucfirst((string) $_GET['category'])); ?></li>
  <?php endif; ?>
</ol>
</nav>

<div class="row g-4 mt-1">
  <div class="col-lg-3 d-none d-lg-block">
    <?php echo view('partials/browse-sidebar', ['browseActive' => 'quiz', 'categories' => $categories]); ?>
  </div>
  <div class="col-lg-9">
    <?php echo view('partials/browse-sidebar-mobile', [
        'browseActive' => 'quiz',
        'categories' => $categories,
        'offcanvasId' => 'browseQuizFilters',
    ]); ?>
    <?php echo view('partials/browse-category-heading', [
        'categories' => $categories,
        'allLabel'   => 'All quizzes',
    ]); ?>
    <div class="browse-search mb-4">
      <div class="input-group input-group-lg">
        <span class="input-group-text"><i class="fa fa-search" aria-hidden="true"></i></span>
        <input type="search" placeholder="Search quizzes…" class="form-control searchCourse2"
          aria-label="Search quizzes" autocomplete="off">
      </div>
      <div class="list-group browse-search-results searchCourseDisplay"></div>
    </div>

    <div class="row g-4 browse-card-grid">
   <?php foreach ($courses as $course) : ?>
    <?php if (isCourseQuizAvailable($course['id'])) : ?>
    <?php echo view('partials/browse-course-card', [
        'course'      => $course,
        'courseHref'  => base_url('show-quiz/' . $course['course_name']),
        'showQuiz'    => true,
    ]); ?>
  <?php endif; ?>
  <?php endforeach ?>
    </div>
    <?php
    $quizCardCount = 0;
    foreach ($courses as $c) {
        if (isCourseQuizAvailable($c['id'])) {
            $quizCardCount++;
        }
    }
    if ($quizCardCount > 0) :
    ?>
      <?php echo view('partials/browse-load-more'); ?>
    <?php endif; ?>
    <?php if ($quizCardCount === 0) : ?>
      <p class="text-muted text-center py-5">No quizzes are available yet. Check back after more courses are published.</p>
    <?php endif; ?>
  </div>
</div>
</div>
</div>