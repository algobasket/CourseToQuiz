<?php

namespace App\Models;

use CodeIgniter\Model;

class ReportModel extends Model
{
    protected $DBGroup = 'default';

    public function total_user(): int
    {
        return $this->db->table('user')->countAllResults();
    }

    public function blocked_user(): int
    {
        return $this->db->table('user')->where('status', 3)->countAllResults();
    }

    public function online_user(): int
    {
        return $this->db->table('user')->where('is_online', 1)->countAllResults();
    }

    public function total_quiz(): int
    {
        return $this->db->table('quiz')->countAllResults();
    }

    public function total_questions(): int
    {
        $row = $this->db->query(
            'SELECT COUNT(DISTINCT CONCAT(course_id, "|", level, "|", question_title)) AS c
             FROM questions WHERE status = 1'
        )->getRowArray();

        return (int) ($row['c'] ?? 0);
    }

    /** Practice-bank size (excludes graded-only duplicates in counts shown on browse/landing). */
    public function total_practice_questions(): int
    {
        return $this->db->table('questions')
            ->where('status', 1)
            ->where('real_or_test', 0)
            ->countAllResults();
    }

    public function total_answers_given(): int
    {
        return $this->db->table('user_answers')->countAllResults();
    }

    public function total_course(): int
    {
        return $this->db->table('course')->countAllResults();
    }

    public function total_course_subscribed(): int
    {
        return $this->db->table('subscription')->countAllResults();
    }

    public function getNoOfQuizInsideCategory($catId): int
    {
        $row = $this->db->query(
            'SELECT COUNT(DISTINCT CONCAT(course_id, "|", level, "|", question_title)) AS c
             FROM questions WHERE status = 1 AND category_id = ?',
            [$catId]
        )->getRowArray();

        return (int) ($row['c'] ?? 0);
    }

    public function getNoOfCourseInsideCategory($catId): int
    {
        return $this->db->table('course')->where('category_id', $catId)->countAllResults();
    }

    public function total_payment(): int
    {
        return $this->db->table('payment')->countAllResults();
    }

    public function pending_payment(): int
    {
        return $this->db->table('payment')->where('status', 5)->countAllResults();
    }

    public function failed_payment(): int
    {
        return $this->db->table('payment')->where('status', 6)->countAllResults();
    }

    public function quiz_taken(): int
    {
        return $this->db->table('quiz')
            ->where(['status' => 1, 'user_id' => session()->get('userId')])
            ->countAllResults();
    }

    public function course_taken(): int
    {
        return $this->db->table('user_course')
            ->where(['status' => 1, 'user_id' => session()->get('userId')])
            ->countAllResults();
    }
}