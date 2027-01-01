<?php

namespace App\Controllers;

use App\Controllers\AuthGateController;
use App\Controllers\SecureController;
use CodeIgniter\HTTP\ResponseInterface;

class Subscribe extends SecureController
{


  public function initController(\CodeIgniter\HTTP\RequestInterface $request, \CodeIgniter\HTTP\ResponseInterface $response, \Psr\Log\LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
		$this->welcomeModel = model('WelcomeModel');
	}

  function plan(){

  }

}
  ?>
}
