<?php
$levelLabel = ucfirst((string) ($quizData['level'] ?? ''));
$typeLabel = ((string) ($quizData['quizType'] ?? '0')) === '1' ? 'Graded' : 'Practice';
?>
<div class="public-quiz-page quiz-attempt-page">
<div class="container py-3 py-md-4">
  <nav class="public-breadcrumb-nav" aria-label="breadcrumb">
    <ol class="breadcrumb public-breadcrumb mb-0">
      <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>">Home</a></li>
      <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>browse-quiz">Quizzes</a></li>
      <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>show-quiz/<?php echo esc($quizData['course']); ?>"><?php echo esc($quizData['course']); ?></a></li>
      <li class="breadcrumb-item active" aria-current="page">In progress</li>
    </ol>
  </nav>

  <div class="card border-0 shadow-sm mb-4 quiz-attempt-page__header">
    <div class="card-body p-4">
      <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
        <div>
          <span class="badge text-bg-<?php echo $typeLabel === 'Graded' ? 'success' : 'warning'; ?> mb-2"><?php echo esc($typeLabel); ?> quiz</span>
          <h1 class="h3 fw-bold mb-1"><?php echo esc($quizData['course']); ?></h1>
          <p class="text-muted mb-0"><?php echo esc($levelLabel); ?> level &middot; <?php echo (int) $totalQuestions; ?> question<?php echo (int) $totalQuestions === 1 ? '' : 's'; ?></p>
        </div>
        <div class="quiz-attempt-page__timers text-md-end">
          <div class="small text-muted">Time limit <strong><?php echo esc($quizDuration); ?></strong></div>
          <div class="fs-5 fw-semibold">Remaining <span class="RemainingQuizTimer text-primary"><?php echo esc($quizDuration); ?></span></div>
        </div>
      </div>
    </div>
  </div>

  <div class="dynamicChanges quiz-attempt-page__stage card border-0 shadow-sm">
    <div class="card-body p-4 p-md-5 text-center">
      <p class="text-muted mb-4">When you are ready, start the timer and your first question will load.</p>
      <button type="button" class="btn btn-primary btn-lg px-5" onclick="getQuizContinue()">Start quiz</button>
    </div>
  </div>
</div>
</div>

<script>
function send_feedback(){
  var data = {
    courseName : "<?php echo esc($quizData['course'] ?? '', 'js'); ?>",
    rating : $('input[name="feedback_rating"]:checked').val(),
    comment : $('.feedback_message').val()
  };
  $.post('<?php echo base_url();?>home/postFeedback',data,function(){
     $('.feedback_alert').html('<div class="alert alert-success">Thanks for your feedback!</div>').show();
     window.setTimeout(function(){ window.location.href = "<?php echo base_url();?>my-quiz"; }, 4000);
  });
}
</script>