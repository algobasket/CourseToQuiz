<?php

namespace App\Controllers\Admin;

use App\Controllers\SecureController;
use App\Models\CoursesModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class Courses extends SecureController
{
    use AdminTrait;

    protected CoursesModel $coursesModel;

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        $this->ensureAdmin();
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
                'trending' => $this->request->getPost('trending') ? 1 : 0,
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

    public function update_course($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        if ($this->request->getPost('update')) {
            $updateData = [
                'course_title' => $this->request->getPost('title'),
                'course_name' => $this->request->getPost('name'),
                'category_id' => $this->request->getPost('category_id'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
                'trending' => $this->request->getPost('trending') ? 1 : 0,
            ];
            if ($this->request->getPost('image_link_external')) {
                $updateData['image_link'] = $this->request->getPost('image_link_external');
            }
            $this->update('course', ['id' => $id], $updateData);
            session()->setFlashdata('alert', '<div class="alert alert-success">Course Updated</div>');
        }

        return $this->page([
            'section' => 'update',
            'page' => 'admin/courses',
            'one' => $this->coursesModel->oneCourse($id),
            'list' => $this->all('category'),
        ]);
    }

    public function update_course_detail($courseId = null, $section = null, $extraId = null)
    {
        $courseId = $courseId ?? $this->adminSegment(4);
        $section = $section ?? $this->adminSegment(5) ?? 'chapter_video';
        $extraId = $extraId ?? $this->adminSegment(6);

        if ($this->request->getPost('edit')) {
            $this->create('course_chapters', [
                'course_id' => $courseId,
                'chapter_title' => $this->request->getPost('title'),
                'chapter_name' => str_replace(' ', '-', (string) $this->request->getPost('title')),
                'description' => $this->request->getPost('description'),
                'created' => date('d-m-Y h:i:s'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">New Chapter Added</div>');
            return redirect()->to(site_url('admin/courses/update_course_detail/' . $courseId . '/chapter_video'));
        }

        if ($this->request->getPost('video_upload')) {
            $row = [
                'course_id' => $courseId,
                'video_title' => $this->request->getPost('title'),
                'created' => date('d-m-Y h:i:s'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
            ];
            if ($this->request->getPost('video_link_ex')) {
                $row['external_link'] = $this->request->getPost('video_link_ex');
            }
            $this->create('course_videos', $row);
            session()->setFlashdata('alert', '<div class="alert alert-success">New Video Added</div>');
            return redirect()->to(site_url('admin/courses/update_course_detail/' . $courseId . '/chapter_video'));
        }

        if ($this->request->getPost('edit_chapter') && $extraId) {
            $this->update('course_chapters', ['id' => $extraId], [
                'chapter_title' => $this->request->getPost('title'),
                'chapter_name' => str_replace(' ', '-', (string) $this->request->getPost('title')),
                'description' => $this->request->getPost('description'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => $this->request->getPost('status'),
            ]);
            session()->setFlashdata('alert', '<div class="alert alert-success">Chapter Updated</div>');
            return redirect()->to(site_url('admin/courses/update_course_detail/' . $courseId . '/edit_chapter/' . $extraId));
        }

        $more = [];
        if ($section === 'chapter_video') {
            $more['chapters'] = $this->one('course_chapters', ['course_id' => $courseId]);
            $more['videos'] = $this->one('course_videos', ['course_id' => $courseId]);
        }
        if ($section === 'edit_chapter' && $extraId) {
            $more['chapters'] = $this->one('course_chapters', ['id' => $extraId]);
        }
        if ($section === 'edit_video' && $extraId) {
            $more['videos'] = $this->one('course_videos', ['id' => $extraId]);
        }

        return $this->page(array_merge([
            'section' => $section,
            'page' => 'admin/course_detail',
            'one' => $this->one('course', ['id' => $courseId]),
        ], $more));
    }

    public function delete($id = null)
    {
        $id = $id ?? $this->adminSegment(4);
        $this->remove('course', ['id' => $id]);
        return redirect()->to(site_url('admin/courses'));
    }
}