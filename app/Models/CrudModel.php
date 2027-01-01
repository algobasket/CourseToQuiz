<?php

namespace App\Models;

class CrudModel
{
    protected $db;

    public function __construct()
    {
        $this->db = \Config\Database::connect();
    }

    public function getAllRecord(string $tableName): array
    {
        return $this->db->table($tableName)
            ->select($tableName . '.*, status.status_name')
            ->join('status', $tableName . '.status = status.id', 'left')
            ->get()
            ->getResultArray();
    }

    public function getAllRecordNoJoin(string $tableName): array
    {
        return $this->db->table($tableName)
            ->select($tableName . '.*')
            ->get()
            ->getResultArray();
    }

    public function getOneRecord(string $tableName, array $query): array
    {
        return $this->db->table($tableName)
            ->where($query)
            ->get()
            ->getResultArray();
    }

    public function create(string $tableName, array $insertArray): bool
    {
        $this->db->table($tableName)->insert($insertArray);

        return true;
    }

    public function updateWhere(string $tableName, array $query, array $updateArray): bool
    {
        $this->db->table($tableName)->where($query)->update($updateArray);

        return true;
    }

    public function deleteWhere(string $tableName, array $query): bool
    {
        $this->db->table($tableName)->where($query)->delete();

        return true;
    }
}