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
            'categories' => $this->crudModel->getAllRecord('category'),
            'total_course' => $this->reportModel->total_course(),
            'total_quiz' => $this->reportModel->total_questions(),
            'total_member' => $this->reportModel->total_user(),
        ]);
    }

    public function browse_course()
    {
        $search = trim((string) $this->request->getGet('q'));
        if ($search !== '') {
            $courses = $this->coursesModel->searchCourse($search);
        } elseif ($this->request->getGet('category')) {
            $courses = $this->coursesModel->coursesByCategory((string) $this->request->getGet('category'));
        } else {
            $courses = $this->coursesModel->trendingCoursesByCategory();
        }

        return view('template/content', [
            'page' => 'browse-course',
            'categories' => $this->crudModel->getAllRecord('category'),
            'courses' => $courses,
            'searchQuery' => $search,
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
            if (! session()->get('userId')) {
                session()->set('redirectAfterLogin', current_url(true));
                return redirect()->to(site_url('auth/login'));
            }
            $this->quizModel->forkCourse($slug, session()->get('userId'));
            return redirect()->to(site_url('show-course/' . $slug));
        }

        $courseId = isset($course[0]['id']) ? (int) $course[0]['id'] : 0;

        return view('template/content', [
            'page' => 'show-course',
            'course' => $course,
            'isCourseForked' => $this->quizModel->isCourseForked($slug, session()->get('userId')),
            'courseSubscribers' => $this->quizModel->courseSubscribers($slug),
            'courseChapters' => $this->coursesModel->getCourseChapters($slug),
            'courseVideos' => $this->coursesModel->getCourseVideos($slug),
            'courseQuestionCount' => $slug ? (int) $this->quizModel->total_questions($slug) : 0,
            'courseQuestionPreview' => $slug ? $this->quizModel->courseQuestionPreview($slug) : [],
            'courseQuestionLevels' => $slug ? $this->quizModel->courseQuestionLevels($slug) : [],
            'courseRating' => $courseId > 0 ? $this->quizModel->courseRating($courseId) : ['count' => 0, 'rating' => 0],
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
            $planId = $this->request->getGet('planID');
            if (! session()->get('userId')) {
                session()->set('redirectAfterLogin', current_url(true));
                return redirect()->to(site_url('auth/login'));
            }
            if ($planId && hasSubscription(session()->get('userId'), $planId) === true) {
                session()->setFlashdata('alert', "<div class='alert alert-success'>You already have this membership active.</div>");
                return redirect()->to(site_url('membership-plan'));
            }
            if ($planId) {
                session()->setFlashdata('alert', "<div class='alert alert-info'>You are signed in. Online checkout is not enabled on this site yet — review your plan below or continue with free practice quizzes while billing is set up.</div>");
            }
        }

        return view('template/content', [
            'page' => 'membership-plan',
            'membership_plans' => $this->crudModel->getAllRecord('subscription_plans'),
        ]);
    }

    public function searchCourseAjax()
    {
        $out = $this->coursesModel->searchCourse($this->request->getPost('text'));
        $this->echoBrowseSearchResults(is_array($out) ? $out : []);
    }

    public function searchCourseByCategoryAjax()
    {
        $out = $this->coursesModel->searchCourseByCategoryAjax(
            (string) $this->request->getPost('category'),
            (string) $this->request->getPost('text')
        );
        $this->echoBrowseSearchResults(is_array($out) ? $out : []);
    }

    /**
     * @param list<array<string, mixed>> $rows
     */
    private function echoBrowseSearchResults(array $rows): void
    {
        if ($rows === []) {
            echo '<span class="list-group-item text-muted">No courses found</span>';

            return;
        }
        foreach ($rows as $r) {
            $href = base_url('show-course/' . $r['course_name']);
            echo '<a href="' . esc($href, 'attr') . '" class="list-group-item list-group-item-action">'
                . esc($r['course_title']) . '</a>';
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
        $noOfQuestionsRaw = $this->request->getGet('noOfQuestions');
        $noOfQuestions = filter_var($noOfQuestionsRaw, FILTER_VALIDATE_INT);
        if (! $courseSlug || ! $level || $quizType === null || $quizType === '' || $noOfQuestions === false || $noOfQuestions < 1) {
            session()->setFlashdata('alert', '<div class="alert alert-warning">Choose a course, level, and a valid number of questions before starting a quiz.</div>');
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
        return view('template/content', ['page' => 'about']);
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