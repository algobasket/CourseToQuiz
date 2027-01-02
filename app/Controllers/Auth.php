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
            session()->setFlashdata('alert', '<div class="alert alert-danger">Invalid email or password.</div>');
        }

        return view('template/content', [
            'page' => 'auth',
            'googleConfigured' => GoogleOAuthClient::isConfigured(),
            'facebookConfigured' => $this->facebookConfigured(),
        ]);
    }

    public function register()
    {
        if ($this->request->getPost('signup')) {
            $email = trim((string) $this->request->getPost('email'));
            $password = (string) $this->request->getPost('password');
            $repeat = (string) $this->request->getPost('re-password');
            $firstName = trim((string) $this->request->getPost('firstName'));
            $lastName = trim((string) $this->request->getPost('lastName'));

            if ($firstName === '' || $lastName === '' || $email === '' || $password === '') {
                session()->setFlashdata('alert', '<div class="alert alert-danger">Please fill in every field.</div>');
            } elseif ($password !== $repeat) {
                session()->setFlashdata('alert', '<div class="alert alert-danger">Passwords do not match.</div>');
            } elseif ($this->authModel->isEmailAvailable($email) || $this->authModel->isUsernameAvailable($email)) {
                session()->setFlashdata('alert', '<div class="alert alert-danger">An account with that email already exists. Sign in instead.</div>');
            } else {
                $array = [
                    'username' => $email,
                    'email' => $email,
                    'password' => md5($password),
                    'rolename' => 'customer',
                    'created' => date('d-m-Y h:i:s'),
                    'updated' => date('d-m-Y h:i:s'),
                    'status' => 1,
                ];
                $array2 = [
                    'first_name' => $firstName,
                    'last_name' => $lastName,
                ];
                if ($this->authModel->register($array, $array2)) {
                    session()->setFlashdata('alert', '<div class="alert alert-success">Account created. You can sign in now.</div>');
                }
            }
        }

        return view('template/content', [
            'page' => 'auth',
            'googleConfigured' => GoogleOAuthClient::isConfigured(),
            'facebookConfigured' => $this->facebookConfigured(),
        ]);
    }

    public function forgot()
    {
        $email = trim((string) $this->request->getPost('email'));
        if ($this->request->getPost('submit')) {
            if ($this->authModel->isEmailAvailable($email)) {
                session()->setFlashdata('alert', '<div class="alert alert-warning">This email is registered, but password-reset email is not configured on this server. Contact support if you cannot sign in.</div>');
            } else {
                session()->setFlashdata('alert', '<div class="alert alert-danger">No account uses that email address.</div>');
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
                $newPassword = (string) $this->request->getPost('newPassword');
                $repeat = (string) $this->request->getPost('re-newPassword');
                if ($newPassword === '' || $newPassword !== $repeat) {
                    session()->setFlashdata('alert', '<div class="alert alert-danger">Passwords do not match.</div>');
                } else {
                    $this->authModel->changePassword($email, $newPassword);
                    session()->setFlashdata('alert', '<div class="alert alert-success">Password updated. You can sign in now.</div>');
                }
            }

            return view('template/content', ['page' => 'forgot', 'section' => 'passwordForm']);
        }

        return view('template/content', ['page' => 'forgot', 'section' => 'invalidLink']);
    }

    public function signout()
    {
        session()->destroy();
        return redirect()->to(site_url('auth/login'));
    }

    public function facebook()
    {
        if (! $this->facebookConfigured()) {
            session()->setFlashdata('alert', '<div class="alert alert-warning">Facebook sign-in is not available right now. Use your email and password.</div>');
            return redirect()->to(site_url('auth/login'));
        }
        $output = $this->facebookAuth();
        if ($output) {
            return redirect()->to($output);
        }
        session()->setFlashdata('alert', '<div class="alert alert-warning">Facebook sign-in is not available right now. Use your email and password.</div>');
        return redirect()->to(site_url('auth/login'));
    }

    public function facebookCallback()
    {
        if (! $this->facebookConfigured()) {
            session()->setFlashdata('alert', '<div class="alert alert-warning">Facebook sign-in is not available right now. Use your email and password.</div>');
            return redirect()->to(site_url('auth/login'));
        }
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
        $this->rememberGoogleReturnPage();
        if (! GoogleOAuthClient::isConfigured()) {
            return $this->redirectGoogleAuth('<div class="alert alert-warning">Google login is not configured yet.</div>');
        }
        $client = new GoogleOAuthClient();
        $state = bin2hex(random_bytes(16));
        session()->set('google_oauth_state', $state);
        $url = $client->getAuthorizationUrl($state);
        if ($url === null) {
            return $this->redirectGoogleAuth('<div class="alert alert-warning">Google login is not configured yet.</div>');
        }

        return redirect()->to($url);
    }

    public function googleCallback()
    {
        if (! GoogleOAuthClient::isConfigured()) {
            return $this->redirectGoogleAuth('<div class="alert alert-warning">Google login is not configured yet.</div>');
        }
        $client = new GoogleOAuthClient();
        $state = (string) $this->request->getGet('state');
        $expected = (string) session()->get('google_oauth_state');
        session()->remove('google_oauth_state');
        if ($state === '' || $expected === '' || ! hash_equals($expected, $state)) {
            return $this->redirectGoogleAuth('<div class="alert alert-danger">Invalid Google sign-in response. Please try again.</div>');
        }
        $code = (string) $this->request->getGet('code');
        if ($code === '') {
            return $this->redirectGoogleAuth('<div class="alert alert-danger">Google sign-in was cancelled.</div>');
        }
        $profile = $client->fetchUserFromCode($code);
        if ($profile === null) {
            return $this->redirectGoogleAuth('<div class="alert alert-danger">Could not verify your Google account.</div>');
        }
        $user = $this->authModel->googleOAuth($profile);
        if ($user === null) {
            return $this->redirectGoogleAuth('<div class="alert alert-danger">Could not sign in with Google.</div>');
        }

        session()->remove('google_oauth_from');

        return $this->establishSessionFromUser($user);
    }

    protected function rememberGoogleReturnPage(): void
    {
        $from = $this->request->getGet('from') === 'register' ? 'register' : 'login';
        session()->set('google_oauth_from', $from);
    }

    protected function googleReturnPath(): string
    {
        return session()->get('google_oauth_from') === 'register' ? 'auth/register' : 'auth/login';
    }

    protected function redirectGoogleAuth(string $alertHtml): RedirectResponse
    {
        $path = $this->googleReturnPath();
        session()->remove('google_oauth_from');
        session()->setFlashdata('alert', $alertHtml);

        return redirect()->to(site_url($path));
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