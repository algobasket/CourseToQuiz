<?php
$r = $course[0] ?? null;
if ($r === null) : ?>
<div class="public-course-page">
  <div class="container py-5">
    <div class="public-course-missing card border-0 shadow-sm">
      <div class="card-body text-center py-5 px-4">
        <div class="public-course-empty__icon mx-auto mb-3" aria-hidden="true">
          <i class="fa fa-search"></i>
        </div>
        <h1 class="h3 fw-bold mb-2">Course not found</h1>
        <p class="text-muted mb-4">This course is unavailable or the link is out of date. Browse the catalog to find another course.</p>
        <div class="d-flex flex-wrap justify-content-center gap-2">
          <a class="btn btn-primary" href="<?php echo base_url(); ?>browse-course">Browse courses</a>
          <a class="btn btn-outline-secondary" href="<?php echo base_url(); ?>browse-quiz">Browse quizzes</a>
        </div>
      </div>
    </div>
  </div>
</div>
<?php return; endif;

$loggedIn = (bool) session()->get('userId');
$imgSrc = course_detail_image_src($r);
$placeholder = course_card_image_placeholder($r['course_title'] ?? 'Course');
$categoryTitle = trim((string) ($r['category_title'] ?? ''));
$courseTitle = (string) ($r['course_title'] ?? 'Course');
$courseSlug = (string) ($r['course_name'] ?? '');
$quizAvailable = isCourseQuizAvailable($r['id']);
$questionCount = (int) ($courseQuestionCount ?? 0);
$questionPreview = is_array($courseQuestionPreview ?? null) ? $courseQuestionPreview : [];
$questionLevels = is_array($courseQuestionLevels ?? null) ? $courseQuestionLevels : [];
$chapters = is_array($courseChapters ?? null) ? $courseChapters : [];
$videos = is_array($courseVideos ?? null) ? $courseVideos : [];
$chapterCount = count($chapters);
$videoCount = count($videos);
$subscribers = (int) ($courseSubscribers ?? 0);
$ratingCount = (int) (($courseRating['count'] ?? 0));
$ratingValue = (float) (($courseRating['rating'] ?? 0));
$storedDescription = trim((string) ($r['course_description'] ?? ''));

if ($storedDescription !== '') {
    $aboutText = $storedDescription;
} else {
    $aboutParts = [$courseTitle . ' is available on CourseToQuiz'];
    if ($categoryTitle !== '') {
        $aboutParts[0] .= ' in ' . $categoryTitle;
    }
    $aboutParts[0] .= '.';
    if ($quizAvailable) {
        $aboutParts[] = 'Use the practice quiz to check what you know'
            . ($questionCount > 0 ? ' across ' . $questionCount . ' question' . ($questionCount === 1 ? '' : 's') : '')
            . ', then save the course to follow your progress.';
    } else {
        $aboutParts[] = 'Review the outline and video lessons here, or browse other courses while a quiz is being prepared.';
    }
    $aboutText = implode(' ', $aboutParts);
}

$learnerLabel = $subscribers === 1 ? '1 learner subscribed' : $subscribers . ' learners subscribed';
$heroLead = $categoryTitle !== ''
    ? 'Learn ' . $categoryTitle . ' with a practice quiz and saved progress.'
    : 'Practice with the course quiz and save your progress.';
