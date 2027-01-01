# Course To Quiz

Online platform to browse courses, take quizzes, and manage content through an admin area.

![alt text](background.png)

## Stack

- **CodeIgniter 4.7.7** (PHP 8.1+)
- **Bootstrap 5.3.9**
- MariaDB / MySQL (`course2quiz`)

## Local setup

```bash
composer install
cp env .env   # or use the committed .env defaults for local dev
mariadb -u root -p < database/setup_course2quiz.sql
php -S 0.0.0.0:8001 -t public
```

Open http://127.0.0.1:8001 — document root is **`public/`**.

### Database (local defaults in `.env`)

- Host: `127.0.0.1`
- Database: `course2quiz`
- User / password: `root` / `root`

### Demo logins (md5 passwords, same as CI3)

| Role     | Email             | Password    |
|----------|-------------------|-------------|
| Customer | demo@example.com  | password123 |
| Admin    | admin@example.com | admin123    |

## Bootstrap 5.3.9

Assets: `public/assets/css/bootstrap.min.css`, `public/assets/js/bootstrap.min.js` (bundle). jQuery is kept for existing scripts only.

### Google sign-in (optional)

Add to `.env` (do not commit real values):

```ini
google.clientId = your-google-oauth-client-id
google.clientSecret = your-google-oauth-client-secret
```

Authorized redirect URI for local dev: `http://127.0.0.1:8001/auth/googleCallback` (match `app.baseURL`). When these variables are empty, the login page still shows a Google button with a notice that sign-in is not configured; email/password login works as usual.

## Contributing

See project history on GitHub. MIT license in [LICENSE.md](LICENSE.md).