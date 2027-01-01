<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Payment extends SecureController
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
        return $this->page([
            'section' => 'list',
            'page' => 'admin/payment',
            'list' => $this->paymentRows(),
        ]);
    }

    public function view($id = null)
    {
        $id = $id ?? $this->adminSegment(4);

        return $this->page([
            'section' => 'view',
            'page' => 'admin/payment',
            'one' => $this->paymentRows($id),
        ]);
    }

    public function edit($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        if ($this->request->getPost('edit')) {
            $this->update('payment', ['id' => $id], [
                'user_id' => $this->request->getPost('user_id'),
                'amount' => $this->request->getPost('amount'),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Payment updated</div>');
            return redirect()->to(site_url('admin/payment'));
        }

        return $this->page([
            'section' => 'edit',
            'page' => 'admin/payment',
            'one' => $this->paymentRows($id),
            'user' => $this->userModel->getUserDetailOptions(),
            'status' => $this->allNoJoin('status'),
        ]);
    }

    public function delete($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        $this->remove('payment', ['id' => $id]);
        session()->setFlashdata('alert', '<div class="alert alert-danger">Payment removed</div>');
        return redirect()->to(site_url('admin/payment'));
    }

    private function paymentRows(?string $id = null): array
    {
        $builder = \Config\Database::connect()->table('payment')
            ->select('payment.*, CONCAT(userDetail.first_name, " ", userDetail.last_name) as fullName, status.status_name')
            ->join('userDetail', 'userDetail.user_id = payment.user_id', 'left')
            ->join('status', 'status.id = payment.status', 'left');
        if ($id !== null && $id !== '') {
            $builder->where('payment.id', $id);
        }

        return $builder->get()->getResultArray() ?: [];
    }
}
