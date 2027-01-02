<div class="browse-page">
<div class="container py-3 py-md-4">
<nav class="public-breadcrumb-nav" aria-label="breadcrumb">
<ol class="breadcrumb public-breadcrumb browse-breadcrumb">
  <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>">Home</a></li>
  <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>browse-course">Courses</a></li>
  <?php if (! empty($_GET['category'])) : ?>
    <li class="breadcrumb-item active" aria-current="page"><?php echo esc(ucfirst((string) $_GET['category'])); ?></li>
  <?php elseif (! empty($searchQuery)) : ?>
    <li class="breadcrumb-item active" aria-current="page">Search results</li>
  <?php endif; ?>
</ol>
</nav>

<div class="row g-4 mt-1">
  <div class="col-lg-3 d-none d-lg-block">
    <?php echo view('partials/browse-sidebar', ['browseActive' => 'course', 'categories' => $categories]); ?>
  </div>
  <div class="col-lg-9">
    <?php echo view('partials/browse-sidebar-mobile', [
        'browseActive' => 'course',
        'categories' => $categories,
        'offcanvasId' => 'browseCourseFilters',
    ]); ?>
    <?php echo view('partials/browse-category-heading', [
        'categories' => $categories,
        'allLabel'   => 'All courses',
    ]); ?>
    <?php if (! empty($searchQuery)) : ?>
      <p class="mb-3 text-muted">Showing results for <strong><?php echo esc($searchQuery); ?></strong></p>
    <?php endif; ?>
    <div class="browse-search mb-4">
      <div class="input-group input-group-lg">
        <span class="input-group-text"><i class="fa fa-search" aria-hidden="true"></i></span>
        <input type="search" placeholder="Search courses…" class="form-control searchCourse2"
          aria-label="Search courses" autocomplete="off">
      </div>
      <div class="list-group browse-search-results searchCourseDisplay"></div>
    </div>

    <div class="row g-4 browse-card-grid">
   <?php foreach ($courses as $course) : ?>
    <?php echo view('partials/browse-course-card', [
        'course'      => $course,
        'courseHref'  => base_url('show-course/' . $course['course_name']),
        'showQuiz'    => isCourseQuizAvailable($course['id']),
    ]); ?>
  <?php endforeach ?>
    </div>
    <?php if (! empty($courses)) : ?>
      <?php echo view('partials/browse-load-more'); ?>
    <?php endif; ?>
    <?php if (empty($courses)) : ?>
      <p class="text-muted text-center py-5">
        <?php if (! empty($searchQuery)) : ?>
          No courses match your search. Try another keyword or <a href="<?php echo base_url(); ?>browse-course">browse all courses</a>.
        <?php else : ?>
          No courses match this category yet. Try browsing all courses.
        <?php endif; ?>
      </p>
    <?php endif; ?>
  </div>
</div>
</div>
</div>