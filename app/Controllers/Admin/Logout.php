<?php

namespace App\Controllers\Admin;

use App\Controllers\BaseController;

class Logout extends BaseController
{
    public function index()
    {
        session()->destroy();
        return redirect()->to(site_url('auth/login'));
    }
}