if (! $quizAvailable) {
    $heroLead = $categoryTitle !== ''
        ? 'Explore this ' . $categoryTitle . ' course and browse related quizzes.'
        : 'Explore this course and browse related quizzes.';
}
?>
<div class="public-course-page">
  <section class="public-course-hero">
    <div class="container">
      <nav class="public-breadcrumb-nav" aria-label="breadcrumb">
        <ol class="breadcrumb public-breadcrumb public-course-hero__breadcrumb mb-0">
          <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>">Home</a></li>
          <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>browse-course">Courses</a></li>
          <li class="breadcrumb-item active" aria-current="page"><?php echo esc($courseTitle); ?></li>
        </ol>
      </nav>

      <div class="row g-4 g-lg-5 align-items-center">
        <div class="col-lg-5">
          <div class="public-course-page__thumb">
            <?php if ($imgSrc !== '') : ?>
            <img src="<?php echo esc($imgSrc); ?>" alt="<?php echo esc($courseTitle); ?>"
              onerror="this.onerror=null;this.src='<?php echo htmlspecialchars($placeholder, ENT_QUOTES, 'UTF-8'); ?>';">
            <?php else : ?>
            <img src="<?php echo esc($placeholder); ?>" alt="<?php echo esc($courseTitle); ?>">
            <?php endif; ?>
          </div>
        </div>
        <div class="col-lg-7">
          <?php if ($categoryTitle !== '') : ?>
            <span class="public-course-hero__category"><?php echo esc($categoryTitle); ?></span>
          <?php endif; ?>
          <h1 class="public-course-hero__title"><?php echo esc($courseTitle); ?></h1>
          <p class="public-course-hero__lead"><?php echo esc($heroLead); ?></p>
          <ul class="public-course-hero__meta">
            <li><i class="fa fa-users" aria-hidden="true"></i> <?php echo esc($learnerLabel); ?></li>
            <li><i class="fa fa-clock-o" aria-hidden="true"></i> Updated <?php echo_course_time_ago($r); ?></li>
            <?php if ($quizAvailable) : ?>
            <li><i class="fa fa-check-circle" aria-hidden="true"></i> <?php echo (int) $questionCount; ?> quiz question<?php echo $questionCount === 1 ? '' : 's'; ?></li>
            <?php endif; ?>
            <?php if ($ratingCount > 0) : ?>
            <li><i class="fa fa-star" aria-hidden="true"></i> <?php echo esc((string) $ratingValue); ?> (<?php echo (int) $ratingCount; ?> review<?php echo $ratingCount === 1 ? '' : 's'; ?>)</li>
            <?php else : ?>
            <li><i class="fa fa-star-o" aria-hidden="true"></i> No reviews yet</li>
            <?php endif; ?>
          </ul>
          <div class="public-course-actions">
            <?php if ($quizAvailable) : ?>
            <a href="<?php echo base_url(); ?>show-quiz/<?php echo esc($courseSlug); ?>" class="btn btn-primary btn-lg">
              Take quiz
            </a>
            <?php else : ?>
            <a href="<?php echo base_url(); ?>browse-quiz" class="btn btn-primary btn-lg">Browse quizzes</a>
            <?php endif; ?>
            <?php if ($loggedIn) : ?>
              <?php if ($isCourseForked) : ?>
              <span class="btn btn-success btn-lg disabled" aria-disabled="true">Saved to my courses</span>
              <?php else : ?>
              <a href="<?php echo base_url(); ?>show-course/<?php echo esc($courseSlug); ?>/?action=fork" class="btn btn-outline-light btn-lg">
                Save to my courses
              </a>
              <?php endif; ?>
            <?php else : ?>
            <a href="<?php echo base_url(); ?>auth/login" class="btn btn-outline-light btn-lg">Sign in to track progress</a>
            <?php endif; ?>
            <a href="<?php echo base_url(); ?>browse-course" class="btn btn-outline-light btn-lg">More courses</a>
          </div>
        </div>
      </div>
    </div>
  </section>

  <div class="container public-course-body">
    <div class="row g-3 public-course-stats">
      <div class="col-6 col-lg-3">
        <div class="public-course-stat">
          <span class="public-course-stat__value"><?php echo (int) $questionCount; ?></span>
          <span class="public-course-stat__label">Quiz questions</span>
        </div>
      </div>
      <div class="col-6 col-lg-3">
        <div class="public-course-stat">
          <span class="public-course-stat__value"><?php echo (int) $chapterCount; ?></span>
          <span class="public-course-stat__label">Chapters</span>
        </div>
      </div>
      <div class="col-6 col-lg-3">
        <div class="public-course-stat">
          <span class="public-course-stat__value"><?php echo (int) $videoCount; ?></span>
          <span class="public-course-stat__label">Video lessons</span>
        </div>
      </div>
      <div class="col-6 col-lg-3">
        <div class="public-course-stat">
          <span class="public-course-stat__value"><?php echo (int) $subscribers; ?></span>
          <span class="public-course-stat__label">Learners</span>
        </div>
      </div>
    </div>

    <div class="row g-4 align-items-start">
      <div class="col-lg-8">
        <section class="public-course-panel">
          <h2 class="public-course-panel__title">About this course</h2>
          <p class="public-course-panel__copy mb-0"><?php echo esc($aboutText); ?></p>
        </section>

        <section class="public-course-panel">
          <div class="public-course-panel__head">
            <h2 class="public-course-panel__title mb-0">Course outline</h2>
            <?php if ($chapterCount > 0) : ?>
            <span class="public-course-panel__count"><?php echo (int) $chapterCount; ?> chapter<?php echo $chapterCount === 1 ? '' : 's'; ?></span>
            <?php endif; ?>
          </div>
          <?php if ($chapterCount > 0) : ?>
          <div class="accordion public-course-page__accordion" id="courseChapters">
            <?php $i = 1; foreach ($chapters as $key => $chapter) :
                $chapterKey = (int) ($chapter['id'] ?? $key);
                $chapterBody = trim((string) ($chapter['description'] ?? ''));
            ?>
            <div class="accordion-item">
              <h3 class="accordion-header" id="ch-head-<?php echo $chapterKey; ?>">
                <button class="accordion-button<?php echo $i > 1 ? ' collapsed' : ''; ?>" type="button"
                  data-bs-toggle="collapse" data-bs-target="#ch-<?php echo $chapterKey; ?>"
                  aria-expanded="<?php echo $i === 1 ? 'true' : 'false'; ?>" aria-controls="ch-<?php echo $chapterKey; ?>">
                  Chapter <?php echo $i; ?> — <?php echo esc($chapter['chapter_title'] ?? 'Untitled chapter'); ?>
                </button>
              </h3>
              <div id="ch-<?php echo $chapterKey; ?>" class="accordion-collapse collapse<?php echo $i === 1 ? ' show' : ''; ?>"
                data-bs-parent="#courseChapters">
                <div class="accordion-body">
                  <?php echo $chapterBody !== '' ? esc($chapterBody) : 'This chapter is listed. A written summary will appear here when it is published.'; ?>
                </div>
              </div>
            </div>
            <?php $i++; endforeach; ?>
          </div>
          <?php else : ?>
          <div class="public-course-empty">
            <div class="public-course-empty__icon" aria-hidden="true"><i class="fa fa-list-alt"></i></div>
            <h3 class="public-course-empty__title">Outline coming soon</h3>
            <p class="public-course-empty__copy">Chapter summaries have not been published for this course yet. You can still take the quiz or browse other courses.</p>
            <div class="d-flex flex-wrap justify-content-center gap-2">
              <?php if ($quizAvailable) : ?>
              <a href="<?php echo base_url(); ?>show-quiz/<?php echo esc($courseSlug); ?>" class="btn btn-primary">Take quiz</a>
              <?php endif; ?>
              <a href="<?php echo base_url(); ?>browse-course" class="btn btn-outline-secondary">Browse courses</a>
            </div>
          </div>
          <?php endif; ?>
        </section>

        <section class="public-course-panel">
          <div class="public-course-panel__head">
            <h2 class="public-course-panel__title mb-0">Videos</h2>
            <?php if ($videoCount > 0) : ?>
            <span class="public-course-panel__count"><?php echo (int) $videoCount; ?> lesson<?php echo $videoCount === 1 ? '' : 's'; ?></span>
            <?php endif; ?>
          </div>
          <?php if ($videoCount > 0) : ?>
          <div class="row g-3">
            <?php foreach ($videos as $video) : ?>
            <div class="col-md-6">
              <article class="public-course-video">
                <div class="public-course-video__icon" aria-hidden="true"><i class="fa fa-play"></i></div>
                <div>
                  <h3 class="public-course-video__title"><?php echo esc($video['video_title'] ?? 'Lesson'); ?></h3>
                  <p class="public-course-video__copy mb-0">
                    <?php echo $loggedIn ? 'Open this lesson from your dashboard when you are ready to watch.' : 'Sign in to watch this lesson from your dashboard.'; ?>
                  </p>
                </div>
              </article>
            </div>
            <?php endforeach; ?>
          </div>
          <?php else : ?>
          <div class="public-course-empty">
            <div class="public-course-empty__icon" aria-hidden="true"><i class="fa fa-play-circle"></i></div>
            <h3 class="public-course-empty__title">No video lessons yet</h3>
            <p class="public-course-empty__copy">Video lessons will show up here once they are added. Until then, practice with the course quiz.</p>
            <div class="d-flex flex-wrap justify-content-center gap-2">
              <?php if ($quizAvailable) : ?>
              <a href="<?php echo base_url(); ?>show-quiz/<?php echo esc($courseSlug); ?>" class="btn btn-primary">Take quiz</a>
              <?php else : ?>
              <a href="<?php echo base_url(); ?>browse-quiz" class="btn btn-primary">Browse quizzes</a>
              <?php endif; ?>
              <?php if (! $loggedIn) : ?>
              <a href="<?php echo base_url(); ?>auth/login" class="btn btn-outline-secondary">Sign in</a>
              <?php endif; ?>
            </div>
          </div>
          <?php endif; ?>
        </section>
      </div>

      <aside class="col-lg-4">
        <div class="public-course-side card border-0 shadow-sm">
          <div class="card-body">
            <h2 class="h5 fw-bold mb-3">This course includes</h2>
            <ul class="public-course-includes">
              <li>
                <i class="fa fa-question-circle" aria-hidden="true"></i>
                <span><?php echo $quizAvailable ? ((int) $questionCount . ' practice question' . ($questionCount === 1 ? '' : 's')) : 'Quiz not published yet'; ?></span>
              </li>
              <li>
                <i class="fa fa-signal" aria-hidden="true"></i>
                <span>
                  <?php if ($questionLevels !== []) : ?>
                    Levels: <?php echo esc(implode(', ', array_map('ucfirst', $questionLevels))); ?>
                  <?php else : ?>
                    Difficulty levels appear with the quiz
                  <?php endif; ?>
                </span>
              </li>
              <li>
                <i class="fa fa-bookmark" aria-hidden="true"></i>
                <span><?php echo $loggedIn ? 'Save the course to track progress' : 'Sign in to save progress'; ?></span>
              </li>
              <li>
                <i class="fa fa-folder-open" aria-hidden="true"></i>
                <span><?php echo $chapterCount > 0 ? ((int) $chapterCount . ' chapter' . ($chapterCount === 1 ? '' : 's')) : 'Outline publishes with new chapters'; ?></span>
              </li>
              <li>
                <i class="fa fa-video-camera" aria-hidden="true"></i>
                <span><?php echo $videoCount > 0 ? ((int) $videoCount . ' video lesson' . ($videoCount === 1 ? '' : 's')) : 'Videos publish when lessons are added'; ?></span>
              </li>
            </ul>

            <?php if ($questionPreview !== []) : ?>
            <h3 class="h6 fw-semibold mt-4 mb-2">Sample quiz questions</h3>
            <ol class="public-course-preview">
              <?php foreach ($questionPreview as $question) : ?>
              <li>
                <span><?php echo esc($question['question_title'] ?? ''); ?></span>
                <?php if (! empty($question['level'])) : ?>
                <small><?php echo esc(ucfirst((string) $question['level'])); ?></small>
                <?php endif; ?>
              </li>
              <?php endforeach; ?>
            </ol>
            <?php endif; ?>

            <div class="d-grid gap-2 mt-4">
              <?php if ($quizAvailable) : ?>
              <a href="<?php echo base_url(); ?>show-quiz/<?php echo esc($courseSlug); ?>" class="btn btn-primary">Take quiz</a>
              <?php endif; ?>
              <?php if ($loggedIn) : ?>
                <?php if (! $isCourseForked) : ?>
                <a href="<?php echo base_url(); ?>show-course/<?php echo esc($courseSlug); ?>/?action=fork" class="btn btn-outline-primary">Save to my courses</a>
                <?php else : ?>
                <a href="<?php echo base_url(); ?>welcome" class="btn btn-outline-primary">Go to dashboard</a>
                <?php endif; ?>
              <?php else : ?>
              <a href="<?php echo base_url(); ?>auth/login" class="btn btn-outline-primary">Sign in to track progress</a>
              <?php endif; ?>
              <a href="<?php echo base_url(); ?>browse-course" class="btn btn-outline-secondary">More courses</a>
            </div>
          </div>
        </div>
      </aside>
    </div>
  </div>
</div>
