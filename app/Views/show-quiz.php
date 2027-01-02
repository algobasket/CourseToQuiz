<?php
$r = $course[0] ?? null;
if ($r === null) : ?>
<div class="container py-5">
  <div class="alert alert-warning text-center">This quiz is not available.</div>
  <p class="text-center"><a class="btn btn-primary" href="<?php echo base_url(); ?>browse-quiz">Browse quizzes</a></p>
</div>
<?php return; endif;

$course_title = $r['course_title'];
$course_name = $r['course_name'];
$loggedIn = (bool) session()->get('userId');
$imgSrc = course_card_image_src($r);
$placeholder = course_card_image_placeholder($course_title);
$categoryTitle = trim((string) ($r['category_title'] ?? ''));
$questionTotal = (int) $total_questions;
?>
<div class="public-quiz-page">
  <div class="container public-quiz-page__inner">
    <nav class="public-breadcrumb-nav" aria-label="breadcrumb">
      <ol class="breadcrumb public-breadcrumb mb-0">
        <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>">Home</a></li>
        <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>browse-quiz">Quizzes</a></li>
        <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>show-course/<?php echo esc($course_name); ?>"><?php echo esc($course_title); ?></a></li>
        <li class="breadcrumb-item active" aria-current="page">Quiz</li>
      </ol>
    </nav>

    <section class="public-quiz-hero card border-0 shadow-sm">
      <div class="row g-0 align-items-stretch">
        <div class="col-lg-5">
          <div class="public-quiz-hero__media">
            <?php if ($imgSrc !== '') : ?>
            <img src="<?php echo esc($imgSrc); ?>" alt="<?php echo esc($course_title); ?>"
              onerror="this.onerror=null;this.src='<?php echo htmlspecialchars($placeholder, ENT_QUOTES, 'UTF-8'); ?>';">
            <?php else : ?>
            <img src="<?php echo esc($placeholder); ?>" alt="<?php echo esc($course_title); ?>">
            <?php endif; ?>
          </div>
        </div>
        <div class="col-lg-7">
          <div class="public-quiz-hero__body">
            <?php if ($categoryTitle !== '') : ?>
              <span class="badge text-bg-light public-quiz-hero__badge"><?php echo esc($categoryTitle); ?></span>
            <?php endif; ?>
            <h1 class="public-quiz-hero__title">Quiz — <?php echo esc($course_title); ?></h1>
            <p class="public-quiz-hero__lead">Choose a level and question count, then start a practice or scored attempt.</p>
            <ul class="public-quiz-hero__meta">
              <li><i class="fa fa-list-ol" aria-hidden="true"></i> <?php echo $questionTotal; ?> question<?php echo $questionTotal === 1 ? '' : 's'; ?> in this course bank</li>
              <li><i class="fa fa-clock-o" aria-hidden="true"></i> Timed once the quiz begins</li>
            </ul>
            <a class="public-quiz-hero__course-link" href="<?php echo base_url(); ?>show-course/<?php echo esc($course_name); ?>">View course details</a>
          </div>
        </div>
      </div>
    </section>

    <section class="card border-0 shadow-sm public-quiz-page__config">
      <div class="card-body">
        <div class="d-flex flex-wrap align-items-start justify-content-between gap-2 mb-3">
          <div>
            <h2 class="h5 mb-1">Quiz settings</h2>
            <p class="text-muted small mb-0" id="quizSetupHint">Select a difficulty to load the available question counts.</p>
          </div>
        </div>
        <div class="row g-3">
          <div class="col-md-6">
            <label class="form-label fw-semibold" for="quizLevel">Difficulty</label>
            <select id="quizLevel" class="form-select form-select-lg selectLevel" onchange="updateNoOfQuestionWithLevels(this.value)">
              <option value="" selected disabled>Choose level</option>
              <option value="easy">Easy</option>
              <option value="medium">Medium</option>
              <option value="hard">Hard</option>
              <option value="complex">Complex</option>
            </select>
          </div>
          <div class="col-md-6">
            <label class="form-label fw-semibold" for="quizCount">Number of questions</label>
            <select id="quizCount" class="form-select form-select-lg no_of_questions" name="no_of_questions" onchange="no_of_questions(this.value)" disabled>
              <option value="" selected disabled>Select level first</option>
            </select>
          </div>
        </div>
      </div>
    </section>

    <div class="row g-3 g-md-4 public-quiz-modes">
      <div class="col-md-6">
        <article class="card h-100 border-0 shadow-sm public-quiz-mode public-quiz-mode--practice">
          <div class="card-body d-flex flex-column">
            <div class="public-quiz-mode__icon" aria-hidden="true"><i class="fa fa-pencil-square-o"></i></div>
            <h2 class="h5 card-title">Practice quiz</h2>
            <p class="card-text text-muted">Try questions without affecting certification scores. Great for learning.</p>
            <p class="small text-muted mb-3">Scores stay informal and are meant for practice.</p>
            <a href="javascript:void(0)" data-quiztype="0" class="btn btn-lg w-100 mt-auto QuizReadyConfirmation disabled public-quiz-mode__btn public-quiz-mode__btn--practice" aria-disabled="true">Start practice quiz</a>
          </div>
        </article>
      </div>
      <div class="col-md-6">
        <article class="card h-100 border-0 shadow-sm public-quiz-mode public-quiz-mode--graded">
          <div class="card-body d-flex flex-column">
            <div class="public-quiz-mode__icon" aria-hidden="true"><i class="fa fa-check-circle"></i></div>
            <h2 class="h5 card-title">Graded quiz</h2>
            <p class="card-text text-muted">Scores count toward certification. Membership may be required for graded attempts.</p>
            <?php if (! $loggedIn) : ?>
              <p class="small text-muted mb-3">You may be asked to sign in before starting a graded quiz.</p>
            <?php elseif (hasSubscription(session()->get('userId')) !== true) : ?>
              <p class="small text-muted mb-3"><a href="<?php echo base_url(); ?>membership-plan">View membership</a> for full graded access.</p>
            <?php else : ?>
              <p class="small text-muted mb-3">Your membership can record this graded attempt.</p>
            <?php endif; ?>
            <a href="javascript:void(0)" data-quiztype="1" class="btn btn-lg w-100 mt-auto QuizReadyConfirmation disabled public-quiz-mode__btn public-quiz-mode__btn--graded" aria-disabled="true">Start graded quiz</a>
          </div>
        </article>
      </div>
    </div>

    <section class="public-quiz-steps" aria-labelledby="quizStepsHeading">
      <h2 id="quizStepsHeading" class="h6 text-uppercase public-quiz-steps__heading">How a quiz works</h2>
      <div class="row g-3">
        <div class="col-md-4">
          <div class="public-quiz-steps__item">
            <span class="public-quiz-steps__num">1</span>
            <div>
              <h3 class="h6 mb-1">Pick a level</h3>
              <p class="mb-0">Choose Easy, Medium, Hard, or Complex to match how you want to practice.</p>
            </div>
          </div>
        </div>
        <div class="col-md-4">
          <div class="public-quiz-steps__item">
            <span class="public-quiz-steps__num">2</span>
            <div>
              <h3 class="h6 mb-1">Set the length</h3>
              <p class="mb-0">The question count updates for that level so you only start with available items.</p>
            </div>
          </div>
        </div>
        <div class="col-md-4">
          <div class="public-quiz-steps__item">
            <span class="public-quiz-steps__num">3</span>
            <div>
              <h3 class="h6 mb-1">Start an attempt</h3>
              <p class="mb-0">Practice keeps scores informal. Graded attempts can count toward certification.</p>
            </div>
          </div>
        </div>
      </div>
    </section>
  </div>
