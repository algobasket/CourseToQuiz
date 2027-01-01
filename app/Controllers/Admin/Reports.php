<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use App\Models\ReportModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Reports extends SecureController
{
    protected ReportModel $reportModel;

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        if (! session()->get('adminId')) {
            redirect()->to(site_url('auth/login'))->send();
            exit;
        }
        $this->reportModel = model(ReportModel::class);
    }

    public function index()
    {
        $data['userReports'] = [
            'total_user' => $this->reportModel->total_user(),
            'blocked_user' => $this->reportModel->blocked_user(),
            'online_user' => $this->reportModel->online_user(),
        ];
        $data['quizReports'] = [
            'total_quiz' => $this->reportModel->total_quiz(),
            'total_questions' => $this->reportModel->total_questions(),
            'total_answers_given' => $this->reportModel->total_answers_given(),
        ];
        $data['courseReports'] = [
            'total_course' => $this->reportModel->total_course(),
            'total_course_subscribed' => $this->reportModel->total_course_subscribed(),
        ];
        $data['paymentReports'] = [
            'total_payment' => $this->reportModel->total_payment(),
            'pending_payment' => $this->reportModel->pending_payment(),
            'failed_payment' => $this->reportModel->failed_payment(),
        ];

        return $this->page(array_merge(['page' => 'admin/dashboard', 'section' => 'list'], $data));
    }
}