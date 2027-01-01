<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use App\Models\QuizModel;

class Quiz extends SecureController
{
    public function index()
    {
        $this->ensureAdmin();
        return $this->page([
            'section' => 'list',
            'page' => 'admin/quiz',
            'list' => model(QuizModel::class)->getAllQuiz(),
        ]);
    }

    private function ensureAdmin(): void
    {
        if (! session()->get('adminId')) {
            redirect()->to(site_url('auth/login'))->send();
            exit;
        }
    }
}