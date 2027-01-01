<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Subscription extends SecureController
{
    use AdminTrait;

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        $this->ensureAdmin();
        helper('common');
    }

    public function index()
    {
        return $this->plans();
    }

    public function plans()
    {
        return $this->page([
            'section' => 'list',
            'page' => 'admin/plan',
            'list' => $this->all('subscription_plans'),
        ]);
    }

    public function create_plan()
    {
        if ($this->request->getPost('create')) {
            $this->create('subscription_plans', [
                'plan_title' => $this->request->getPost('plan_title'),
                'plan_name' => str_replace(' ', '-', (string) $this->request->getPost('plan_title')),
                'json' => trim((string) $this->request->getPost('json')),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Plan created successful</div>');
            return redirect()->to(site_url('admin/subscription/plans'));
        }

        return $this->page([
            'section' => 'create',
            'page' => 'admin/plan',
        ]);
    }

    public function update_plan($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        if ($this->request->getPost('update')) {
            $this->update('subscription_plans', ['id' => $id], [
                'plan_title' => $this->request->getPost('plan_title'),
                'plan_name' => str_replace(' ', '-', (string) $this->request->getPost('plan_title')),
                'json' => trim((string) $this->request->getPost('json')),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Plan updated successful</div>');
            return redirect()->to(site_url('admin/subscription/plans'));
        }

        return $this->page([
            'section' => 'update',
            'page' => 'admin/plan',
            'one' => $this->one('subscription_plans', ['id' => $id]),
        ]);
    }

    public function delete_plan($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        $this->remove('subscription_plans', ['id' => $id]);
        session()->setFlashdata('alert', '<div class="alert alert-danger">Plan removed</div>');
        return redirect()->to(site_url('admin/subscription/plans'));
    }
}