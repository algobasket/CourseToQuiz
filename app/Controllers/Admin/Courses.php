<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use App\Models\CoursesModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Courses extends SecureController
{
    protected CoursesModel $coursesModel;

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        if (! session()->get('adminId')) {
            redirect()->to(site_url('auth/login'))->send();
            exit;
        }
        helper('common');
        $this->coursesModel = model(CoursesModel::class);
    }

    public function index()
    {
        return $this->page([
            'section' => 'list',
            'page' => 'admin/courses',
            'list' => $this->coursesModel->getAllCourses(),
        ]);
    }

    public function create_course()
    {
        if ($this->request->getPost('create')) {
            $image_link = $this->request->getPost('image_link_external') ?: base_url('assets/img/course/linuxadmin_thumb.png');
            $this->create('course', [
                'course_title' => $this->request->getPost('title'),
                'course_name' => $this->request->getPost('name'),
                'category_id' => $this->request->getPost('category_id'),
                'image_link' => $image_link,
                'is_google_autoload' => 0,
                'created' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Course Created</div>');
            return redirect()->to(site_url('admin/courses'));
        }

        return $this->page([
            'section' => 'create',
            'page' => 'admin/courses',
            'list' => $this->all('category'),
        ]);
    }

    public function delete($id = null)
    {
        $id = $id ?? $this->request->getUri()->getSegment(4);
        $this->remove('course', ['id' => $id]);
        return redirect()->to(site_url('admin/courses'));
    }
}