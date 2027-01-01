<?php
if( ! function_exists('quizTime')){
  function quizTime(){
    $time = model(\App\Models\SettingModel::class)->quizTime();
    return $time ?: ['quiz_time' => '10:00', 'totalInSeconds' => 600];
  }
}

if( ! function_exists('courseRating')){
  function courseRating($course_id){
    return model(\App\Models\QuizModel::class)->courseRating($course_id);
  }
}
 ?>
