<?php

namespace App\Models;

use CodeIgniter\Model;

class AuthModel extends Model
{
    protected $table = 'user';
    protected $DBGroup = 'default';
    protected $returnType = 'array';

    public function isLoginValid(string $username, string $password): bool
    {
        return $this->db->table('user')
            ->groupStart()
            ->where('username', $username)
            ->orWhere('email', $username)
            ->groupEnd()
            ->where('password', $password)
            ->where('status', 1)
            ->countAllResults() === 1;
    }

    public function getLoginDetail(string $username, string $password): array
    {
        $row = $this->db->table('user')
            ->select('user.*, userDetail.first_name, userDetail.last_name')
            ->join('userDetail', 'user.id = userDetail.user_id', 'left')
            ->where('password', $password)
            ->groupStart()
            ->where('email', $username)
            ->orWhere('username', $username)
            ->groupEnd()
            ->get()
            ->getResultArray();

        return $row ?: [];
    }

    public function register(array $data, array $data2): bool
    {
        $this->db->table('user')->insert($data);
        $data2['user_id'] = $this->db->insertID();
        $this->db->table('userDetail')->insert($data2);

        return true;
    }

    public function currentUserPassword($userId, string $encryptedPassword): bool
    {
        return $this->db->table('user')
            ->where(['id' => $userId, 'password' => $encryptedPassword])
            ->countAllResults() > 0;
    }

    public function isUsernameAvailable(string $username): bool
    {
        return $this->db->table('user')->where('username', $username)->countAllResults() > 0;
    }

    public function isEmailAvailable(string $email): bool
    {
        return $this->db->table('user')->where('email', $email)->countAllResults() > 0;
    }

    public function setPasswordRequestCode(string $rand, string $email): bool
    {
        $this->db->table('user')->where('email', $email)->update(['resetCode' => $rand]);

        return true;
    }

    public function checkPasswordRequestCode(string $code, string $email): bool
    {
        return $this->db->table('user')
            ->where(['email' => $email, 'resetCode' => $code])
            ->countAllResults() > 0;
    }

    public function changePassword(string $email, string $newPassword): bool
    {
        $this->db->table('user')
            ->where('email', $email)
            ->update(['password' => md5($newPassword), 'resetCode' => null]);

        return true;
    }

    public function getSocialOAuth(array $where): ?array
    {
        $rows = $this->db->table('user')
            ->select('user.*, userDetail.first_name, userDetail.last_name')
            ->join('userDetail', 'user.id = userDetail.user_id', 'left')
            ->where($where)
            ->get()
            ->getResultArray();

        return $rows[0] ?? null;
    }

    public function facebookOAuth(array $data): ?array
    {
        $query = $this->getSocialOAuth([
            'user.facebookOAuth' => json_encode($data, true),
        ]);
        if (is_array($query)) {
            return $query;
        }

        if ($this->isEmailAvailable($data['email'])) {
            $this->db->table('user')
                ->where('email', $data['email'])
                ->update(['facebookOAuth' => json_encode($data, true)]);
        } else {
            $this->register([
                'username' => $data['email'],
                'email' => $data['email'],
                'facebookOAuth' => json_encode($data, true),
            ], [
                'first_name' => explode(' ', $data['name'])[0],
                'last_name' => explode(' ', $data['name'])[1] ?? '',
            ]);
        }

        return $this->getSocialOAuth([
            'user.facebookOAuth' => json_encode($data, true),
        ]);
    }

    public function googleOAuth(array $data): ?array
    {
        $email = $data['email'] ?? '';
        if ($email === '') {
            return null;
        }
        $existing = $this->getUserWithDetailByEmail($email);
        $payload = json_encode($data);
        if ($existing) {
            $this->db->table('user')->where('email', $email)->update([
                'googleOAuth' => $payload,
                'updated' => date('d-m-Y h:i:s'),
            ]);

            return $this->getUserWithDetailByEmail($email);
        }

        $parts = explode(' ', (string) ($data['name'] ?? 'Google User'), 2);
        $this->register([
            'username' => $email,
            'email' => $email,
            'password' => md5(bin2hex(random_bytes(16))),
            'rolename' => 'customer',
            'googleOAuth' => $payload,
            'created' => date('d-m-Y h:i:s'),
            'updated' => date('d-m-Y h:i:s'),
            'status' => 1,
        ], [
            'first_name' => $parts[0],
            'last_name' => $parts[1] ?? '',
        ]);

        return $this->getUserWithDetailByEmail($email);
    }

    public function getUserWithDetailByEmail(string $email): ?array
    {
        $rows = $this->db->table('user')
            ->select('user.*, userDetail.first_name, userDetail.last_name')
            ->join('userDetail', 'user.id = userDetail.user_id', 'left')
            ->where('user.email', $email)
            ->where('user.status', 1)
            ->get()
            ->getResultArray();

        return $rows[0] ?? null;
    }
}