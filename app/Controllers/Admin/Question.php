<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use App\Models\QuestionAnswerModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Question extends SecureController
{
    use AdminTrait;

    protected QuestionAnswerModel $questionAnswerModel;

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        $this->ensureAdmin();
        helper('common');
        $this->questionAnswerModel = model(QuestionAnswerModel::class);
    }

    public function index()
    {
        return $this->page([
            'section' => 'list',
            'page' => 'admin/questions',
            'list' => $this->questionAnswerModel->getAllQuestion(),
        ]);
    }

    public function create_question()
    {
        $create = [
            'question_title' => $this->request->getPost('title'),
            'question_name' => str_replace(' ', '-', (string) $this->request->getPost('title')),
            'category_id' => $this->request->getPost('category_id'),
            'course_id' => $this->request->getPost('course_id'),
            'option_type' => $this->request->getPost('option_type'),
            'level' => $this->request->getPost('level'),
            'real_or_test' => $this->request->getPost('real_or_test'),
            'created' => date('d-m-Y h:i:s'),
            'updated' => date('d-m-Y h:i:s'),
            'status' => $this->request->getPost('status'),
        ];

        if ($this->request->getPost('create')) {
            $this->create('questions', $create);
            session()->setFlashdata('alert', '<div class="alert alert-success">Question Created</div>');
            return redirect()->to(site_url('admin/question'));
        }

        if ($this->request->getPost('create_answer')) {
            $this->create('questions', $create);
            $questionId = $this->lastInsertId();
            $this->create('options', [
                'question_id' => $questionId,
                'option_title' => $this->request->getPost('answer'),
                'option_name' => str_replace(' ', '-', (string) $this->request->getPost('answer')),
                'is_answer' => 1,
                'created' => date('d-m-Y h:i:s'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => 1,
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Question Created</div>');
            return redirect()->to(site_url('admin/question'));
        }

        return $this->page([
            'section' => 'create',
            'page' => 'admin/questions',
            'category' => $this->all('category'),
            'courses' => $this->all('course'),
        ]);
    }

    public function update_question($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        if ($this->request->getPost('update')) {
            $this->update('questions', ['id' => $id], [
                'question_title' => $this->request->getPost('title'),
                'question_name' => str_replace(' ', '-', (string) $this->request->getPost('title')),
                'category_id' => $this->request->getPost('category_id'),
                'course_id' => $this->request->getPost('course_id'),
                'option_type' => $this->request->getPost('option_type'),
                'level' => $this->request->getPost('level'),
                'real_or_test' => ($this->request->getPost('real_or_test') === 'on') ? 1 : 0,
                'updated' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Question Updated</div>');
            return redirect()->to(site_url('admin/question'));
        }

        return $this->page([
            'section' => 'update',
            'page' => 'admin/questions',
            'one' => $this->questionAnswerModel->getOneQuestion($id),
            'category' => $this->all('category'),
            'courses' => $this->all('course'),
        ]);
    }

    public function delete($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        $this->remove('questions', ['id' => $id]);
        session()->setFlashdata('alert', '<div class="alert alert-danger">Question Deleted</div>');
        return redirect()->to(site_url('admin/question'));
    }
}