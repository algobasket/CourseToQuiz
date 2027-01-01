<?php

namespace App\Models;

use CodeIgniter\Model;

class QuizModel extends Model
{
    protected $DBGroup = 'default';


   // Get User Info
    function getAllQuiz(){
       $q = $this->db->table('quiz')->select('quiz.*, course.course_title, course.course_name')
                     ->join('course','course.id = quiz.course_id','left')
                     ->get();
     return $q->getResultArray();
    }

    function oneQuiz($id){
      $q = $this->db->table('quiz')->select('quiz.*,course.course_title')
                    ->join('course','course.id = quiz.course_id','left')
                    ->where('quiz.id',$id)
                    ->get();
    return $q->getResultArray();
    }

    function forkCourse($courseName,$userId){
       $courseId = $this->getCourseIdFromCourseName($courseName);
       if ($courseId === null) {
           return;
       }
       $query = $this->db->table('user_course')->where('course_id',$courseId)->get();
       if($query->getNumRows() == 0){
          $this->db->table('user_course')->insert([
            'user_id'   => $userId,
            'course_id' => $courseId,
            'created'   => date('d-m-Y h:i:s'),
            'updated'   => date('d-m-Y h:i:s'),
            'status'    => 1,
          ]);
       }
    }

    function isCourseForked($courseName,$userId){
      $courseId = $this->getCourseIdFromCourseName($courseName);
      if ($courseId === null) {
          return false;
      }
      $query = $this->db->table('user_course')->where(['course_id' => $courseId,'user_id' => $userId])->get();
      if($query->getNumRows() == 1){
        return true;
      }
    }

    function courseSubscribers($courseName){
      $courseId = $this->getCourseIdFromCourseName($courseName);
      if ($courseId === null) {
          return 0;
      }
      $query = $this->db->table('user_course')->where('course_id',$courseId)->get();
      return $query->getNumRows();
    }

   function getCourseIdFromCourseName($courseName)
   {
      if ($courseName === null || $courseName === '') {
          return null;
      }
      $row = $this->db->query('SELECT id FROM course WHERE course_name = ?', [$courseName])->getRowArray();

      return $row['id'] ?? null;
   }

    /**
     * @return list<array<string, mixed>>
     */
    private function questionsForQuizAttempt(int $course_id, string $level, $quizType, int $start): array
    {
        $typeFilter = (int) $quizType;

        $builder = $this->db->table('questions')->select('questions.*')
            ->where([
                'questions.course_id' => $course_id,
                'questions.level' => $level,
                'questions.status' => 1,
                'real_or_test' => $typeFilter,
            ])
            ->limit(1, $start);

        $questionData = $builder->get()->getResultArray();

        if ($questionData === [] && $typeFilter === 0) {
            $questionData = $this->db->table('questions')->select('questions.*')
                ->where([
                    'questions.course_id' => $course_id,
                    'questions.level' => $level,
                    'questions.status' => 1,
                    'real_or_test' => 1,
                ])
                ->limit(1, $start)
                ->get()
                ->getResultArray();
        }

        return $questionData;
    }

    function getQuizData($start){
       $course   = session()->get('course');
       $level    = session()->get('level');
       $quizType = session()->get('quizType');
       $course_id = $this->getCourseIdFromCourseName($course);
       if ($course_id === null) {
           return ['questions' => [], 'answers' => []];
       }

       $questionData = $this->questionsForQuizAttempt($course_id, $level, $quizType, $start);

      if ($questionData === []) {
          return ['questions' => [], 'answers' => []];
      }

      $question_id = (int) $questionData[0]['id'];

      $query2 = $this->db->table('options')->select('options.*')
                         ->where(['is_answer' => 1,'question_id' => $question_id,'status' => 1])
                         ->get();
     $correctAnswerData = $query2->getResultArray();
      // Get Random Data
      $query3 = $this->db->table('options')->select('options.*')
                         ->where(['status' => 1])
                         ->orderBy('RAND()')
                         ->limit(3)
                         ->get();
      $randomAnswerData = $query3->getResultArray();
      $totalAnswerData = array_merge($randomAnswerData,$correctAnswerData);
      //shuffle($totalAnswerData);
      return array('questions' => $questionData ,'answers' => $totalAnswerData);
    }

