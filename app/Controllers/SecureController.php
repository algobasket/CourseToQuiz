<?php

namespace App\Controllers;

use App\Models\CrudModel;
use App\Models\UserModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class SecureController extends BaseController
{
    protected CrudModel $crudModel;
    protected UserModel $userModel;

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        $this->crudModel = model(CrudModel::class);
        $this->userModel = model(UserModel::class);
        helper(['url', 'form']);
        $this->accountStatus();
        $this->isUserLogged();
    }

    protected function all(string $table): array
    {
        return $this->crudModel->getAllRecord($table);
    }

    protected function allNoJoin(string $table): array
    {
        return $this->crudModel->getAllRecordNoJoin($table);
    }

    protected function one(string $table, array $query): array
    {
        return $this->crudModel->getOneRecord($table, $query);
    }

    protected function create(string $table, array $query): bool
    {
        return $this->crudModel->create($table, $query);
    }

    protected function update(string $tableName, array $query, array $updateArray): bool
    {
        return $this->crudModel->updateWhere($tableName, $query, $updateArray);
    }

    protected function remove(string $tableName, array $query): bool
    {
        return $this->crudModel->deleteWhere($tableName, $query);
    }

    protected function page(array $array): string
    {
        return view('template/content', $array);
    }

    protected function accountStatus(): void
    {
        if (session()->get('userId') || session()->get('adminId')) {
            $status = $this->userModel->accountStatus(session()->get('userId'));
            if ($status == 'blocked' && session()->get('rolename') === 'customer') {
                redirect()->to(site_url('auth/login'))->send();
                exit;
            }
        }
    }

    protected function isUserLogged(): void
    {
        if (! session()->get('userId') && ! session()->get('adminId')) {
            redirect()->to(site_url('auth/login'))->send();
            exit;
        }
    }
}