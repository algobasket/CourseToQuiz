<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */
$routes->setDefaultNamespace('App\Controllers');
$routes->setDefaultController('Home');
$routes->setDefaultMethod('index');
$routes->setTranslateURIDashes(false);
$routes->set404Override();
$routes->setAutoRoute(false);

$routes->get('/', 'Home::index');
$routes->get('sign-out', 'Auth::signout');
$routes->get('auth/login', 'Auth::login');
$routes->post('auth/login', 'Auth::login');
$routes->get('auth/register', 'Auth::register');
$routes->post('auth/register', 'Auth::register');
$routes->match(['GET', 'POST'], 'auth/forgot', 'Auth::forgot');
$routes->match(['GET', 'POST'], 'auth/newPassword/(:segment)/(:segment)', 'Auth::newPassword/$1/$2');
$routes->get('auth/facebook', 'Auth::facebook');
$routes->get('auth/facebookCallback', 'Auth::facebookCallback');
$routes->get('auth/google', 'Auth::google');
$routes->get('auth/googleCallback', 'Auth::googleCallback');

$routes->get('welcome', 'Welcome::index');
$routes->get('my-quiz', 'Welcome::myQuiz');
$routes->get('my-course', 'Welcome::myCourse');
$routes->get('my-bookmark', 'Welcome::myBookmark');
$routes->get('my-exam', 'Welcome::myExam');
$routes->get('my-certification', 'Welcome::myCertification');
$routes->get('quiz-history-report/(:segment)', 'Welcome::quizHistoryReport/$1');
$routes->match(['GET', 'POST'], 'welcome/(:segment)', 'Welcome::$1');

$routes->get('browse-course', 'Home::browse_course');
$routes->get('browse-quiz', 'Home::browse_quiz');
$routes->get('show-course/(:segment)', 'Home::show_course/$1');
$routes->get('show-quiz/(:segment)', 'Home::show_quiz/$1');
$routes->get('take-quiz', 'Home::take_quiz');
$routes->get('start-quiz', 'Home::start_quiz');
$routes->get('membership-plan', 'Home::membership_plan');
$routes->post('Home/searchCourseByCategoryAjax', 'Home::searchCourseByCategoryAjax');
$routes->post('home/searchCourseByCategoryAjax', 'Home::searchCourseByCategoryAjax');
$routes->post('Home/searchCourseAjax', 'Home::searchCourseAjax');
$routes->post('home/searchCourseAjax', 'Home::searchCourseAjax');
$routes->post('home/updateNoOfQuestionWithLevels', 'Home::updateNoOfQuestionWithLevels');
$routes->post('Home/updateNoOfQuestionWithLevels', 'Home::updateNoOfQuestionWithLevels');

$routes->get('license', 'Home::license');
$routes->get('subscription', 'Home::subscription');
$routes->get('legal-notice', 'Home::legal_notice');
$routes->get('privacy-policy', 'Home::privacy_policy');
$routes->get('about', 'Home::about');
$routes->get('contact', 'Home::contact');
$routes->get('faq', 'Home::faq');

$routes->post('quiz/quizData', 'Quiz::quizData');
$routes->post('quiz/saveQuizEachQuestionAnswers', 'Quiz::saveQuizEachQuestionAnswers');
$routes->post('quiz/saveRemainingQuizTimer', 'Quiz::saveRemainingQuizTimer');
$routes->get('quiz', 'Quiz::index');
$routes->match(['GET', 'POST'], 'quiz/(:segment)', 'Quiz::$1');

$routes->get('courses', 'Courses::index');
$routes->get('courses/search/(:segment)', 'Courses::search/$1');
$routes->post('courses/searchCourseAjax', 'Courses::searchCourseAjax');
$routes->match(['GET', 'POST'], 'courses/(:segment)', 'Courses::$1');

$routes->get('logout', 'Logout::index');

$adminControllers = ['category', 'courses', 'quiz', 'question', 'answer', 'user', 'payment', 'subscription', 'setting', 'reports'];
$routes->group('admin', ['namespace' => 'App\Controllers\Admin'], static function ($routes) use ($adminControllers) {
    $routes->get('welcome', 'Welcome::index');
    $routes->get('logout', 'Logout::index');
    foreach ($adminControllers as $ctrl) {
        $class = ucfirst($ctrl);
        $routes->match(['GET', 'POST'], $ctrl, "$class::index");
        $routes->match(['GET', 'POST'], $ctrl . '/(:segment)', "$class::$1");
        $routes->match(['GET', 'POST'], $ctrl . '/(:segment)/(:segment)', "$class::$1/$2");
        $routes->match(['GET', 'POST'], $ctrl . '/(:segment)/(:segment)/(:segment)', "$class::$1/$2/$3");
        $routes->match(['GET', 'POST'], $ctrl . '/(:segment)/(:segment)/(:segment)/(:segment)', "$class::$1/$2/$3/$4");
    }
});