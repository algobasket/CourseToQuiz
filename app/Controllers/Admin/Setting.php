<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Setting extends SecureController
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
        return $this->page(['section' => 'list', 'page' => 'admin/setting']);
    }

    public function payment(?string $section = null, ?string $id = null)
    {
        return $this->settingCrud('payment', 'admin/paymentSetting', 'gateway', 'admin/setting/payment', $section, $id);
    }

    public function quiz(?string $section = null, ?string $id = null)
    {
        return $this->settingCrud('quiz', 'admin/quizSetting', 'setting_name', 'admin/setting/quiz', $section, $id);
    }

    public function frontend(?string $section = null, ?string $id = null)
    {
        return $this->settingCrud('frontend', 'admin/frontendSetting', 'setting_name', 'admin/setting/frontend', $section, $id);
    }

    public function social(?string $section = null, ?string $id = null)
    {
        return $this->settingCrud('social', 'admin/socialSetting', 'setting_name', 'admin/setting/social', $section, $id);
    }

    public function maintainance(?string $section = null, ?string $id = null)
    {
        return $this->settingCrud(
            'maintainance',
            'admin/maintainanceSetting',
            'setting_name',
            'admin/setting/maintainance',
            $section,
            $id,
            true
        );
    }

    private function settingCrud(
        string $type,
        string $view,
        string $nameField,
        string $redirectBase,
        ?string $section,
        ?string $id,
        bool $exclusiveActive = false
    ) {
        $section = $section ?? 'list';
        if ($id === null && in_array($section, ['edit', 'view', 'delete'], true)) {
            $id = $this->adminSegment(5);
        }

        if ($section === 'delete' && $id) {
            $this->remove('setting', ['id' => $id]);
            session()->setFlashdata('alert', '<div class="alert alert-danger">Record deleted</div>');
            return redirect()->to(site_url($redirectBase));
        }

        if ($this->request->getPost('create')) {
            if ($exclusiveActive && (int) $this->request->getPost('status') === 1) {
                $this->update('setting', ['setting_type' => $type], ['status' => 2]);
            }
            $name = $nameField === 'gateway'
                ? $this->request->getPost('gateway')
                : $this->request->getPost('setting_name');
            $this->create('setting', [
                'setting_type' => $type,
                'setting_name' => $name,
                'json_data' => $this->request->getPost('json_data'),
                'created' => date('d-m-Y h:i:s'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Setting added</div>');
            return redirect()->to(site_url($redirectBase));
        }

        if ($this->request->getPost('edit') && $id) {
            if ($exclusiveActive && (int) $this->request->getPost('status') === 1) {
                $this->update('setting', ['setting_type' => $type], ['status' => 2]);
            }
            $name = $nameField === 'gateway'
                ? $this->request->getPost('gateway')
                : $this->request->getPost('setting_name');
            $this->update('setting', ['id' => $id], [
                'setting_type' => $type,
                'setting_name' => $name,
                'json_data' => $this->request->getPost('json_data'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Setting updated</div>');
            return redirect()->to(site_url($redirectBase));
        }

        $data = [];
        if ($section === 'list') {
            $data['list'] = $this->one('setting', ['setting_type' => $type]);
        }
        if ($section === 'edit' || $section === 'view') {
            $data['one'] = $id ? $this->one('setting', ['id' => $id]) : [];
        }
        if ($section === 'create') {
            $data['list'] = $data['list'] ?? [];
        }

        return $this->page(array_merge([
            'section' => $section,
            'page' => $view,
            'status' => $this->allNoJoin('status'),
        ], $data));
    }
}