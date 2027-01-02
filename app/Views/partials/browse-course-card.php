<?php
$courseHref = $courseHref ?? base_url('show-course/' . $course['course_name']);
$quizHref = base_url('show-quiz/' . $course['course_name']);
$imgSrc = course_card_image_src($course);
$placeholder = course_card_image_placeholder($course['course_title'] ?? 'Course');
$showQuiz = $showQuiz ?? isCourseQuizAvailable($course['id']);
?>
<div class="col-12 col-sm-6 col-xl-4 browse-loadmore-item">
  <article class="card browse-card h-100 shadow-sm<?php echo is_trending($course) ? ' is-trending' : ''; ?>">
    <?php echo view('partials/trending-ribbon', ['item' => $course]); ?>
    <a href="<?php echo esc($courseHref); ?>" class="browse-card__media ratio ratio-16x9">
      <?php if ($imgSrc !== '') : ?>
      <img src="<?php echo esc($imgSrc); ?>" class="browse-card__img"
        alt="<?php echo esc($course['course_title']); ?>"
        onerror="this.onerror=null;this.src='<?php echo htmlspecialchars($placeholder, ENT_QUOTES, 'UTF-8'); ?>';">
      <?php else : ?>
      <img src="<?php echo esc($placeholder); ?>" class="browse-card__img"
        alt="<?php echo esc($course['course_title']); ?>">
      <?php endif; ?>
    </a>
    <div class="card-body d-flex flex-column position-relative">
      <h3 class="browse-card__title h6 mb-2">
        <a href="<?php echo esc($courseHref); ?>" class="text-decoration-none text-dark stretched-link">
          <?php echo esc($course['course_title']); ?>
        </a>
      </h3>
      <div class="mt-auto d-flex flex-wrap align-items-center justify-content-between gap-2 pt-2 browse-card__footer">
        <div class="d-flex flex-wrap gap-1">
          <span class="badge text-bg-dark"><?php echo (int) courseSubscribers($course['course_name']); ?> subscribers</span>
          <?php if ($showQuiz) : ?>
          <a href="<?php echo esc($quizHref); ?>" class="btn btn-sm btn-info position-relative" style="z-index: 2;"
            onclick="event.stopPropagation();">Take Quiz</a>
          <?php endif; ?>
        </div>
        <small class="text-muted"><?php echo_course_time_ago($course); ?></small>
      </div>
    </div>
  </article>
</div>