</div>

<input type="hidden" id="courseSelected" value="<?php echo esc($course_name); ?>" />

<div class="modal fade" id="startQuizPop" tabindex="-1" aria-labelledby="startQuizLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content public-quiz-modal">
      <div class="modal-header">
        <h5 class="modal-title" id="startQuizLabel">Ready to start?</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <p class="mb-1"><strong><?php echo esc($course_title); ?></strong></p>
        <p class="text-muted small mb-0">Time limit applies once the quiz begins. Confirm to continue.</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Not yet</button>
        <a href="#" class="btn btn-success confirmQuizLink">Start now</a>
      </div>
    </div>
  </div>
</div>

<script>
function setQuizStartEnabled(enabled) {
  var $btns = $('.QuizReadyConfirmation');
  if (enabled) {
    $btns.removeClass('disabled').attr('aria-disabled', 'false');
  } else {
    $btns.addClass('disabled').attr('aria-disabled', 'true');
  }
}
function setQuizSetupHint(text) {
  var hint = document.getElementById('quizSetupHint');
  if (hint) { hint.textContent = text; }
}
function updateNoOfQuestionWithLevels(i){
  var param = {
    selectLevel : i,
    coursename : '<?php echo esc($course_name, 'js'); ?>'
  };
  setQuizStartEnabled(false);
  $('.no_of_questions').prop('disabled', true).html('<option value="" selected disabled>Loading questions…</option>');
  setQuizSetupHint('Loading question counts for this level…');
  $.post('<?php echo base_url();?>home/updateNoOfQuestionWithLevels', param, function(data){
    var html = String(data == null ? '' : data);
    var options = html.match(/<option\b[^>]*>[\s\S]*?<\/option>/gi);
    if (!options || !options.length) {
      $('.no_of_questions').prop('disabled', true).html('<option value="" selected disabled>Not available for this level</option>');
      setQuizSetupHint('No questions are available for this level. Choose another difficulty.');
      setQuizStartEnabled(false);
      return;
    }
    $('.no_of_questions').prop('disabled', false).html(options.join(''));
    setQuizSetupHint('Choose how many questions to include, then start a quiz.');
    setQuizStartEnabled(false);
  }).fail(function(){
    $('.no_of_questions').prop('disabled', true).html('<option value="" selected disabled>Could not load questions</option>');
    setQuizSetupHint('Question counts could not be loaded. Try choosing the level again.');
    setQuizStartEnabled(false);
  });
}
function no_of_questions(x){
  var n = parseInt(x, 10);
  if (!isNaN(n) && n > 0) {
    setQuizStartEnabled(true);
    setQuizSetupHint(n + ' question' + (n === 1 ? '' : 's') + ' selected. Start a practice or graded quiz.');
  } else {
    setQuizStartEnabled(false);
    setQuizSetupHint('Choose how many questions to include, then start a quiz.');
  }
}
</script>
