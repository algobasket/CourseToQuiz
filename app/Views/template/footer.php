
<footer class="site-footer" role="contentinfo">
  <div class="site-footer__glow" aria-hidden="true"></div>
  <div class="container position-relative">
    <div class="row g-4 g-lg-5 align-items-start">
      <div class="col-lg-4">
        <a class="site-footer__brand site-footer__brand--logo" href="<?php echo base_url(); ?>">
          <img class="site-footer__brand-logo" src="<?php echo base_url('assets/img/coursetoquiz-logo-footer.png'); ?>" width="277" height="80" alt="CourseToQuiz">
        </a>
        <p class="site-footer__tagline">Browse courses, practice with quizzes, and explore certification paths on one Algobasket learning platform.</p>
        <div class="site-footer__cta d-flex flex-wrap gap-2 mt-3">
          <a class="btn btn-sm btn-primary" href="<?php echo base_url(); ?>browse-course">Browse courses</a>
          <a class="btn btn-sm btn-outline-light" href="<?php echo base_url(); ?>membership-plan">Membership</a>
        </div>
      </div>
      <div class="col-6 col-md-4 col-lg-2">
        <p class="site-footer__heading">Learn</p>
        <ul class="site-footer__links">
          <li><a href="<?php echo base_url(); ?>browse-course">Browse courses</a></li>
          <li><a href="<?php echo base_url(); ?>browse-quiz">Browse quizzes</a></li>
          <li><a href="<?php echo base_url(); ?>membership-plan">Membership plans</a></li>
        </ul>
      </div>
      <div class="col-6 col-md-4 col-lg-2">
        <p class="site-footer__heading">Company</p>
        <ul class="site-footer__links">
          <li><a href="<?php echo base_url(); ?>about">About</a></li>
          <li><a href="<?php echo base_url(); ?>contact">Contact</a></li>
          <li><a href="<?php echo base_url(); ?>faq">FAQ</a></li>
        </ul>
      </div>
      <div class="col-md-4 col-lg-3">
        <p class="site-footer__heading">Legal</p>
        <ul class="site-footer__links">
          <li><a href="<?php echo base_url(); ?>license">Licence</a></li>
          <li><a href="<?php echo base_url(); ?>subscription">Subscription</a></li>
          <li><a href="<?php echo base_url(); ?>legal-notice">Legal notice</a></li>
          <li><a href="<?php echo base_url(); ?>privacy-policy">Privacy policy</a></li>
        </ul>
      </div>
    </div>
    <div class="site-footer__bottom">
      <span>&copy; <?php echo date('Y'); ?> Algobasket. All rights reserved.</span>
      <span class="site-footer__credit">Made with <i class="fa fa-heart" aria-hidden="true"></i> by Algobasket Production</span>
    </div>
  </div>
</footer>

<!-- Bootstrap core JavaScript
================================================== -->
<script src="<?php echo base_url();?>assets/js/jquery.min.js"></script>
<script src="<?php echo base_url();?>assets/js/bootstrap.min.js"></script>
<script src="<?php echo base_url();?>assets/js/holder.js"></script>
<script src="<?php echo base_url();?>assets/vegas/vegas.min.js"></script>
<script>
$(".sliderVegas").vegas({
    slides: [
        { src: "<?php echo base_url();?>assets/img/slider/slider1.jpg" },
        { src: "<?php echo base_url();?>assets/img/slider/slider2.jpg" },
        { src: "<?php echo base_url();?>assets/img/slider/slider3.jpg" }
    ],
    overlay:'https://vegas.jaysalvat.com/js/vegas/dist/overlays/05.png'
});
</script>

<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/2.4.0/Chart.min.js"></script>
<script>
//line
var lineChartEl = document.getElementById("lineChart");
if (lineChartEl) {
var ctxL = lineChartEl.getContext('2d');
var myLineChart = new Chart(ctxL, {
  type: 'line',
  data: {
    labels: ["January", "February", "March", "April", "May", "June", "July"],
    datasets: [{
        label: "My First dataset",
        data: [65, 59, 80, 81, 56, 55, 40],
        backgroundColor: [
          'rgba(105, 0, 132, .2)',
        ],
        borderColor: [
          'rgba(200, 99, 132, .7)',
        ],
        borderWidth: 2
      },
      {
        label: "My Second dataset",
        data: [28, 48, 40, 19, 86, 27, 90],
        backgroundColor: [
          'rgba(0, 137, 132, .2)',
        ],
        borderColor: [
          'rgba(0, 10, 130, .7)',
        ],
        borderWidth: 2
      }
    ]
  },
  options: {
    responsive: true
  }
});
}
</script>

<script src="<?php echo base_url();?>assets/js/star-rating.js"></script>
<script src="<?php echo base_url();?>assets/js/script.js"></script>

