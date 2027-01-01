<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use App\Models\ReportModel;

class Reports extends SecureController
{
    public function index()
    {
        if (! session()->get('adminId')) {
            redirect()->to(site_url('auth/login'))->send();
            exit;
        }
        $report = model(ReportModel::class);
        return $this->page([
            'page' => 'admin/dashboard',
            'userReports' => ['total_user' => $report->total_user()],
            'quizReports' => ['total_quiz' => $report->total_quiz()],
        ]);
    }
}