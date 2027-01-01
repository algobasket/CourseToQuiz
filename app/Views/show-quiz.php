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
?>
<div class="public-quiz-page">
<div class="container py-3 py-md-4">
  <nav aria-label="breadcrumb">
    <ol class="breadcrumb public-breadcrumb mb-3">
      <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>">Home</a></li>
      <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>browse-quiz">Quizzes</a></li>
      <li class="breadcrumb-item"><a href="<?php echo base_url(); ?>show-course/<?php echo esc($course_name); ?>"><?php echo esc($course_title); ?></a></li>
      <li class="breadcrumb-item active" aria-current="page">Quiz</li>
    </ol>
  </nav>

  <div class="row g-4">
    <div class="col-lg-4">
      <div class="ratio ratio-16x9 rounded-3 overflow-hidden shadow-sm mb-3">
        <?php if ($imgSrc !== '') : ?>
        <img class="w-100 h-100 object-fit-cover" src="<?php echo esc($imgSrc); ?>" alt="">
        <?php else : ?>
        <img class="w-100 h-100 object-fit-cover" src="<?php echo esc($placeholder); ?>" alt="">
        <?php endif; ?>
      </div>
      <p class="text-muted small mb-0"><?php echo (int) $total_questions; ?> questions in this course bank</p>
    </div>
    <div class="col-lg-8">
      <h1 class="h2 fw-bold mb-2">Quiz — <?php echo esc($course_title); ?></h1>
      <p class="text-muted mb-3">Choose a level and question count, then start a practice or scored attempt.</p>
      <p><?php echo esc($r['course_description'] ?? ''); ?></p>

      <div class="card shadow-sm border-0 public-quiz-page__config mt-4">
        <div class="card-body">
          <h2 class="h5 mb-3">Quiz settings</h2>
          <div class="row g-3">
            <div class="col-md-6">
              <label class="form-label" for="quizLevel">Difficulty</label>
              <select id="quizLevel" class="form-select form-select-lg selectLevel" onchange="updateNoOfQuestionWithLevels(this.value)">
                <option value="" selected disabled>Choose level</option>
                <option value="easy">Easy</option>
                <option value="medium">Medium</option>
                <option value="hard">Hard</option>
                <option value="complex">Complex</option>
              </select>
            </div>
            <div class="col-md-6">
              <label class="form-label" for="quizCount">Number of questions</label>
              <select id="quizCount" class="form-select form-select-lg no_of_questions" name="no_of_questions" onchange="no_of_questions(this.value)">
                <option value="" selected disabled>Select level first</option>
                <?php for ($i = 1; $i <= $total_questions_level; $i++) : ?>
                  <option value="<?php echo $i; ?>"><?php echo $i; ?></option>
                <?php endfor; ?>
              </select>
            </div>
          </div>
        </div>
      </div>
      <script>
      function updateNoOfQuestionWithLevels(i){
        var param = {
          selectLevel : i,
          coursename : '<?php echo esc(service('uri')->getSegment(2), 'js'); ?>'
        };
        $.post('<?php echo base_url();?>home/updateNoOfQuestionWithLevels',param,function(data,status){
          if(data == 0){
            $('.no_of_questions').html('<option selected disabled>Not available for this level</option>');
            $('.QuizReadyConfirmation').addClass('disabled').attr('aria-disabled', 'true');
           }else{
             $('.no_of_questions').html(data);
             $('.QuizReadyConfirmation').addClass('disabled').attr('aria-disabled', 'true');
          }
        });
      }
      function no_of_questions(x){
        var n = parseInt(x, 10);
        if(!isNaN(n) && n > 0){
          $('.QuizReadyConfirmation').removeClass('disabled').attr('aria-disabled', 'false');
        }else{
          $('.QuizReadyConfirmation').addClass('disabled').attr('aria-disabled', 'true');
        }
      }
      </script>
    </div>
  </div>

  <div class="row g-4 mt-2">
    <div class="col-md-6">
      <div class="card h-100 shadow-sm border-0">
        <div class="card-body d-flex flex-column">
          <h2 class="h5 card-title">Practice quiz</h2>
          <p class="card-text text-muted flex-grow-1">Try questions without affecting certification scores. Great for learning.</p>
          <a href="javascript:void(0)" data-quiztype="0" class="btn btn-warning btn-lg QuizReadyConfirmation disabled mt-2">Start practice quiz</a>
        </div>
      </div>
    </div>
    <div class="col-md-6">
      <div class="card h-100 shadow-sm border-0">
        <div class="card-body d-flex flex-column">
          <h2 class="h5 card-title">Graded quiz</h2>
          <p class="card-text text-muted flex-grow-1">Scores count toward certification. Membership may be required for graded attempts.</p>
          <a href="javascript:void(0)" data-quiztype="1" class="btn btn-success btn-lg QuizReadyConfirmation disabled mt-2">Start graded quiz</a>
          <?php if (! $loggedIn) : ?>
            <p class="small text-muted mt-2 mb-0">You may be asked to sign in before starting a graded quiz.</p>
          <?php elseif (hasSubscription(session()->get('userId')) !== true) : ?>
            <p class="small text-muted mt-2 mb-0"><a href="<?php echo base_url(); ?>membership-plan">View membership</a> for full graded access.</p>
          <?php endif; ?>
        </div>
      </div>
    </div>
  </div>
</div>
</div>

<input type="hidden" id="courseSelected" value="<?php echo esc($course_name); ?>" />

<div class="modal fade" id="startQuizPop" tabindex="-1" aria-labelledby="startQuizLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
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