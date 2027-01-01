<?php

namespace App\Controllers;

use App\Models\CoursesModel;
use App\Models\ReportModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Courses extends SecureController
{
    protected CoursesModel $coursesModel;
    protected ReportModel $reportModel;
    protected array $common = [];

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        helper('common');
        $this->coursesModel = model(CoursesModel::class);
        $this->reportModel = model(ReportModel::class);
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
        return $this->page(array_merge(['page' => 'course'], $this->common, $data));
    }

    public function search($courseName = null)
    {
        $courseName = $courseName ?? $this->request->getUri()->getSegment(3);
        if ($courseName === null || $courseName === '') {
            return redirect()->to(site_url('courses'));
        }
        $output = $this->coursesModel->oneCourseFromName($courseName);

        return $this->page(array_merge([
            'page' => 'course-detail',
            'data' => $output,
        ], $this->common));
    }

    public function searchCourseAjax()
    {
        $out = $this->coursesModel->searchCourse($this->request->getPost('text'));
        if (is_array($out)) {
            foreach ($out as $r) {
                echo '<a href="' . base_url('courses/search/' . $r['course_name']) . '"><li class="list-group-item courseSelected" data-target="' . base_url('courses/search/' . $r['course_name']) . '">' . esc($r['course_title']) . '</li></a>';
            }
        } else {
            echo '<li class="list-group-item">No Course Found</li>';
        }
    }
}