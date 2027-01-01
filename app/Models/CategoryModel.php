<?php

namespace App\Models;

use CodeIgniter\Model;

class CategoryModel extends Model
{
    protected $DBGroup = 'default';

    public function getAllCategory(): array
    {
        return $this->db->table('category')->get()->getResultArray();
    }

    public function create(array $data): bool
    {
        $this->db->table('category')->insert($data);

        return true;
    }
}