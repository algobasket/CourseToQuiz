<?php

namespace App\Models;

use CodeIgniter\Model;

class SettingModel extends Model
{
    protected $DBGroup = 'default';

    public function maintainance(): void
    {
    }

    public function quizTime(): ?array
    {
        $rows = $this->db->table('setting')->where('setting_type', 'quiz_time')->get()->getResultArray();
        foreach ($rows as $r) {
            return json_decode($r['json_data'], true);
        }

        return null;
    }
}