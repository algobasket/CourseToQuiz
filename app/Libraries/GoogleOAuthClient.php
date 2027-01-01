<?php

namespace App\Libraries;

use App\Config\Google;
use Config\Services;

class GoogleOAuthClient
{
    protected Google $config;

    public function __construct(?Google $config = null)
    {
        $this->config = $config ?? config(Google::class);
    }

    public static function isConfigured(): bool
    {
        $config = config(Google::class);

        return $config->clientId !== '' && $config->clientSecret !== '';
    }

    public function getAuthorizationUrl(string $state): ?string
    {
        if (! self::isConfigured()) {
            return null;
        }
        $params = http_build_query([
            'client_id' => $this->config->clientId,
            'redirect_uri' => $this->redirectUri(),
            'response_type' => 'code',
            'scope' => 'openid email profile',
            'state' => $state,
            'access_type' => 'online',
            'prompt' => 'select_account',
        ]);

        return 'https://accounts.google.com/o/oauth2/v2/auth?' . $params;
    }

    public function fetchUserFromCode(string $code): ?array
    {
        if (! self::isConfigured()) {
            return null;
        }
        $client = Services::curlrequest(['http_errors' => false, 'timeout' => 15]);
        $tokenResponse = $client->post('https://oauth2.googleapis.com/token', [
            'form_params' => [
                'code' => $code,
                'client_id' => $this->config->clientId,
                'client_secret' => $this->config->clientSecret,
                'redirect_uri' => $this->redirectUri(),
                'grant_type' => 'authorization_code',
            ],
        ]);
        if ($tokenResponse->getStatusCode() !== 200) {
            return null;
        }
        $tokenBody = json_decode($tokenResponse->getBody(), true);
        $accessToken = $tokenBody['access_token'] ?? null;
        if (! $accessToken) {
            return null;
        }
        $userResponse = $client->get('https://openidconnect.googleapis.com/v1/userinfo', [
            'headers' => ['Authorization' => 'Bearer ' . $accessToken],
        ]);
        if ($userResponse->getStatusCode() !== 200) {
            return null;
        }
        $profile = json_decode($userResponse->getBody(), true);
        if (empty($profile['email']) || ! ($profile['email_verified'] ?? false)) {
            return null;
        }

        return [
            'oauthId' => $profile['sub'] ?? '',
            'email' => $profile['email'],
            'name' => $profile['name'] ?? $profile['email'],
        ];
    }

    protected function redirectUri(): string
    {
        return site_url('auth/googleCallback');
    }
}