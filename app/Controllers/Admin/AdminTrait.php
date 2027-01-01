<?php

namespace App\Controllers\Admin;

trait AdminTrait
{
    protected function ensureAdmin(): void
    {
        if (! session()->get('adminId')) {
            redirect()->to(site_url('auth/login'))->send();
            exit;
        }
    }

    protected function adminSegment(int $index): ?string
    {
        return $this->request->getUri()->getSegment($index) ?: null;
    }

    protected function lastInsertId(): int
    {
        return (int) \Config\Database::connect()->insertID();
    }
}