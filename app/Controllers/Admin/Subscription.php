<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;

class Subscription extends SecureController
{
    public function index()
    {
        if (! session()->get('adminId')) {
            redirect()->to(site_url('auth/login'))->send();
            exit;
        }
        return $this->page([
            'section' => 'list',
            'page' => 'admin/plan',
            'list' => $this->all('subscription_plans'),
        ]);
    }
}