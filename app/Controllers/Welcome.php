<?php

namespace App\Controllers;

use App\Models\AuthModel;
use App\Models\CoursesModel;
use App\Models\QuizModel;
use App\Models\ReportModel;
use App\Models\WelcomeModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Welcome extends SecureController
{
    protected WelcomeModel $welcomeModel;
    protected ReportModel $reportModel;
    protected AuthModel $authModel;
    protected CoursesModel $coursesModel;
    protected QuizModel $quizModel;
    protected array $common = [];

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        helper('common');
        $this->welcomeModel = model(WelcomeModel::class);
        $this->reportModel = model(ReportModel::class);
        $this->authModel = model(AuthModel::class);
        $this->coursesModel = model(CoursesModel::class);
        $this->quizModel = model(QuizModel::class);
        $this->common = [
            'reports' => [
                'total_course' => $this->reportModel->total_course(),
                'total_quiz' => $this->reportModel->total_questions(),
                'quiz_taken' => $this->reportModel->quiz_taken(),
                'course_taken' => $this->reportModel->course_taken(),
                'total_quiz_score' => $this->quizModel->total_quiz_score(),
            ],
        ];
    }

    public function index()
    {
        return $this->page(array_merge(['page' => 'welcome'], $this->common));
    }

    public function myAccount()
    {
        return $this->page([
            'page' => 'account',
            'section' => 'myAccount',
            'profile' => $this->userModel->getUserInfo(session()->get('userId')),
        ]);
    }

    public function myProfile()
    {
        if ($this->request->getPost('profileSubmit')) {
            $this->update('user', ['id' => session()->get('userId')], [
                'username' => $this->request->getPost('username'),
                'email' => $this->request->getPost('email'),
            ]);
            $this->update('userDetail', ['user_id' => session()->get('userId')], [
                'first_name' => $this->request->getPost('first_name'),
                'last_name' => $this->request->getPost('last_name'),
                'phone_number' => $this->request->getPost('phone_number'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Profile Updated !</div>');
            return redirect()->to(site_url('welcome/myProfile'));
        }

        return $this->page([
            'page' => 'account',
            'section' => 'myProfile',
            'profile' => $this->userModel->getUserInfo(session()->get('userId')),
        ]);
    }

    public function myQuiz()
    {
        $data['quizHistory'] = $this->quizModel->quizHistory(session()->get('userId'));
        return $this->page(array_merge([
            'page' => 'quiz-taken',
            'section' => 'quizTakenList',
        ], $this->common, $data));
    }

    public function quizHistoryReport($quizSessionId = null)
    {
        $quizSessionId = $quizSessionId ?? $this->request->getUri()->getSegment(2);
        if (@$_GET['action'] === 'delete') {
            $this->quizModel->deleteUserQuizData($quizSessionId);
            session()->setFlashdata('alert', '<div class="alert alert-danger">Quiz Deleted !</div>');
            return redirect()->to(site_url('my-quiz'));
        }
        $data['quizHistoryReport'] = $this->quizModel->quizHistoryReport(session()->get('userId'), $quizSessionId) ?? [];
        if ($data['quizHistoryReport'] === []) {
            session()->setFlashdata('alert', '<div class="alert alert-warning">Quiz session not found.</div>');
            return redirect()->to(site_url('my-quiz'));
        }
        return $this->page(array_merge([
            'page' => 'quiz-taken',
            'section' => 'quizHistoryReport',
        ], $this->common, $data));
    }

    public function myCourse()
    {
        $data['courses'] = $this->coursesModel->userCourse(session()->get('userId'));
        return $this->page(array_merge(['page' => 'course-taken'], $this->common, $data));
    }

    public function myExam()
    {
        return $this->page(array_merge(['page' => 'exam-taken'], $this->common));
    }

    public function myBookmark()
    {
        return $this->page(array_merge(['page' => 'bookmark'], $this->common));
    }

    public function myCertification()
    {
        return $this->page(array_merge(['page' => 'certification'], $this->common));
    }

    public function setting()
    {
        if ($this->request->getPost('changeUserSetting')) {
            $data['setting'] = json_encode([
                'notification' => ($this->request->getPost('notification') === 'on') ? 1 : 0,
                'mobNotification' => ($this->request->getPost('mobNotification') === 'on') ? 1 : 0,
                'userQuizPublic' => ($this->request->getPost('userQuizPublic') === 'on') ? 1 : 0,
                'deactivateAccount' => ($this->request->getPost('deactivateAccount') === 'on') ? 1 : 0,
            ], true);
            $this->update('userDetail', ['user_id' => session()->get('userId')], $data);
            session()->setFlashdata('alert', '<div class="alert alert-success">Setting Updated !</div>');
            return redirect()->to(site_url('welcome/setting'));
        }
        return $this->page([
            'page' => 'account',
            'section' => 'setting',
            'setting' => $this->userModel->userSetting(session()->get('userId')),
        ]);
    }
}