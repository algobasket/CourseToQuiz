<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use App\Models\SubscriptionModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Subscription extends SecureController
{
    use AdminTrait;

    protected SubscriptionModel $subscriptionModel;

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        $this->ensureAdmin();
        helper('common');
        $this->subscriptionModel = model(SubscriptionModel::class);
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

    public function paid_subscribers()
    {
        return $this->page([
            'section' => 'list',
            'page' => 'admin/paid_subscribers',
            'list' => $this->subscriptionModel->paid_subscribers(),
        ]);
    }

    public function paid_subscribers_create()
    {
        if ($this->request->getPost('create')) {
            $validUpto = $this->request->getPost('valid_upto')
                ?: date('Y-m-d', strtotime('+1 year'));
            $this->create('subscription', [
                'user_id' => $this->request->getPost('user'),
                'plan_id' => $this->request->getPost('plan'),
                'valid_upto' => $validUpto,
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Membership Added</div>');
            return redirect()->to(site_url('admin/subscription/paid_subscribers'));
        }

        return $this->page([
            'section' => 'create',
            'page' => 'admin/paid_subscribers',
            'user' => $this->userModel->getUserDetailOptions(),
            'plan' => $this->all('subscription_plans'),
            'status' => $this->allNoJoin('status'),
        ]);
    }

    public function paid_subscribers_update($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        if ($this->request->getPost('update')) {
            $this->update('subscription', ['id' => $id], [
                'user_id' => $this->request->getPost('user'),
                'plan_id' => $this->request->getPost('plan'),
                'valid_upto' => $this->request->getPost('valid_upto'),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Membership updated</div>');
            return redirect()->to(site_url('admin/subscription/paid_subscribers'));
        }

        return $this->page([
            'section' => 'update',
            'page' => 'admin/paid_subscribers',
            'one' => $this->one('subscription', ['id' => $id]),
            'user' => $this->userModel->getUserDetailOptions(),
            'plan' => $this->all('subscription_plans'),
            'status' => $this->allNoJoin('status'),
        ]);
    }

    public function paid_subscribers_delete($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        $this->remove('subscription', ['id' => $id]);
        session()->setFlashdata('alert', '<div class="alert alert-danger">Membership removed</div>');
        return redirect()->to(site_url('admin/subscription/paid_subscribers'));
    }
}