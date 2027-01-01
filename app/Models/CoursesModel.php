<?php

namespace App\Models;

use CodeIgniter\Model;

class CoursesModel extends Model
{
    protected $DBGroup = 'default';

    public function getAllCourses(): array
    {
        return $this->db->table('course')
            ->select('course.*, category.category_title')
            ->join('category', 'category.id = course.category_id', 'left')
            ->get()
            ->getResultArray();
    }

    public function oneCourse($id): array
    {
        return $this->db->table('course')
            ->select('course.*, category.category_title')
            ->join('category', 'category.id = course.category_id', 'left')
            ->where('course.id', $id)
            ->get()
            ->getResultArray();
    }

    public function oneCourseFromName(string $name): array
    {
        return $this->db->table('course')
            ->select('course.*, category.category_title')
            ->join('category', 'category.id = course.category_id', 'left')
            ->where('course.course_name', $name)
            ->get()
            ->getResultArray();
    }

    public function searchCourse(string $text): array
    {
        return $this->db->table('course')
            ->select('course.*, category.category_title, category.category_name')
            ->join('category', 'category.id = course.category_id', 'left')
            ->groupStart()
            ->like('course.course_title', $text, 'both')
            ->orLike('course.course_name', $text, 'both')
            ->orLike('category.category_title', $text, 'both')
            ->orLike('category.category_name', $text, 'both')
            ->groupEnd()
            ->get()
            ->getResultArray();
    }

    public function coursesByCategory(string $name): array
    {
        return $this->db->table('course')
            ->select('course.*, category.category_title')
            ->join('category', 'category.id = course.category_id', 'left')
            ->like('category.category_name', $name, 'both')
            ->get()
            ->getResultArray();
    }

    public function trendingCoursesByCategory(): array
    {
        return $this->db->table('course')
            ->select('course.*, category.category_title')
            ->join('category', 'category.id = course.category_id', 'left')
            ->get()
            ->getResultArray();
    }

    public function searchCourseByCategoryAjax(string $cat_name, string $text): array
    {
        return $this->db->table('course')
            ->select('course.*, category.category_title, category.category_name')
            ->join('category', 'category.id = course.category_id', 'left')
            ->where('category.category_name', $cat_name)
            ->like('course.course_title', $text, 'both')
            ->get()
            ->getResultArray();
    }

    public function getCourseIdFromCourseName(string $courseName)
    {
        $row = $this->db->query('SELECT id FROM course WHERE course_name = ?', [$courseName])
            ->getRowArray();

        return $row['id'] ?? null;
    }

    public function getCourseChapters(string $courseName): array
    {
        $courseId = $this->getCourseIdFromCourseName($courseName);

        return $this->db->table('course_chapters')
            ->select('course_chapters.*, status.status_name as statusName')
            ->join('status', 'status.id = course_chapters.status', 'left')
            ->where('course_chapters.course_id', $courseId)
            ->get()
            ->getResultArray();
    }

    public function getCourseVideos(string $courseName): array
    {
        $courseId = $this->getCourseIdFromCourseName($courseName);

        return $this->db->table('course_videos')
            ->select('course_videos.*, status.status_name as statusName')
            ->join('status', 'status.id = course_videos.status', 'left')
            ->where('course_videos.course_id', $courseId)
            ->get()
            ->getResultArray();
    }

    public function userCourse($userId): array
    {
        return $this->db->table('user_course')
            ->select('course.*')
            ->join('course', 'course.id = user_course.course_id', 'left')
            ->join('status', 'status.id = user_course.status', 'left')
            ->where('user_course.user_id', $userId)
            ->get()
            ->getResultArray();
    }
}