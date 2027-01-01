<?php

namespace App\Controllers;

use App\Models\AuthModel;
use App\Models\CrudModel;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

class AuthGateController extends BaseController
{
    protected AuthModel $authModel;
    protected CrudModel $crudModel;

    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);
        $this->authModel = model(AuthModel::class);
        $this->crudModel = model(CrudModel::class);
        helper(['url', 'form']);
        $this->redirectIfLoggedIn();
    }

    protected function redirectIfLoggedIn(): void
    {
        if (session()->get('userId')) {
            redirect()->to(site_url('welcome'))->send();
            exit;
        }
        if (session()->get('adminId')) {
            redirect()->to(site_url('admin/welcome'))->send();
            exit;
        }
    }

    protected function facebookAuth()
    {
        $vendor = APPPATH . 'ThirdParty/facebook-sdk/autoload.php';
        if (! is_file($vendor)) {
            return null;
        }
        require $vendor;

        if ($_SERVER['HTTP_HOST'] === 'course2quiz.algobasket.com') {
            $facebookLive = $this->crudModel->getOneRecord('setting', [
                'setting_type' => 'social',
                'setting_name' => 'facebook-live',
            ])[0]['json_data'] ?? '{}';
            $facebookLive = json_decode($facebookLive, true);
            $app_id = $facebookLive['api_key'];
            $app_secret = $facebookLive['api_secret'];
            $callbackurl = $facebookLive['callback'];
        } else {
            $facebookLocal = $this->crudModel->getOneRecord('setting', [
                'setting_type' => 'social',
                'setting_name' => 'facebook-local',
            ])[0]['json_data'] ?? '{}';
            $facebookLocal = json_decode($facebookLocal, true);
            $app_id = $facebookLocal['api_key'];
            $app_secret = $facebookLocal['api_secret'];
            $callbackurl = $facebookLocal['callback'];
        }

        $fb = new \Facebook\Facebook([
            'app_id' => $app_id,
            'app_secret' => $app_secret,
            'default_graph_version' => 'v2.2',
        ]);
        $helper = $fb->getRedirectLoginHelper();
        $segment2 = $this->request->getUri()->getSegment(2);

        if ($segment2 === 'facebook') {
            return $helper->getLoginUrl($callbackurl, ['email']);
        }
        if ($segment2 === 'facebookCallback') {
            try {
                $accessToken = $helper->getAccessToken();
            } catch (\Facebook\Exceptions\FacebookResponseException $e) {
                echo 'Graph returned an error: ' . $e->getMessage();
                exit;
            } catch (\Facebook\Exceptions\FacebookSDKException $e) {
                echo 'Facebook SDK returned an error: ' . $e->getMessage();
                exit;
            }

            if (! isset($accessToken)) {
                header('HTTP/1.0 400 Bad Request');
                echo 'Bad request';
                exit;
            }

            $oAuth2Client = $fb->getOAuth2Client();
            $tokenMetadata = $oAuth2Client->debugToken($accessToken);
            $tokenMetadata->validateAppId($app_id);
            $tokenMetadata->validateExpiration();

            if (! $accessToken->isLongLived()) {
                try {
                    $accessToken = $oAuth2Client->getLongLivedAccessToken($accessToken);
                } catch (\Facebook\Exceptions\FacebookSDKException $e) {
                    echo '<p>Error getting long-lived access token: ' . $e->getMessage() . '</p>';
                    exit;
                }
            }

            $_SESSION['fb_access_token'] = (string) $accessToken;
            try {
                $response = $fb->get('/me?fields=id,name,email', $accessToken);
            } catch (\Exception $e) {
                echo 'Facebook error: ' . $e->getMessage();
                exit;
            }
            $user = $response->getGraphUser();

            return [
                'oauthId' => $user['id'],
                'name' => $user['name'],
                'email' => $user['email'],
            ];
        }

        return null;
    }
}