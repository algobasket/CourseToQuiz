<?php

namespace App\Controllers;

use App\Libraries\GoogleOAuthClient;
use CodeIgniter\HTTP\RedirectResponse;

class Auth extends AuthGateController
{
    public function login()
    {
        if ($this->request->getPost('login')) {
            $usernameOrEmail = $this->request->getPost('usernameOrEmail');
            $password = $this->request->getPost('password');
            if ($this->authModel->isLoginValid($usernameOrEmail, md5($password))) {
                $rows = $this->authModel->getLoginDetail($usernameOrEmail, md5($password));
                if ($rows !== []) {
                    return $this->establishSessionFromUser($rows[0]);
                }
            }
            session()->setFlashdata('alert', '<div class="alert alert-danger">Invalid Login</div>');
        }

        return view('template/content', [
            'page' => 'auth',
            'googleConfigured' => GoogleOAuthClient::isConfigured(),
        ]);
    }

    public function register()
    {
        if ($this->request->getPost('signup')) {
            $array = [
                'username' => $this->request->getPost('email'),
                'email' => $this->request->getPost('email'),
                'password' => md5($this->request->getPost('password')),
                'rolename' => 'customer',
                'created' => date('d-m-Y h:i:s'),
                'updated' => date('d-m-Y h:i:s'),
                'status' => 1,
            ];
            $array2 = [
                'first_name' => $this->request->getPost('firstName'),
                'last_name' => $this->request->getPost('lastName'),
            ];
            if ($this->authModel->register($array, $array2)) {
                session()->setFlashdata('alert', '<div class="alert alert-success">Registration Done</div>');
            }
        }

        return view('template/content', [
            'page' => 'auth',
            'googleConfigured' => GoogleOAuthClient::isConfigured(),
        ]);
    }

    public function forgot()
    {
        $email = trim((string) $this->request->getPost('email'));
        if ($this->request->getPost('submit')) {
            if ($this->authModel->isEmailAvailable($email)) {
                session()->setFlashdata('alert', '<div class="alert alert-success">If email exist in our system then you will get recovery email</div>');
            } else {
                session()->setFlashdata('alert', '<div class="alert alert-danger">Email doesnt exists</div>');
            }
        }

        return view('template/content', ['page' => 'forgot', 'section' => 'emailForm']);
    }

    public function newPassword($code = null, $encodedEmail = null)
    {
        $code = $code ?? $this->request->getUri()->getSegment(3);
        $encodedEmail = $encodedEmail ?? $this->request->getUri()->getSegment(4);
        $email = trim(base64_decode((string) $encodedEmail));
        if ($this->authModel->checkPasswordRequestCode($code, $email)) {
            if ($this->request->getPost('submit')) {
                $this->authModel->changePassword($email, $this->request->getPost('newPassword'));
                session()->setFlashdata('alert', '<div class="alert alert-success">Password Changed</div>');
            }

            return view('template/content', ['page' => 'forgot', 'section' => 'passwordForm']);
        }
        return $this->response->setBody('Sorry something went wrong . Please check the url');
    }

    public function signout()
    {
        session()->destroy();
        return redirect()->to(site_url('auth/login'));
    }

    public function facebook()
    {
        $output = $this->facebookAuth();
        if ($output) {
            return redirect()->to($output);
        }
        return redirect()->to(site_url('auth/login'));
    }

    public function facebookCallback()
    {
        $callback = $this->facebookAuth();
        if (is_array($callback)) {
            $user = $this->authModel->facebookOAuth($callback);
            if (is_array($user)) {
                session()->set([
                    'userId' => $user['id'],
                    'username' => $user['username'],
                    'email' => $user['email'],
                    'status' => $user['status'],
                    'rolename' => $user['rolename'],
                    'displayname' => ucfirst($user['first_name']) . ' ' . ucfirst($user['last_name']),
                ]);
                return redirect()->to(site_url('welcome'));
            }
        }
        return redirect()->to(site_url('auth/login'));
    }

    public function google()
    {
        $client = new GoogleOAuthClient();
        if (! GoogleOAuthClient::isConfigured()) {
            session()->setFlashdata('alert', '<div class="alert alert-warning">Google sign-in is not configured on this server.</div>');
            return redirect()->to(site_url('auth/login'));
        }
        $state = bin2hex(random_bytes(16));
        session()->set('google_oauth_state', $state);
        $url = $client->getAuthorizationUrl($state);

        return redirect()->to($url);
    }

    public function googleCallback()
    {
        $client = new GoogleOAuthClient();
        if (! GoogleOAuthClient::isConfigured()) {
            session()->setFlashdata('alert', '<div class="alert alert-warning">Google sign-in is not configured on this server.</div>');
            return redirect()->to(site_url('auth/login'));
        }
        $state = (string) $this->request->getGet('state');
        $expected = (string) session()->get('google_oauth_state');
        session()->remove('google_oauth_state');
        if ($state === '' || $expected === '' || ! hash_equals($expected, $state)) {
            session()->setFlashdata('alert', '<div class="alert alert-danger">Invalid Google sign-in response. Please try again.</div>');
            return redirect()->to(site_url('auth/login'));
        }
        $code = (string) $this->request->getGet('code');
        if ($code === '') {
            session()->setFlashdata('alert', '<div class="alert alert-danger">Google sign-in was cancelled.</div>');
            return redirect()->to(site_url('auth/login'));
        }
        $profile = $client->fetchUserFromCode($code);
        if ($profile === null) {
            session()->setFlashdata('alert', '<div class="alert alert-danger">Could not verify your Google account.</div>');
            return redirect()->to(site_url('auth/login'));
        }
        $user = $this->authModel->googleOAuth($profile);
        if ($user === null) {
            session()->setFlashdata('alert', '<div class="alert alert-danger">Could not sign in with Google.</div>');
            return redirect()->to(site_url('auth/login'));
        }

        return $this->establishSessionFromUser($user);
    }

    protected function establishSessionFromUser(array $userData): RedirectResponse
    {
        $display = ucfirst((string) ($userData['first_name'] ?? '')) . ' ' . ucfirst((string) ($userData['last_name'] ?? ''));
        $display = trim($display) !== '' ? trim($display) : (string) $userData['username'];

        if (($userData['rolename'] ?? '') === 'admin') {
            session()->set([
                'adminId' => $userData['id'],
                'username' => $userData['username'],
                'email' => $userData['email'],
                'status' => $userData['status'],
                'rolename' => $userData['rolename'],
                'displayname' => $display,
            ]);

            return redirect()->to(site_url('admin/welcome'));
        }

        session()->set([
            'userId' => $userData['id'],
            'username' => $userData['username'],
            'email' => $userData['email'],
            'status' => $userData['status'],
            'rolename' => $userData['rolename'],
            'displayname' => $display,
        ]);
        $redirect = session()->get('redirectAfterLogin');
        if ($redirect) {
            session()->remove('redirectAfterLogin');

            return redirect()->to($redirect);
        }

        return redirect()->to(site_url('welcome'));
    }
}