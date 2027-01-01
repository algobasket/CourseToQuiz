![CourseToQuiz — browse courses, practice quizzes, and graded attempts](public/assets/img/coursetoquiz-banner.jpg)

# CourseToQuiz

CourseToQuiz is an Algobasket learning platform. Learners browse courses, practice with quizzes, take graded quizzes, and review membership options. Administrators manage the catalog, question bank, users, subscriptions, payments, and site settings.

![PHP 8.2+](https://img.shields.io/badge/PHP-8.2%2B-777BB4)
![CodeIgniter 4.7.7](https://img.shields.io/badge/CodeIgniter-4.7.7-EF4223)
![Bootstrap 5.3.9](https://img.shields.io/badge/Bootstrap-5.3.9-7952B3)
![License MIT](https://img.shields.io/badge/license-MIT-2ea44f)

---

## What the app does

| Area | What you can do |
| --- | --- |
| **Browse courses** | Search the catalog, filter by category, and open a course page with quiz counts and sample questions. |
| **Practice and graded quizzes** | Choose a level and question count, then start a practice quiz or a graded quiz. Practice stays informal. The quiz page notes that membership may be required for graded attempts. |
| **Learner account** | Register or sign in, then use the dashboard for quiz history, saved courses, bookmarks, exams, and certifications. |
| **Membership** | View the seeded Basic Plan and its listed features. Sign-in is required to continue. Online checkout is not enabled yet. |
| **Admin** | Sign in as an administrator to manage categories, courses, quizzes, options, questions, users, subscribers, plans, payments, and settings. |

Public pages include About, Contact, FAQ, and the legal pages linked in the site footer.

### Learner quiz path

Learners can browse the catalog, open a course or quiz, choose a level and question count, then start a practice quiz or a graded quiz. `/start-quiz` requires sign-in. After the timed attempt, the result is saved to quiz history.

```mermaid
flowchart TD
    openApp[Open CourseToQuiz] --> browse[Browse courses or quizzes]
    browse --> coursePage[Open a course page]
    coursePage --> quizPage[Open the quiz page]
    browse --> quizPage
    quizPage --> setup[Choose a level and question count]
    setup --> mode{Practice or graded?}
    mode -->|Practice quiz| startQuiz["Start quiz at /start-quiz"]
    mode -->|Graded quiz| startQuiz
    startQuiz --> signedIn{Signed in?}
    signedIn -->|No| login["Sign in at /auth/login"]
    login --> session[Timed quiz session]
    signedIn -->|Yes| session
    session --> answers[Answer each question]
    answers --> done[Completion screen]
    done --> history["Quiz history at /my-quiz and the attempt report"]
```

### Application structure

Public pages, account access, the learner area, and the admin area all run in the CodeIgniter app and read or write the MariaDB database `course2quiz`.

```mermaid
flowchart LR
    subgraph Public["Public pages"]
        landing[Landing and catalog]
        courseQuiz[Course and quiz pages]
        info[Membership, About, Contact, FAQ]
    end
    subgraph Auth["Auth"]
        loginReg["Login, register, forgot password"]
    end
    subgraph Learner["Learner area"]
        dash[Dashboard]
        attempt[Signed-in quiz session]
        lists[History, courses, bookmarks, exams, certifications]
    end
    subgraph Admin["Admin area"]
        adminDash[Dashboard and reports]
        adminTools[Catalog, questions, users, payments, settings]
    end
    db[(MariaDB course2quiz)]
    Public --> Auth
    Auth -->|Learner sign-in| Learner
    Auth -->|Admin sign-in| Admin
    Public --> db
    Learner --> db
    Admin --> db
```

---

## Tech stack

Versions below are taken from this repository.

| Layer | Version / detail | Source |
| --- | --- | --- |
| Framework | CodeIgniter **4.7.7** | `composer.lock` (`codeigniter4/framework` `v4.7.7`) |
| Language | PHP **8.2+** | `composer.json` (`"php": "^8.2"`) and `public/index.php` |
| UI | Bootstrap **5.3.9** | `public/assets/css/bootstrap.min.css` and `public/assets/js/bootstrap.min.js` |
| Scripts | jQuery **2.1.4** | `public/assets/js/jquery.min.js` (kept for existing page scripts) |
| Database | MariaDB or MySQL, database `course2quiz` | `env.local.example` and `database/setup_course2quiz.sql` |
| Auth | Email and password (MD5 hashes, carried over from the CodeIgniter 3 app) | `app/Controllers/Auth.php` |

Composer also requires the `intl` and `mbstring` PHP extensions through the framework package.

---

## Requirements

- PHP 8.2 or newer, with `intl`, `mbstring`, and MySQLi
- Composer
- MariaDB or MySQL
- A web server whose document root is `public/`, or PHP's built-in server pointed at `public/`

---

## Setup

### 1. Install dependencies

```bash
composer install
```

### 2. Create the environment file

`.env` is gitignored. Copy the local example and adjust values if your port, host, or database credentials differ:

```bash
cp env.local.example .env
```

Local defaults in `env.local.example`:

| Setting | Value |
| --- | --- |
| `app.baseURL` | `http://127.0.0.1:8001/` |
| `database.default.hostname` | `127.0.0.1` |
| `database.default.database` | `course2quiz` |
| `database.default.username` / `password` | `root` / `root` |
| `database.default.DBDriver` | `MySQLi` |
| `database.default.port` | `3306` |

Set `app.baseURL` to the URL you actually open, including the port. The committed `env` file is CodeIgniter's commented template, not the local app defaults.

Make sure the web server can write to `writable/` (cache, logs, session, and uploads).

### 3. Create and seed the database

For a new local database:

```bash
mariadb -u root -proot < database/setup_course2quiz.sql
```

`database/setup_course2quiz.sql` creates `course2quiz`, the application tables, demo accounts, and the demo catalog. Use `mysql` instead of `mariadb` if that is the client installed on your machine. If the database user is not `root` / `root`, pass the credentials you put in `.env`.

For an existing `course2quiz` database, do not re-import the full setup file. Apply the non-destructive patches instead:

```bash
mariadb -u root -proot course2quiz < database/patches/seed_catalog_expansion.sql
mariadb -u root -proot course2quiz < database/patches/restore_demo_practice_questions.sql
```

- `seed_catalog_expansion.sql` adds missing categories, courses, questions, and options without dropping users or quiz attempts.
- `restore_demo_practice_questions.sql` adds practice (`real_or_test = 0`) rows when only graded questions exist, and copies their options.

### 4. Run the app

The document root must be **`public/`**. Omit a custom router so `/assets/*` is served as static files.

```bash
php -S 0.0.0.0:8001 -t public
```

Open [http://127.0.0.1:8001](http://127.0.0.1:8001).

Apache and nginx should point at `public/` as well. `public/.htaccess` rewrites requests that are not real files to `index.php`.

---

## Demo accounts

These accounts are inserted by `database/setup_course2quiz.sql`. Passwords are stored as MD5 hashes.

| Role | Email | Password | After sign-in |
| --- | --- | --- | --- |
| Learner | `demo@example.com` | `password123` | `/welcome` |
| Admin | `admin@example.com` | `admin123` | `/admin/welcome` |

Sign in at `/auth/login`. New registrations create learner accounts only.

---

## Demo catalog

`database/setup_course2quiz.sql` currently seeds **9 categories**, **15 courses**, **150 question rows** (75 practice and 75 graded; the landing page counts **75** unique questions), and **450** answer options. Each course has five practice and graded question pairs.

| Category | Courses |
| --- | --- |
| Linux Administration | Linux Admin Basics, Shell Scripting Fundamentals |
| Web Development | Web Development Basics, HTML & CSS Essentials, JavaScript Foundations |
| Databases | SQL Fundamentals, Database Design Basics |
| Networking | TCP/IP Essentials, Network Security Basics |
| Cloud | AWS Cloud Intro, Docker & Containers |
| Cybersecurity | Cybersecurity Fundamentals |
| Blockchain | Blockchain Fundamentals |
| Artificial Intelligence | AI & Machine Learning Intro |
| Cryptocurrency | Cryptocurrency Essentials |

The same catalog is added by `database/patches/seed_catalog_expansion.sql` when those rows are missing.

The seeded membership row is **Basic Plan**, **9.99 USD** per month, with features **10 Real Quiz**, **Unlimited Test Quiz**, **Preparation Notes**, and **Video Notes**. The membership page states that checkout appears when billing is enabled.

---

## Main routes

| Route | Purpose |
| --- | --- |
| `/` | Landing page |
| `/browse-course` | Course catalog and search |
| `/browse-quiz` | Quiz catalog |
| `/show-course/{slug}` | Course detail |
| `/show-quiz/{slug}` | Practice and graded quiz start |
| `/start-quiz` | Signed-in quiz session |
| `/membership-plan` | Membership plan |
| `/auth/login`, `/auth/register`, `/auth/forgot` | Account access |
| `/welcome` | Learner dashboard |
| `/my-course`, `/my-quiz`, `/my-bookmark`, `/my-exam`, `/my-certification` | Learner lists |
| `/about`, `/contact`, `/faq` | Public information pages |
| `/admin/welcome` | Admin dashboard |

---

## Admin area

Administrators use `/auth/login`. A successful admin sign-in opens `/admin/welcome`.

The admin layout has a shared top bar, a sidebar, and a left menu on small screens. The dashboard shows live user, course, question, quiz, and payment totals, and links to the user, quiz, course, and payments reports.

| Screen | Route |
| --- | --- |
| Dashboard | `/admin/welcome` |
| Category | `/admin/category` |
| Courses | `/admin/courses` |
| Quiz | `/admin/quiz` |
| Options | `/admin/answer` |
| Question Bank | `/admin/question` |
| Users | `/admin/user` |
| Paid Subscribers | `/admin/subscription/paid_subscribers` |
| Subscription Plan | `/admin/subscription/plans` |
| Payment | `/admin/payment` |
| Setting | `/admin/setting` (site, payment, maintenance, quiz, and social settings) |

Admin pages use the admin layout only. Public pages keep the public layout even when an administrator is signed in.

---

## Optional sign-in providers

### Google

Add credentials to `.env`. Do not commit real values.

```ini
google.clientId = your-google-oauth-client-id
google.clientSecret = your-google-oauth-client-secret
```

The local redirect URI is `http://127.0.0.1:8001/auth/googleCallback`. Match it to `app.baseURL`. When these values are empty, the login page still shows a Google button with a notice that sign-in is not configured. Email and password login continues to work.

### Facebook

Facebook login reads `setting` rows named `facebook-local`, or `facebook-live` on `course2quiz.algobasket.com`. Those rows are not part of the demo seed. When credentials are missing, Facebook login returns to the login page instead of failing.

Password-reset email is not configured in the default local setup. `/auth/forgot` tells a registered user that reset mail is unavailable.

---

## Project structure

```text
app/
  Config/          Routes, database, and app settings
  Controllers/     Public, auth, quiz, and admin controllers
  Controllers/Admin/
  Models/          Catalog, quiz, user, payment, and report queries
  Views/           Public pages, learner pages, and admin screens
  Views/template/  Public and admin layout
database/
  setup_course2quiz.sql
  patches/         Non-destructive catalog and practice-question updates
public/            Document root
  assets/          CSS, JavaScript, and images, including Bootstrap 5.3.9 and the README banner
  index.php        Front controller
writable/          Cache, logs, sessions, and uploads
env                CodeIgniter environment template
env.local.example  Local development defaults
composer.json
spark              CodeIgniter CLI
```

---

## License

This project is released under the MIT License. See [LICENSE](LICENSE).

CourseToQuiz is published by **Algobasket Production**. The public site footer credits Algobasket Production.
