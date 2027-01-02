<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Category extends SecureController
{
    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        if (! session()->get('adminId')) {
            redirect()->to(site_url('auth/login'))->send();
            exit;
        }
        helper('common');
    }

    public function index()
    {
        return $this->page([
            'section' => 'list',
            'page' => 'admin/category',
            'list' => $this->all('category'),
        ]);
    }

    public function update_category($id = null)
    {
        $id = $id ?? $this->request->getUri()->getSegment(4);
        if ($this->request->getPost('update')) {
            $this->update('category', ['id' => $id], [
                'category_title' => $this->request->getPost('title'),
                'category_name' => $this->request->getPost('name'),
                'parent_id' => $this->request->getPost('parent_id'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
                'trending' => $this->request->getPost('trending') ? 1 : 0,
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Category Updated</div>');
        }

        return $this->page([
            'section' => 'update',
            'page' => 'admin/category',
            'one' => $this->one('category', ['id' => $id]),
            'list' => $this->all('category'),
        ]);
    }

    public function create_category()
    {
        if ($this->request->getPost('create')) {
            $this->create('category', [
                'category_title' => $this->request->getPost('title'),
                'category_name' => $this->request->getPost('name'),
                'parent_id' => $this->request->getPost('parent_id'),
                'created' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
                'trending' => $this->request->getPost('trending') ? 1 : 0,
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Category Created</div>');
            return redirect()->to(site_url('admin/category'));
        }

        return $this->page([
            'section' => 'create',
            'page' => 'admin/category',
            'list' => $this->all('category'),
        ]);
    }

    public function delete($id = null)
    {
        $id = $id ?? $this->request->getUri()->getSegment(4);
        $this->remove('category', ['id' => $id]);
        return redirect()->to(site_url('admin/category'));
    }
}