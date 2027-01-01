<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use App\Models\QuizModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Quiz extends SecureController
{
    use AdminTrait;

    protected QuizModel $quizModel;

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        $this->ensureAdmin();
        $this->quizModel = model(QuizModel::class);
    }

    public function index()
    {
        return $this->page([
            'section' => 'list',
            'page' => 'admin/quiz',
            'list' => $this->quizModel->getAllQuiz(),
        ]);
    }

    public function create_quiz()
    {
        if ($this->request->getPost('create')) {
            $this->create('quiz', [
                'quiz_title' => $this->request->getPost('title'),
                'quiz_name' => $this->request->getPost('name'),
                'course_id' => $this->request->getPost('course_id'),
                'created' => date('d-m-Y h:i:s'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Quiz Created</div>');
            return redirect()->to(site_url('admin/quiz'));
        }

        return $this->page([
            'section' => 'create',
            'page' => 'admin/quiz',
            'list' => $this->all('course'),
        ]);
    }

    public function update_quiz($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        if ($this->request->getPost('update')) {
            $this->update('quiz', ['id' => $id], [
                'quiz_title' => $this->request->getPost('title'),
                'quiz_name' => $this->request->getPost('name'),
                'course_id' => $this->request->getPost('course_id'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Quiz Updated</div>');
        }

        return $this->page([
            'section' => 'update',
            'page' => 'admin/quiz',
            'one' => $this->quizModel->oneQuiz($id),
            'list' => $this->all('course'),
        ]);
    }

    public function delete($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        $this->remove('quiz', ['id' => $id]);
        return redirect()->to(site_url('admin/quiz'));
    }
}