    function total_questions($courseName){
       $course_id = $this->getCourseIdFromCourseName($courseName);
       if ($course_id === null) {
           return 0;
       }
       $query = $this->db->table('questions')->where('course_id',$course_id)->get();
       return $query->getNumRows();
    }

    function isCourseQuizAvailable($courseId){
      $query = $this->db->table('questions')->where('course_id',$courseId)->get();
      if($query->getNumRows() > 0){
        return true;
      }
    }

    /**
     * @return list<array<string, mixed>>
     */
    function courseQuestionPreview(string $courseName, int $limit = 6): array
    {
        $courseId = $this->getCourseIdFromCourseName($courseName);
        if ($courseId === null) {
            return [];
        }

        return $this->db->table('questions')
            ->select('question_title, level')
            ->where('course_id', $courseId)
            ->orderBy('id', 'ASC')
            ->limit($limit)
            ->get()
            ->getResultArray();
    }

    /**
     * @return list<string>
     */
    function courseQuestionLevels(string $courseName): array
    {
        $courseId = $this->getCourseIdFromCourseName($courseName);
        if ($courseId === null) {
            return [];
        }

        $rows = $this->db->table('questions')
            ->select('level')
            ->where('course_id', $courseId)
            ->groupBy('level')
            ->orderBy('level', 'ASC')
            ->get()
            ->getResultArray();

        $levels = [];
        foreach ($rows as $row) {
            $level = trim((string) ($row['level'] ?? ''));
            if ($level !== '') {
                $levels[] = $level;
            }
        }

        return $levels;
    }

    function isCorrectOption($optionId){
       $query = $this->db->table('options')->where(['id' => $optionId, 'is_answer' => 1])->get();
       if($query->getNumRows() == 1){
         return 1;
       }else{
         return 0;
       }
    }

    function quizHistory($userId){
        $data = [];
        $query = $this->db->query("select * from quiz where user_id = ?",array($userId));
        if($query->getNumRows() > 0){
           foreach($query->getResultArray() as $r){
               $quizDate              = $r['created'];
               $quiz_session_id       = $r['quiz_session_id'];
               $course_detail         = $this->getCourseFromId($r['course_id']);
               $totalQuestionSelected = $this->totalQuestionSelected($r['quiz_session_id']);
               $totalQuizTime         =  $r['time_started'];
               $timeTakenForQuiz      = $r['time_ended'];
               $questionAttempted     = $r['no_of_questions_attempted'];
               $correctAnswered       = $this->correctAnswered($r['quiz_session_id']);
               $wrongAnswered         = $this->wrongAnswered($r['quiz_session_id']);
               $scored                = round($this->scored($correctAnswered,$totalQuestionSelected),2);

               $data[] = [
                 'quizDate'              => $quizDate,
                 'quizSessionId'         => $quiz_session_id,
                 'course_detail'         => $course_detail,
                 'totalQuestionSelected' => $totalQuestionSelected,
                 'totalQuizTime'         => $totalQuizTime,
                 'timeTakenForQuiz'      => $timeTakenForQuiz,
                 'questionAttempted'     => $questionAttempted,
                 'correctAnswered'       => $correctAnswered,
                 'wrongAnswered'         => $wrongAnswered,
                 'scored'                => $scored
               ];
           }
           return $data;
        }

        return [];
    }

    function quizHistoryReport($userId,$quizSessionId){
        $query = $this->db->query("select * from quiz where user_id = ? AND quiz_session_id = ?",array($userId,$quizSessionId));
        if($query->getNumRows() > 0){
           foreach($query->getResultArray() as $r){
               $quizDate              = $r['created'];
               $quiz_session_id       = $r['quiz_session_id'];
               $course_detail         = $this->getCourseFromId($r['course_id']);
               $totalQuestionSelected = $this->totalQuestionSelected($r['quiz_session_id']);
               $totalQuizTime         =  $r['time_started'];
               $timeTakenForQuiz      = $r['time_ended'];
               $questionAttempted     = $r['no_of_questions_attempted'];
               $correctAnswered       = $this->correctAnswered($r['quiz_session_id']);
               $wrongAnswered         = $this->wrongAnswered($r['quiz_session_id']);
               $scored                = round($this->scored($correctAnswered,$totalQuestionSelected),2);
               $questionsAnswers      = $this->questionsAnswersFromSessionId($quiz_session_id);

               $data[] = [
                 'quizDate'              => $quizDate,
                 'quizSessionId'         => $quiz_session_id,
                 'course_detail'         => $course_detail,
                 'totalQuestionSelected' => $totalQuestionSelected,
                 'totalQuizTime'         => $totalQuizTime,
                 'timeTakenForQuiz'      => $timeTakenForQuiz,
                 'questionAttempted'     => $questionAttempted,
                 'correctAnswered'       => $correctAnswered,
                 'wrongAnswered'         => $wrongAnswered,
                 'scored'                => $scored,
                 'questionsAnswers'      => $questionsAnswers
               ];
           }
           return $data;
        }

        return [];
    }

