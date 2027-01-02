

    <main class="landing-page" role="main">

      <section class="landing-hero">
        <div class="landing-hero__overlay" aria-hidden="true"></div>
        <div class="container landing-hero__inner">
          <h1 class="landing-hero__title display-4 display-md-3">Learn With Fun</h1>
          <p class="landing-hero__lead">Study real courses, practice with quizzes, and work toward certification — all in one place.</p>
          <form class="landing-hero__search mx-auto mb-3" action="<?php echo base_url(); ?>browse-course" method="get" role="search">
            <label class="visually-hidden" for="landingSearch">Search courses</label>
            <div class="input-group input-group-lg shadow">
              <span class="input-group-text bg-white border-end-0"><i class="fa fa-search text-muted" aria-hidden="true"></i></span>
              <input type="search" class="form-control border-start-0" id="landingSearch" name="q" placeholder="What do you want to learn today?">
              <button class="btn btn-primary px-4" type="submit">Search</button>
            </div>
            <p class="landing-hero__hint small mt-2 mb-0">Try Linux administration or browse all <?php echo (int) $total_course; ?>+ courses.</p>
          </form>
          <div class="landing-hero__actions">
            <a href="<?php echo base_url(); ?>browse-course" class="btn btn-primary btn-lg">Browse Courses <i class="fa fa-search" aria-hidden="true"></i></a>
            <a href="<?php echo base_url(); ?>browse-quiz" class="btn btn-success btn-lg">Free Fun Quiz <i class="fa fa-bell" aria-hidden="true"></i></a>
            <a href="<?php echo base_url(); ?>membership-plan" class="btn btn-outline-light btn-lg">Get Certified <i class="fa fa-check-circle" aria-hidden="true"></i></a>
          </div>
        </div>
      </section>

      <section class="landing-stats" aria-labelledby="landingStatsHeading">
        <div class="container">
          <h2 id="landingStatsHeading" class="visually-hidden">CourseToQuiz at a glance</h2>
          <ul class="landing-stats__grid">
            <li class="landing-stat landing-stat--courses">
              <span class="landing-stat__icon" aria-hidden="true"><i class="fa fa-book"></i></span>
              <span class="landing-stat__copy">
                <span class="landing-stat__value"><?php echo number_format((int) $total_course); ?></span>
                <span class="landing-stat__label">Online courses</span>
              </span>
            </li>
            <li class="landing-stat landing-stat--questions">
              <span class="landing-stat__icon" aria-hidden="true"><i class="fa fa-question-circle"></i></span>
              <span class="landing-stat__copy">
                <span class="landing-stat__value"><?php echo number_format((int) $total_quiz); ?></span>
                <span class="landing-stat__label">Quiz questions</span>
              </span>
            </li>
            <li class="landing-stat landing-stat--members">
              <span class="landing-stat__icon" aria-hidden="true"><i class="fa fa-users"></i></span>
              <span class="landing-stat__copy">
                <span class="landing-stat__value"><?php echo number_format((int) $total_member); ?></span>
                <span class="landing-stat__label">Members</span>
              </span>
            </li>
          </ul>
        </div>
      </section>

      <?php if (! empty($categories)) : ?>
      <section class="landing-section landing-section--muted pt-3">
        <div class="container">
          <h2 class="landing-section__title text-center">Popular categories</h2>
          <p class="landing-section__subtitle text-center">Jump into a topic and start learning right away.</p>
          <div class="row row-cols-2 row-cols-md-3 row-cols-lg-4 g-3 justify-content-center">
            <?php foreach ($categories as $category) : ?>
            <div class="col">
              <a class="landing-category-card<?php echo is_trending($category) ? ' is-trending' : ''; ?>" href="<?php echo base_url(); ?>browse-course/?category=<?php echo esc($category['category_name']); ?>">
                <?php echo view('partials/trending-ribbon', ['item' => $category]); ?>
                <span class="landing-category-card__icon"><i class="fa fa-folder-open-o" aria-hidden="true"></i></span>
                <span class="landing-category-card__title"><?php echo esc($category['category_title']); ?></span>
                <span class="landing-category-card__meta text-muted small"><?php echo (int) getNoOfCourseInsideCategory($category['id']); ?> course<?php echo (int) getNoOfCourseInsideCategory($category['id']) === 1 ? '' : 's'; ?></span>
              </a>
            </div>
            <?php endforeach; ?>
          </div>
        </div>
      </section>
      <?php endif; ?>

      <section class="landing-section">
        <div class="container">
          <h2 class="landing-section__title text-center">How it works</h2>
          <p class="landing-section__subtitle text-center">Three simple steps to start learning on CourseToQuiz.</p>
          <div class="row g-4">
            <div class="col-md-4">
              <a href="<?php echo base_url(); ?>browse-course" class="landing-step-card">
                <span class="landing-step-card__num">1</span>
                <h3 class="h5">Browse a course</h3>
                <p class="text-muted mb-0">Explore topics, open a course page, and follow the material at your pace.</p>
              </a>
            </div>
            <div class="col-md-4">
              <a href="<?php echo base_url(); ?>browse-quiz" class="landing-step-card">
                <span class="landing-step-card__num">2</span>
                <h3 class="h5">Take the quiz</h3>
                <p class="text-muted mb-0">Practice with fun quizzes tied to courses and track how you improve.</p>
              </a>
            </div>
            <div class="col-md-4">
              <a href="<?php echo base_url(); ?>membership-plan" class="landing-step-card">
                <span class="landing-step-card__num">3</span>
                <h3 class="h5">Get certified</h3>
                <p class="text-muted mb-0">Choose a membership plan when you are ready to certify your progress.</p>
              </a>
            </div>
          </div>
        </div>
      </section>

      <section class="landing-section landing-section--muted">
        <div class="container">
          <h2 class="landing-section__title text-center">Featured courses</h2>
          <p class="landing-section__subtitle text-center">
            <?php if ((int) $total_course > 0) : ?>
              A sample of courses available now — <?php echo (int) $total_course; ?> course<?php echo (int) $total_course === 1 ? '' : 's'; ?> on the platform.
            <?php else : ?>
              Courses will appear here as soon as they are published.
            <?php endif; ?>
          </p>

          <?php if (empty($courses)) : ?>
            <div class="landing-empty">
              <p class="mb-3">No courses to show yet.</p>
              <a href="<?php echo base_url(); ?>browse-course" class="btn btn-outline-primary">Browse courses</a>
            </div>
          <?php else : ?>
            <?php $featuredCourses = array_slice($courses, 0, 20); ?>
            <div class="row row-cols-1 row-cols-sm-2 row-cols-lg-4 g-4 landing-featured-courses">
              <?php foreach ($featuredCourses as $course) : ?>
                <?php
                $imgSrc = course_card_image_src($course);
                $placeholder = course_card_image_placeholder($course['course_title'] ?? 'Course');
                ?>
                <div class="col landing-featured-course">
                  <article class="card landing-course-card h-100<?php echo is_trending($course) ? ' is-trending' : ''; ?>">
                    <?php echo view('partials/trending-ribbon', ['item' => $course]); ?>
                    <div class="landing-course-card__img-wrap ratio ratio-16x9">
                      <img class="landing-course-card__img" src="<?php echo esc($imgSrc !== '' ? $imgSrc : $placeholder); ?>"
                        alt="<?php echo esc($course['course_title']); ?>"
                        onerror="this.onerror=null;this.src='<?php echo htmlspecialchars($placeholder, ENT_QUOTES, 'UTF-8'); ?>';">
                    </div>
                    <div class="card-body d-flex flex-column">
                      <h3 class="h6 card-title"><?php echo esc($course['course_title']); ?></h3>
                      <?php $ratingData = courseRating($course['id']); ?>
                      <?php if ((int) $ratingData['count'] > 0) : ?>
                      <div class="rating small mb-2">
                        <?php
                        $rating = round($ratingData['rating']);
                        $nonrating = 5 - $rating;
                        for ($j = 1; $j <= $nonrating; $j++) {
                            echo '<label>1 star</label>';
                        }
                        for ($i = 1; $i <= $rating; $i++) {
                            echo '<label style="color:#ffc107">1 star</label>';
                        }
                        ?>
                        <small class="text-muted"><?php echo $ratingData['rating']; ?> (<?php echo $ratingData['count']; ?>)</small>
                      </div>
                      <?php else : ?>
                      <p class="small text-muted mb-2">New course — no reviews yet</p>
                      <?php endif; ?>
                      <div class="mt-auto d-flex flex-wrap gap-1">
                        <a href="<?php echo base_url(); ?>show-course/<?php echo esc($course['course_name']); ?>" class="btn btn-sm btn-outline-secondary">Take Course</a>
                        <?php if (isCourseQuizAvailable($course['id'])) : ?>
                          <a href="<?php echo base_url(); ?>show-quiz/<?php echo esc($course['course_name']); ?>" class="btn btn-sm btn-success">Take Quiz</a>
                        <?php else : ?>
                          <span class="btn btn-sm btn-dark disabled">Quiz N/A</span>
                        <?php endif; ?>
                      </div>
                    </div>
                  </article>
                </div>
              <?php endforeach; ?>
            </div>
            <div class="text-center mt-4">
              <a href="<?php echo base_url(); ?>browse-course" class="btn btn-outline-secondary btn-lg">See All Courses</a>
            </div>
          <?php endif; ?>
        </div>
      </section>

      <section class="landing-section">
        <div class="container">
          <h2 class="landing-section__title text-center">Why CourseToQuiz</h2>
          <p class="landing-section__subtitle text-center">Built for learners who want courses and quizzes together.</p>
          <div class="row g-4 text-center">
            <div class="col-md-4">
              <div class="landing-benefit">
                <div class="landing-benefit__icon"><i class="fa fa-graduation-cap" aria-hidden="true"></i></div>
                <h3 class="h5">Structured courses</h3>
                <p class="text-muted mb-0">Follow organized course content and return anytime to keep learning.</p>
              </div>
            </div>
            <div class="col-md-4">
              <div class="landing-benefit">
                <div class="landing-benefit__icon"><i class="fa fa-gamepad" aria-hidden="true"></i></div>
                <h3 class="h5">Practice quizzes</h3>
                <p class="text-muted mb-0">Reinforce what you learn with quizzes — including free fun quizzes to try.</p>
              </div>
            </div>
            <div class="col-md-4">
              <div class="landing-benefit">
                <div class="landing-benefit__icon"><i class="fa fa-id-card" aria-hidden="true"></i></div>
                <h3 class="h5">Membership &amp; certification</h3>
                <p class="text-muted mb-0">Upgrade when you are ready with membership plans designed for certification.</p>
              </div>
            </div>
          </div>
        </div>
      </section>

      <section class="landing-section landing-section--muted pb-0">
        <div class="container">
          <div class="landing-cta-band mb-4">
            <h2 class="h3 mb-2">Ready to get certified?</h2>
            <p class="mb-0 opacity-75">Compare membership plans and choose the option that fits your goals.</p>
            <a href="<?php echo base_url(); ?>membership-plan" class="btn btn-light btn-lg">View membership plans</a>
          </div>
        </div>
      </section>

      <section class="landing-section pt-3">
        <div class="container">
          <div class="landing-app">
            <div class="landing-app__overlay" aria-hidden="true"></div>
            <div class="landing-app__inner row align-items-center">
              <div class="col-lg-7">
                <h2 class="h3 text-white">Download our mobile app</h2>
                <p class="lead text-white-50 mb-2">Take courses on any of your devices. Go at your own pace with lifetime access.</p>
                <p class="text-white mb-0"><strong>Learn anytime, anywhere.</strong></p>
              </div>
              <div class="col-lg-5 landing-app__stores text-lg-end">
                <a href="https://play.google.com/store/apps/details?id=com.course2quiz.android" target="_blank" rel="noopener noreferrer">
                  <img src="<?php echo base_url('assets/img/playicon.png'); ?>" alt="Get it on Google Play" width="150">
                </a>
                <a href="https://itunes.apple.com/in/app/course2quiz/id577476493" target="_blank" rel="noopener noreferrer">
                  <img src="<?php echo base_url('assets/img/apple.png'); ?>" alt="Download on the App Store" width="170">
                </a>
              </div>
            </div>
          </div>
        </div>
      </section>

    </main>