<?php
if (is_array($getQuizData) && isset($getQuizData)) {
    $questions = $getQuizData['questions'];
    $answers = $getQuizData['answers'];
    foreach ($questions as $question) {
    }
    if (empty($questions)) {
        echo '<div class="alert alert-warning">No questions are available for this level.</div>';
        return;
    }
    ?>
 <textarea class="questions_hidden d-none" aria-hidden="true"><?php echo json_encode($questions, true); ?></textarea>
 <textarea class="answers_hidden d-none" aria-hidden="true"><?php echo json_encode($answers, true); ?></textarea>

<div class="quiz-question text-start">
  <div class="d-flex align-items-start gap-2 mb-3">
    <span class="badge text-bg-primary">Question <?php echo (int) $question_number; ?></span>
    <h3 class="h5 mb-0"><?php echo esc($question['question_title']); ?></h3>
  </div>
  <div class="row g-3 mb-4">
   <?php foreach ($answers as $ans) { ?>
    <div class="col-md-6">
      <label class="quiz-option card h-100 mb-0">
       <div class="card-body d-flex align-items-center gap-2">
       <input type="radio" name="quiz_answer" class="form-check-input chooseAnswer mt-0 flex-shrink-0" value="<?php echo (int) $ans['id']; ?>">
       <span><?php echo esc($ans['option_title']); ?></span>
       </div>
     </label>
     </div>
   <?php } ?>
  </div>
  <button type="button" class="btn btn-primary btn-lg" onclick="getQuizContinue()">Confirm &amp; next</button>
</div>
<?php
} else {
    echo '<div class="alert alert-warning">Sorry — there is limited quiz data for this selection.</div>';
}
?>