<script>
$(document).ready(function(){
  $('.openMenu').click(function(){
    var href = $(this).data('href');
    var offcanvasEl = document.querySelector('.browse-sidebar-offcanvas.show, .browse-sidebar-offcanvas');
    if (offcanvasEl && offcanvasEl.classList.contains('show')) {
      var instance = bootstrap.Offcanvas.getInstance(offcanvasEl);
      if (instance) { instance.hide(); }
    }
    window.location.href= href;
  });
  $('.courseSelected').click(function(){
    var href = $(this).data('target');
    console.log(href);
    window.location.href= href;
  });
  $('.searchCourse').keyup(function(){
    var search = $(this).val();
    $.post('<?php echo base_url();?>courses/searchCourseAjax',{"text":search},function(data,status){
      $('.searchCourseDisplay').html(data).show();
    });
  });
  $('.searchCourse2').keyup(function(){
    var search = $(this).val();
  if (search.length < 2) {
      $('.searchCourseDisplay').hide().empty();
      return;
    }
    var category = '<?php echo isset($_GET['category']) ? esc((string) $_GET['category'], 'js') : ''; ?>';
    if (category) {
      $.post('<?php echo base_url();?>Home/searchCourseByCategoryAjax',{"category":category,"text":search},function(data,status){
        $('.searchCourseDisplay').html(data).show();
      });
    } else {
      $.post('<?php echo base_url();?>home/searchCourseAjax',{"text":search},function(data,status){
        $('.searchCourseDisplay').html(data).show();
      });
    }
  });

Holder.addTheme("bright", {
  bg: "red", fg: "gray", size: 12
});
 $('.QuizReadyConfirmation').click(function(){
    var QuizType = $(this).data('quiztype');
    var selectLevel = $('.selectLevel').val();
    var course = $('#courseSelected').val();
    var no_of_questions = $('.no_of_questions').val();
    var redirectLink ="<?php echo base_url();?>start-quiz/?level=" + selectLevel +'&course=' + course + '&QuizType=' + QuizType+'&noOfQuestions=' + no_of_questions;
    $('.confirmQuizLink').attr('href',redirectLink);
    var modalEl = document.getElementById('startQuizPop');
    if (modalEl) { new bootstrap.Modal(modalEl).show(); }
 });
});


</script>
<script src="<?php echo base_url();?>assets/js/easytimer.min.js"></script>
<script>
window.Timer = window.Timer || (window.easytimer && window.easytimer.Timer);
</script>
<script>
var starts = 0;
var questionNo = 1;
function getQuizContinue() {
    var currentCount = '<?php echo session()->get('noOfQuestions');?>';
    var TimerClass = window.Timer || (window.easytimer && window.easytimer.Timer);
    if (!TimerClass) {
      console.error('Quiz timer script failed to load.');
      alert('Quiz timer could not start. Please refresh the page.');
      return;
    }
    var timer = new TimerClass();
    var questions_hidden = $('.questions_hidden').val();
    var answers_hidden   = $('.answers_hidden').val();
    var choosen_answer_option_id = $('.chooseAnswer:checked').val();
    if(questions_hidden && answers_hidden){
       var postData = {
         questions_hidden : questions_hidden,
         answers_hidden   : answers_hidden,
         choosen_answer_option_id : choosen_answer_option_id
       }
       $.post('<?php echo base_url();?>quiz/saveQuizEachQuestionAnswers',postData,function(data,status){
           console.log(data);
       });
    }
    $.post('<?php echo base_url();?>quiz/quizData',{"start" : starts,"questionNo":questionNo},function(data,status){
      $('.dynamicChanges').html(data).show();
      starts += 1;questionNo++;

      if(starts > currentCount){
        var remainingTime = $('.RemainingQuizTimer').html();
        var postData2 = {
          no_of_questions_attempted : starts - 1,
          time_started : "<?php echo function_exists('quizTime') ? (quizTime()['quiz_time'] ?? '10:00') : '10:00'; ?>",
          time_ended   :  remainingTime
        }
        $.post('<?php echo base_url();?>quiz/saveRemainingQuizTimer',postData2,function(data,status){
            console.log(data);
        });
        var html = '<h4>Quiz Completed Successfully</h4>'+
                   '<br>Your result will be saved to your quiz history<br>'+
                   'Thanks for using our platform<br>'+
                   '<a href="<?php echo base_url();?>quiz" class="btn btn-success">Try More Quiz</a><br>'+
                   '<h4>Your Rating & Quiz Experience Feedback Is Important For Us</h4><br>'+
                   '<span class="feedback_alert"><h5> 1 <input type="radio" class="feedback_rating" value="1" name="feedback_rating"/>  | 2 <input type="radio" class="feedback_rating" value="2" name="feedback_rating"/> | 3 <input type="radio" class="feedback_rating" value="3" name="feedback_rating"/> | 4 <input type="radio" class="feedback_rating" value="4" name="feedback_rating"/> | 5 <input type="radio" class="feedback_rating" value="5" name="feedback_rating"/></h5><br>'+
                   '<textarea class="form-control feedback_message"></textarea><br><button type="button" class="btn btn-success" onclick="send_feedback()">Send Feedback</button></span>';

        $('.dynamicChanges').html('<div class="alert alert-success">'+html+'</div>').show();
      }
      timer.addEventListener('secondsUpdated', function (e) {
          $('.RemainingQuizTimer').html(timer.getTimeValues().toString(['minutes','seconds']));
      });
      timer.addEventListener('targetAchieved', function (e) {
         var html = '<h4>Quiz Completed Successfully</h4><br>Your result will be saved to your quiz history<br>Thanks for using our platform<br><a href="<?php echo base_url();?>/quiz" class="btn btn-success">Try More Quiz</a>';
         $('.dynamicChanges').html('<div class="alert alert-success">'+html+'</div>').show();
         window.setTimeout(function(){
             window.location.href = "https://course2quiz.algobasket.com/welcome";
           }, 5000);
     });
      if(starts == 1){
        var totalInSeconds = "<?php echo function_exists('quizTime') ? (quizTime()['totalInSeconds'] ?? 600) : 600; ?>";
        timer.start({countdown: true, startValues: {seconds: parseInt(totalInSeconds)} ,target: {seconds: 0}});
        $('.RemainingQuizTimer').html(timer.getTimeValues().toString(['minutes','seconds']));
      }
    });
}
function stopTimer(timer){
  timer.stop();
}
</script>
</body>
</html>