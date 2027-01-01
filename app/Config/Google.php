<?php

namespace App\Config;

use CodeIgniter\Config\BaseConfig;

class Google extends BaseConfig
{
    public string $clientId = '';

    public string $clientSecret = '';

    public function __construct()
    {
        parent::__construct();
        $this->clientId = (string) env('google.clientId', '');
        $this->clientSecret = (string) env('google.clientSecret', '');
    }
}