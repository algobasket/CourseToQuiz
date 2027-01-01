<?php

namespace App\Controllers;

use App\Models\CoursesModel;
use App\Models\CrudModel;
use App\Models\QuizModel;
use App\Models\ReportModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Home extends BaseController
{
    protected CoursesModel $coursesModel;
    protected QuizModel $quizModel;
    protected CrudModel $crudModel;
    protected ReportModel $reportModel;

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        helper(['url', 'form', 'subscription', 'common', 'quiz']);
        $this->coursesModel = model(CoursesModel::class);
        $this->quizModel = model(QuizModel::class);
        $this->crudModel = model(CrudModel::class);
        $this->reportModel = model(ReportModel::class);
    }

    public function index()
    {
        $courses = $this->coursesModel->trendingCoursesByCategory();

        return view('template/content', [
            'page' => 'landing',
            'load_landing_css' => true,
            'courses' => $courses,
            'total_course' => $this->reportModel->total_course(),
            'total_quiz' => $this->reportModel->total_quiz(),
            'total_member' => $this->reportModel->total_user(),
        ]);
    }

    public function browse_course()
    {
        if (@$_GET['category']) {
            $courses = $this->coursesModel->coursesByCategory(@$_GET['category']);
        } else {
            $courses = $this->coursesModel->trendingCoursesByCategory();
        }

        return view('template/content', [
            'page' => 'browse-course',
            'categories' => $this->crudModel->getAllRecord('category'),
            'courses' => $courses,
        ]);
    }

    public function show_course($slug = null)
    {
        $slug = $slug ?? $this->request->getUri()->getSegment(2);
        $course = [];
        if ($slug) {
            $course = $this->coursesModel->oneCourseFromName($slug);
        }
        if (@$_GET['action'] === 'fork' && $slug) {
            $this->quizModel->forkCourse($slug, session()->get('userId'));
            return redirect()->to(site_url('show-course/' . $slug));
        }

        return view('template/content', [
            'page' => 'show-course',
            'course' => $course,
            'isCourseForked' => $this->quizModel->isCourseForked($slug, session()->get('userId')),
            'courseSubscribers' => $this->quizModel->courseSubscribers($slug),
            'courseChapters' => $this->coursesModel->getCourseChapters($slug),
            'courseVideos' => $this->coursesModel->getCourseVideos($slug),
        ]);
    }

    public function browse_quiz()
    {
        if (@$_GET['category']) {
            $courses = $this->coursesModel->coursesByCategory(@$_GET['category']);
        } else {
            $courses = $this->coursesModel->trendingCoursesByCategory();
        }

        return view('template/content', [
            'page' => 'browse-quiz',
            'categories' => $this->crudModel->getAllRecord('category'),
            'courses' => $courses,
        ]);
    }

    public function test()
    {
        return view('test');
    }

    public function membership_plan()
    {
        if (array_key_exists('payment', $_GET)) {
            if (session()->get('userId')) {
                if (hasSubscription(session()->get('userId'), $_GET['planID']) === true) {
                    session()->setFlashdata('alert', "<div class='alert alert-success'>You already has this membership active</div>");
                    return redirect()->to(site_url('membership-plan'));
                }
            } else {
                session()->set('redirectAfterLogin', base_url('membership-plan'));
                return redirect()->to(site_url('auth/login'));
            }
        }

        return view('template/content', [
            'page' => 'membership-plan',
            'membership_plans' => $this->crudModel->getAllRecord('subscription_plans'),
        ]);
    }

    public function searchCourseByCategoryAjax()
    {
        $out = $this->coursesModel->searchCourseByCategoryAjax(
            $this->request->getPost('category'),
            $this->request->getPost('text')
        );
        if (is_array($out)) {
            foreach ($out as $r) {
                echo '<a href="' . base_url('browse-course/?course=' . $r['course_name']) . '"><li class="list-group-item courseSelected">' . esc($r['course_title']) . '</li></a>';
            }
        } else {
            echo '<li class="list-group-item">No Course Found</li>';
        }
    }

    public function show_quiz($slug = null)
    {
        $slug = $slug ?? $this->request->getUri()->getSegment(2);
        $course = [];
        if ($slug) {
            $course = $this->coursesModel->oneCourseFromName($slug);
        }
        if ($slug && $course === []) {
            session()->setFlashdata('alert', '<div class="alert alert-warning">Course not found.</div>');
            return redirect()->to(site_url('browse-quiz'));
        }
        $data['total_questions'] = $this->quizModel->total_questions($slug);
        $data['total_questions_level'] = $this->quizModel->updateNoOfQuestionWithLevels('easy', $slug);

        return view('template/content', array_merge([
            'page' => 'show-quiz',
            'course' => $course,
        ], $data));
    }

    public function updateNoOfQuestionWithLevels()
    {
        $count = $this->quizModel->updateNoOfQuestionWithLevels(
            $this->request->getPost('selectLevel'),
            $this->request->getPost('coursename')
        );
        if ($count > 0) {
            echo '<option selected="true" disabled="disabled">No Of Questions</option>';
            for ($i = 1; $i <= $count; $i++) {
                echo '<option value="' . $i . '">' . $i . '</option>';
            }
        } else {
            echo 0;
        }
    }

    public function postFeedback()
    {
        $this->quizModel->postFeedback(
            $this->request->getPost('courseName'),
            session()->get('userId'),
            $this->request->getPost('rating'),
            $this->request->getPost('comment')
        );
    }

    public function start_quiz()
    {
        if (! session()->get('userId')) {
            session()->set('redirectAfterLogin', base_url('start-quiz/?' . $_SERVER['QUERY_STRING']));
            return redirect()->to(site_url('auth/login'));
        }
        $courseSlug = $this->request->getGet('course');
        $level = $this->request->getGet('level');
        $quizType = $this->request->getGet('QuizType');
        $noOfQuestions = $this->request->getGet('noOfQuestions');
        if (! $courseSlug || ! $level || $quizType === null || $quizType === '' || ! $noOfQuestions) {
            session()->setFlashdata('alert', '<div class="alert alert-warning">Choose a course, level, and number of questions before starting a quiz.</div>');
            return redirect()->to(site_url('browse-quiz'));
        }
        if ($this->quizModel->getCourseIdFromCourseName($courseSlug) === null) {
            session()->setFlashdata('alert', '<div class="alert alert-danger">Course not found.</div>');
            return redirect()->to(site_url('browse-quiz'));
        }
        session()->remove('redirectAfterLogin');
        $quiz_session_id = md5(rand(1, 9999) . time());
        $quizData = [
            'quiz_session_id' => $quiz_session_id,
            'level' => $level,
            'course' => $courseSlug,
            'quizType' => $quizType,
            'noOfQuestions' => $noOfQuestions,
        ];
        session()->set($quizData);
        $this->crudModel->create('quiz', [
            'quiz_session_id' => $quiz_session_id,
            'quiz_title' => 'quiz started',
            'quiz_name' => 'quiz-started',
            'user_id' => session()->get('userId'),
            'course_id' => $this->quizModel->getCourseIdFromCourseName($courseSlug),
            'jsonData' => json_encode($quizData, true),
            'created' => date('d-m-Y h:i:s'),
            'updated' => date('d-m-Y h:i:s'),
            'status' => 1,
        ]);
        $quizTime = quizTime();

        return view('template/content', [
            'page' => 'start-quiz',
            'quizData' => $quizData,
            'quizDuration' => $quizTime['quiz_time'] ?? '10:00',
            'totalQuestions' => $noOfQuestions,
        ]);
    }

    public function take_quiz()
    {
        return redirect()->to(site_url('browse-quiz'));
    }

    public function license()
    {
        return view('template/content', ['page' => 'site', 'section' => 'license']);
    }

    public function subscription()
    {
        return view('template/content', ['page' => 'site', 'section' => 'subscription']);
    }

    public function legal_notice()
    {
        return view('template/content', ['page' => 'site', 'section' => 'legal_notice']);
    }

    public function privacy_policy()
    {
        return view('template/content', ['page' => 'site', 'section' => 'privacy_policy']);
    }

    public function about()
    {
        return view('template/content', ['page' => 'site', 'section' => 'about']);
    }

    public function contact()
    {
        return view('template/content', ['page' => 'site', 'section' => 'contact']);
    }

    public function faq()
    {
        return view('template/content', ['page' => 'site', 'section' => 'faq']);
    }
}