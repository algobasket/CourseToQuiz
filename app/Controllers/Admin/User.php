<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class User extends SecureController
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
            'page' => 'admin/user',
            'list' => $this->userModel->getAllUserInfo(),
        ]);
    }

    public function create_user()
    {
        if ($this->request->getPost('create')) {
            $email = trim((string) $this->request->getPost('email'));
            $username = $this->request->getPost('username') ?: $email;
            $this->create('user', [
                'email' => $email,
                'password' => md5((string) $this->request->getPost('password')),
                'username' => $username,
                'rolename' => $this->request->getPost('rolename'),
                'created' => date('d-m-Y h:i:s'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => 1,
            ]);
            $userId = $this->lastInsertId();
            $this->create('userDetail', [
                'user_id' => $userId,
                'first_name' => $this->request->getPost('first_name'),
                'last_name' => $this->request->getPost('last_name'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">User Created</div>');
            return redirect()->to(site_url('admin/user'));
        }

        return $this->page([
            'section' => 'create',
            'page' => 'admin/user',
        ]);
    }

    public function update_user($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        if ($this->request->getPost('update')) {
            $userRow = [
                'email' => trim((string) $this->request->getPost('email')),
                'username' => $this->request->getPost('username'),
                'rolename' => $this->request->getPost('rolename'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => 1,
            ];
            $password = $this->request->getPost('password');
            if ($password !== null && $password !== '') {
                $userRow['password'] = md5((string) $password);
            }
            $this->update('user', ['id' => $id], $userRow);
            $this->update('userDetail', ['user_id' => $id], [
                'first_name' => $this->request->getPost('first_name'),
                'last_name' => $this->request->getPost('last_name'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">User Updated</div>');
            return redirect()->to(site_url('admin/user/update_user/' . $id));
        }

        return $this->page([
            'section' => 'update',
            'page' => 'admin/user',
            'one' => $this->userModel->getUserInfo($id),
            'status' => $this->allNoJoin('status'),
        ]);
    }

    public function delete($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        $this->remove('user', ['id' => $id]);
        session()->setFlashdata('alert', '<div class="alert alert-danger">User Deleted</div>');
        return redirect()->to(site_url('admin/user'));
    }
}