    function questionsAnswersFromSessionId($sessionId){
      $query = $this->db->table('user_answers')
                        ->select('question_json,answer_json')
                        ->where('quiz_session_id',$sessionId)
                        ->get();
      return $query->getResultArray();
    }

    function scored($correctAnswered, $totalQuestionSelected)
    {
        if (empty($totalQuestionSelected)) {
            return 0;
        }

        return $correctAnswered / $totalQuestionSelected * 100;
    }

    function totalQuestionSelected($quiz_session_id){
      $query = $this->db->table('user_answers')->where('quiz_session_id',$quiz_session_id)->get();
      return $query->getNumRows();
    }

    function correctAnswered($quiz_session_id){
      $query = $this->db->table('user_answers')
                        ->where(['quiz_session_id' => $quiz_session_id,'is_correct' => 1])
                        ->get();
      return $query->getNumRows();
    }

    function wrongAnswered($quiz_session_id){
      $query = $this->db->table('user_answers')
                        ->where(['quiz_session_id' => $quiz_session_id,'is_correct' => 0])
                        ->get();
      return $query->getNumRows();
    }

    function getCourseFromId($courseId){
      $query = $this->db->table('course')->where('id',$courseId)->get();
      return $query->getResultArray();
    }

    function total_quiz_score()
    {
        $userId = session()->get('userId');
        $query = $this->db->query('SELECT * FROM quiz WHERE user_id = ?', [$userId]);
        if ($query->getNumRows() === 0) {
            return 0;
        }
        $scored = [];
        foreach ($query->getResultArray() as $r) {
            $totalQuestionSelected = $this->totalQuestionSelected($r['quiz_session_id']);
            $correctAnswered = $this->correctAnswered($r['quiz_session_id']);
            $scored[] = round($this->scored($correctAnswered, $totalQuestionSelected), 2);
        }

        return $scored ? array_sum($scored) / count($scored) : 0;
    }

    function updateNoOfQuestionWithLevels($level,$coursename){
      $courseid = $this->getCourseIdFromCourseName($coursename);
      if ($courseid === null) {
          return 0;
      }
      $q = $this->db->table('questions')
                    ->where(['course_id' => $courseid,'level' => $level])
                    ->get();
      //echo $this->db->last_query();
      return $q->getNumRows();
    }

    function postFeedback($course,$userid,$rating,$comment){
       $this->db->table('feedback_rating')->insert([
         'course_id' => $this->getCourseIdFromCourseName($course),
         'user_id' =>$userid,
         'rating' => $rating,
         'comment' => $comment
       ]);
       return true;
    }

    function courseRating($courseid){
      $query = $this->db->table('feedback_rating')->where('course_id',$courseid)->get();
      //echo $this->db->last_query();
      $countUsers = $query->getNumRows();
      if($countUsers > 0){
        foreach($query->getResultArray() as $r){
           $totrates[] = $r['rating'];
         };
         $totrates = @array_sum($totrates);
         $rating = 5 * $totrates/($countUsers * 5);
         $return = [
           'count' => $countUsers ? $countUsers : 0,
           'rating' => $rating ? round($rating,1) : 0
         ];
      }else{
        $return = [
          'count' =>  0,
          'rating' => 0
        ];
      }
       return $return;
    }

    function deleteUserQuizData($quiz_session_id){
      $this->db->table('quiz')->where('quiz_session_id',$quiz_session_id)->delete();
      $this->db->table('user_answers')->where('quiz_session_id',$quiz_session_id)->delete();
    }

    function saveUserQuizData(){

    }
}
