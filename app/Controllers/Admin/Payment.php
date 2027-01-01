<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use App\Models\SubscriptionModel;

class Payment extends SecureController
{
    public function index()
    {
        if (! session()->get('adminId')) {
            redirect()->to(site_url('auth/login'))->send();
            exit;
        }
        return $this->page([
            'section' => 'list',
            'page' => 'admin/payment',
            'list' => model(SubscriptionModel::class)->paid_subscribers(),
        ]);
    }
}