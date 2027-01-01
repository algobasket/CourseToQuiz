<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use App\Models\QuestionAnswerModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Answer extends SecureController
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
            'page' => 'admin/answers',
            'list' => $this->questionAnswerModel->getAllAnswers(),
        ]);
    }

    public function create_answer()
    {
        if ($this->request->getPost('create_answer')) {
            $this->create('options', [
                'question_id' => $this->request->getPost('question_id'),
                'option_title' => $this->request->getPost('answer'),
                'option_name' => str_replace(' ', '-', (string) $this->request->getPost('answer')),
                'is_answer' => ($this->request->getPost('is_answer') === 'on') ? 1 : 0,
                'created' => date('d-m-Y h:i:s'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => 1,
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Answer Created</div>');
            return redirect()->to(site_url('admin/answer'));
        }

        return $this->page([
            'section' => 'create',
            'page' => 'admin/answers',
            'question' => $this->all('questions'),
            'category' => $this->all('category'),
            'courses' => $this->all('course'),
        ]);
    }

    public function update_answer($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        if ($this->request->getPost('update')) {
            $this->update('options', ['id' => $id], [
                'option_title' => $this->request->getPost('title'),
                'option_name' => str_replace(' ', '-', (string) $this->request->getPost('title')),
                'is_answer' => ($this->request->getPost('is_answer') === 'on') ? 1 : 0,
                'updated' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Answer Updated</div>');
            return redirect()->to(site_url('admin/answer'));
        }

        return $this->page([
            'section' => 'update',
            'page' => 'admin/answers',
            'one' => $this->questionAnswerModel->getOneAnswer($id),
            'category' => $this->all('category'),
            'courses' => $this->all('course'),
        ]);
    }

    public function delete($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        $this->remove('options', ['id' => $id]);
        session()->setFlashdata('alert', '<div class="alert alert-danger">Answer Deleted</div>');
        return redirect()->to(site_url('admin/answer'));
    }
}