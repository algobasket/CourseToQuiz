<?php

namespace App\Models;

use CodeIgniter\Model;

class UserModel extends Model
{
    protected $DBGroup = 'default';

    public function getUserInfo($userId): array
    {
        $rows = $this->db->table('user')
            ->select('user.*, userDetail.first_name, userDetail.last_name')
            ->join('userDetail', 'user.id = userDetail.user_id', 'left')
            ->where('user.id', $userId)
            ->get()
            ->getResultArray();

        return $rows ?: [];
    }

    public function getUserDetailOptions(): array
    {
        return $this->db->table('user')
            ->select('user.id as user_id, user.email, CONCAT(userDetail.first_name, " ", userDetail.last_name) as fullName')
            ->join('userDetail', 'user.id = userDetail.user_id', 'left')
            ->get()
            ->getResultArray();
    }

    public function getAllUserInfo($status = null): array
    {
        $builder = $this->db->table('user')
            ->select('user.*, userDetail.first_name, userDetail.last_name')
            ->join('userDetail', 'user.id = userDetail.user_id', 'left')
            ->join('status', 'status.id = user.status', 'left');
        if ($status !== null) {
            $builder->where('user.status', $status);
        }

        return $builder->get()->getResultArray();
    }

    public function blockUnblockUser($userId, $status): bool
    {
        $this->db->table('user')->where('id', $userId)->update(['status' => $status]);

        return true;
    }

    public function addUser(array $data): bool
    {
        $this->db->table('user')->insert([
            'username' => $data['username'],
            'email' => $data['email'],
            'password' => md5($data['password']),
            'status' => $data['status'],
        ]);
        $this->db->table('userDetail')->insert([
            'user_id' => $this->db->insertID(),
            'first_name' => $data['first_name'],
            'last_name' => $data['last_name'],
        ]);

        return true;
    }

    public function accountStatus($userId)
    {
        $row = $this->db->table('user')->select('status')->where('id', $userId)->get()->getRowArray();

        return $row['status'] ?? null;
    }

    public function userSetting($userId)
    {
        $defaults = '{"notification":0,"mobNotification":0,"userQuizPublic":0,"deactivateAccount":0}';
        $row = $this->db->table('userDetail')->select('setting')->where('user_id', $userId)->get()->getRowArray();
        $setting = $row['setting'] ?? null;

        return ($setting !== null && $setting !== '') ? $setting : $defaults;
    }
}