<?php

namespace App\Models;

use CodeIgniter\Model;

class QuestionAnswerModel extends Model
{
    protected $DBGroup = 'default';

    public function getAllQuestion(): array
    {
        return $this->db->table('questions')
            ->select('questions.*, course.course_title, category.category_title')
            ->join('category', 'category.id = questions.category_id', 'left')
            ->join('course', 'course.id = questions.course_id', 'left')
            ->get()
            ->getResultArray();
    }

    public function getOneQuestion($id): array
    {
        return $this->db->table('questions')
            ->select('questions.*, course.course_title, category.category_title')
            ->join('category', 'category.id = questions.category_id', 'left')
            ->join('course', 'course.id = questions.course_id', 'left')
            ->where('questions.id', $id)
            ->get()
            ->getResultArray();
    }

    public function getAllAnswers(): array
    {
        return $this->db->table('options')
            ->select('options.*, questions.question_title')
            ->join('questions', 'questions.id = options.question_id', 'left')
            ->orderBy('options.question_id', 'ASC')
            ->get()
            ->getResultArray();
    }

    public function getOneAnswer($id): array
    {
        return $this->db->table('options')
            ->select('options.*, questions.question_title')
            ->join('questions', 'questions.id = options.question_id', 'left')
            ->where('options.id', $id)
            ->get()
            ->getResultArray();
    }
}