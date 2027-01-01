<?php
$r = $course[0] ?? null;
if ($r === null) : ?>
<div class="container py-5">
  <div class="alert alert-warning text-center">This course could not be found.</div>
  <p class="text-center"><a class="btn btn-primary" href="<?php echo base_url(); ?>browse-course">Back to courses</a></p>
</div>
<?php return; endif;

$loggedIn = (bool) session()->get('userId');
$imgSrc = course_card_image_src($r);
$placeholder = course_card_image_placeholder($r['course_title'] ?? 'Course');
$categoryTitle = $r['category_title'] ?? '';
?>
<div class="public-course-page">
<div class="container py-3 py-md-4">
  <nav aria-label="breadcrumb">
    <ol class="breadcrumb public-breadcrumb mb-3">
      <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>">Home</a></li>
      <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>browse-course">Courses</a></li>
      <li class="breadcrumb-item active" aria-current="page"><?php echo esc($r['course_title']); ?></li>
    </ol>
  </nav>

  <div class="row g-4 align-items-start">
    <div class="col-lg-5">
      <div class="ratio ratio-16x9 public-course-page__thumb rounded-3 overflow-hidden shadow-sm">
        <?php if ($imgSrc !== '') : ?>
        <img src="<?php echo esc($imgSrc); ?>" alt="<?php echo esc($r['course_title']); ?>"
          onerror="this.onerror=null;this.src='<?php echo htmlspecialchars($placeholder, ENT_QUOTES, 'UTF-8'); ?>';">
        <?php else : ?>
        <img src="<?php echo esc($placeholder); ?>" alt="<?php echo esc($r['course_title']); ?>">
        <?php endif; ?>
      </div>
    </div>
    <div class="col-lg-7">
      <?php if ($categoryTitle !== '') : ?>
        <span class="badge text-bg-secondary mb-2"><?php echo esc($categoryTitle); ?></span>
      <?php endif; ?>
      <h1 class="h2 fw-bold mb-3"><?php echo esc($r['course_title']); ?></h1>
      <p class="text-muted mb-3">
        <?php echo (int) $courseSubscribers; ?> learners subscribed
        &middot; Updated <?php echo_course_time_ago($r); ?>
      </p>
      <p class="lead"><?php echo esc($r['course_description'] ?? 'Explore lessons and quizzes for this course on CourseToQuiz.'); ?></p>
      <div class="d-flex flex-wrap gap-2 mt-4">
        <?php if (isCourseQuizAvailable($r['id'])) : ?>
        <a href="<?php echo base_url(); ?>show-quiz/<?php echo esc($r['course_name']); ?>" class="btn btn-info btn-lg">
          Take quiz
        </a>
        <?php endif; ?>
        <?php if ($loggedIn) : ?>
          <?php if ($isCourseForked) : ?>
          <span class="btn btn-outline-success btn-lg disabled">Saved to my courses</span>
          <?php else : ?>
          <a href="<?php echo base_url(); ?>show-course/<?php echo esc($r['course_name']); ?>/?action=fork" class="btn btn-outline-dark btn-lg">
            Save to my courses
          </a>
          <?php endif; ?>
        <?php else : ?>
        <a href="<?php echo base_url(); ?>auth/login" class="btn btn-outline-primary btn-lg">Sign in to track progress</a>
        <?php endif; ?>
        <a href="<?php echo base_url(); ?>browse-course" class="btn btn-link btn-lg">More courses</a>
      </div>
    </div>
  </div>

  <section class="mt-5">
    <h2 class="h4 fw-semibold mb-3">Course outline</h2>
    <?php if (is_array($courseChapters) && count($courseChapters) > 0) : ?>
    <div class="accordion public-course-page__accordion" id="courseChapters">
      <?php $i = 1; foreach ($courseChapters as $key => $chapter) : ?>
      <div class="accordion-item">
        <h3 class="accordion-header" id="ch-head-<?php echo (int) $key; ?>">
          <button class="accordion-button<?php echo $i > 1 ? ' collapsed' : ''; ?>" type="button"
            data-bs-toggle="collapse" data-bs-target="#ch-<?php echo (int) $key; ?>">
            Chapter <?php echo $i; ?> — <?php echo esc($chapter['chapter_title']); ?>
          </button>
        </h3>
        <div id="ch-<?php echo (int) $key; ?>" class="accordion-collapse collapse<?php echo $i === 1 ? ' show' : ''; ?>"
          data-bs-parent="#courseChapters">
          <div class="accordion-body"><?php echo $chapter['description'] ?? 'Content coming soon.'; ?></div>
        </div>
      </div>
      <?php $i++; endforeach; ?>
    </div>
    <?php else : ?>
    <div class="public-empty-state">Chapter summaries for this course will appear here as they are published.</div>
    <?php endif; ?>
  </section>

  <section class="mt-5">
    <h2 class="h4 fw-semibold mb-3">Videos</h2>
    <?php if (is_array($courseVideos) && count($courseVideos) > 0) : ?>
    <div class="row g-3">
      <?php foreach ($courseVideos as $video) : ?>
      <div class="col-md-6">
        <div class="card h-100 shadow-sm border-0">
          <div class="card-body">
            <h3 class="h6 card-title"><?php echo esc($video['video_title']); ?></h3>
            <p class="card-text text-muted small mb-0">Watch this lesson after signing in to your dashboard.</p>
          </div>
        </div>
      </div>
      <?php endforeach; ?>
    </div>
    <?php else : ?>
    <div class="public-empty-state">Video lessons will be listed here when they are added to this course.</div>
    <?php endif; ?>
  </section>
</div>
</div>