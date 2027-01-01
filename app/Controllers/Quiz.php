<?php

namespace App\Controllers;

use App\Models\CoursesModel;
use App\Models\QuizModel;
use App\Models\ReportModel;
use App\Models\WelcomeModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Quiz extends SecureController
{
    protected WelcomeModel $welcomeModel;
    protected QuizModel $quizModel;
    protected ReportModel $reportModel;
    protected CoursesModel $coursesModel;
    protected array $common = [];

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        helper('common');
        $this->welcomeModel = model(WelcomeModel::class);
        $this->quizModel = model(QuizModel::class);
        $this->reportModel = model(ReportModel::class);
        $this->coursesModel = model(CoursesModel::class);
        $this->common = [
            'reports' => [
                'total_course' => $this->reportModel->total_course(),
                'total_quiz' => $this->reportModel->total_questions(),
                'quiz_taken' => $this->reportModel->quiz_taken(),
                'course_taken' => $this->reportModel->course_taken(),
            ],
        ];
    }

    public function index()
    {
        $data['courses'] = $this->coursesModel->trendingCoursesByCategory();
        return $this->page(array_merge(['page' => 'quiz'], $this->common, $data));
    }

    public function saveQuizEachQuestionAnswers()
    {
        $question_json = json_decode($this->request->getPost('questions_hidden'), true);
        $data = [
            'quiz_session_id' => session()->get('quiz_session_id'),
            'user_id' => session()->get('userId'),
            'question_id' => $question_json[0]['id'] ?? null,
            'option_id' => $this->request->getPost('choosen_answer_option_id'),
            'is_correct' => $this->quizModel->isCorrectOption($this->request->getPost('choosen_answer_option_id')),
            'question_json' => $this->request->getPost('questions_hidden'),
            'answer_json' => $this->request->getPost('answers_hidden'),
            'created' => date('d-m-Y h:i:s'),
            'updated' => date('d-m-Y h:i:s'),
            'status' => 1,
        ];
        $this->create('user_answers', $data);
    }

    public function saveRemainingQuizTimer()
    {
        $this->update('quiz', ['quiz_session_id' => session()->get('quiz_session_id')], [
            'no_of_questions_attempted' => $this->request->getPost('no_of_questions_attempted'),
            'time_started' => $this->request->getPost('time_started'),
            'time_ended' => $this->request->getPost('time_ended'),
        ]);
        return $this->response->setJSON(['ok' => true]);
    }

    public function quizData()
    {
        $data['getQuizData'] = $this->quizModel->getQuizData((int) $this->request->getPost('start'));
        $data['question_number'] = $this->request->getPost('questionNo');
        return view('ajax/generateDynamicQuizData', $data);
    }
}