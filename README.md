![CourseToQuiz — browse courses, practice quizzes, and graded attempts](public/assets/img/coursetoquiz-banner.jpg)

# CourseToQuiz

CourseToQuiz is an Algobasket learning platform. Learners browse courses, practice with quizzes, take graded quizzes, and review membership options. Administrators manage the catalog, question bank, users, subscriptions, payments, and site settings.

![PHP 8.2+](https://img.shields.io/badge/PHP-8.2%2B-777BB4)
![CodeIgniter 4.7.7](https://img.shields.io/badge/CodeIgniter-4.7.7-EF4223)
![Bootstrap 5.3.9](https://img.shields.io/badge/Bootstrap-5.3.9-7952B3)
![License MIT](https://img.shields.io/badge/license-MIT-2ea44f)

[![Sponsor / Donate](https://img.shields.io/badge/Sponsor%20%2F%20Donate-PayPal-00457C?logo=paypal&logoColor=white)](https://paypal.me/algobasket)
[![Sponsor / Donate](https://img.shields.io/badge/Sponsor%20%2F%20Donate-Ko--fi-FF5E5B?logo=ko-fi&logoColor=white)](https://ko-fi.com/algobasket)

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

## Premium and Enterprise

Premium and Enterprise versions are available by contacting the owner at [developer@algobasket.com](mailto:developer@algobasket.com).

## Donate

[![Sponsor / Donate](https://img.shields.io/badge/Sponsor%20%2F%20Donate-PayPal-00457C?logo=paypal&logoColor=white)](https://paypal.me/algobasket)
[![Sponsor / Donate](https://img.shields.io/badge/Sponsor%20%2F%20Donate-Ko--fi-FF5E5B?logo=ko-fi&logoColor=white)](https://ko-fi.com/algobasket)

- PayPal: [https://paypal.me/algobasket](https://paypal.me/algobasket)
- Ko-fi: [https://ko-fi.com/algobasket](https://ko-fi.com/algobasket)
- BTC: `36uSLDtaiBaRrQxgRdC3qdtevLhANBHfd6`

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
mariadb -u root -proot course2quiz < database/patches/seed_gamedev_courses.sql
mariadb -u root -proot course2quiz < database/patches/seed_gamedev_more_courses.sql
mariadb -u root -proot course2quiz < database/patches/restore_demo_practice_questions.sql
mariadb -u root -proot course2quiz < database/patches/add_trending_columns.sql
mariadb -u root -proot course2quiz < database/patches/seed_webdev_courses.sql
mariadb -u root -proot course2quiz < database/patches/seed_crypto_courses.sql
mariadb -u root -proot course2quiz < database/patches/seed_ai_courses.sql
mariadb -u root -proot course2quiz < database/patches/seed_cyber_courses.sql
mariadb -u root -proot course2quiz < database/patches/seed_blockchain_courses.sql
mariadb -u root -proot course2quiz < database/patches/seed_db_network_cloud_courses.sql
mariadb -u root -proot course2quiz < database/patches/seed_linux_courses.sql
mariadb -u root -proot course2quiz < database/patches/seed_iot_courses.sql
```

- `seed_catalog_expansion.sql` adds missing categories, courses, questions, and options without dropping users or quiz attempts.
- `seed_gamedev_courses.sql` adds the Game Development category and its first courses, questions, and options when those rows are missing.
- `seed_gamedev_more_courses.sql` adds the remaining Game Development courses, questions, and options when those rows are missing.
- `restore_demo_practice_questions.sql` adds practice (`real_or_test = 0`) rows when only graded questions exist, and copies their options.
- `add_trending_columns.sql` adds a `trending` flag to `course` and `category` (default 0) so existing rows keep their data.
- `seed_webdev_courses.sql` adds the extra Web Development courses, their quiz rows, and trending flags. It is safe to run twice and does not drop users, courses, or quiz attempts.
- `seed_crypto_courses.sql` adds the extra Cryptocurrency courses, their quiz rows, and trending flags. It is safe to run twice and does not drop users, courses, or quiz attempts.
- `seed_ai_courses.sql` adds the extra Artificial Intelligence courses, their quiz rows, and trending flags. It is safe to run twice and does not drop users, courses, or quiz attempts.
- `seed_cyber_courses.sql` adds the extra Cybersecurity courses, their quiz rows, and trending flags. It is safe to run twice and does not drop users, courses, or quiz attempts.
- `seed_blockchain_courses.sql` adds the extra Blockchain courses, their quiz rows, and trending flags. It is safe to run twice and does not drop users, courses, or quiz attempts.
- `seed_db_network_cloud_courses.sql` adds the extra Databases, Networking, and Cloud courses, their quiz rows, and trending flags. It is safe to run twice and does not drop users, courses, or quiz attempts.
- `seed_linux_courses.sql` adds the extra Linux Administration courses, their quiz rows, and trending flags. It is safe to run twice and does not drop users, courses, or quiz attempts.
- `seed_iot_courses.sql` adds the Internet of Things category, its courses, quiz rows, and trending flags. It is safe to run twice and does not drop users, courses, or quiz attempts.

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

`database/setup_course2quiz.sql` currently seeds **11 categories**, **328 courses**, **3280 question rows** (1640 practice and 1640 graded; the landing page counts **1640** unique questions), and **9840** answer options. Each course has five practice and graded question pairs. Fifty-six courses are marked trending: Linux Admin Basics, Shell Scripting Fundamentals, Linux File System, Linux File Permissions, Linux Process Management, HTML & CSS Essentials, JavaScript Foundations, React Fundamentals, TypeScript for the Web, Next.js App Development, Cryptocurrency Essentials, Bitcoin Basics, Ethereum Fundamentals, Stablecoins Explained, Crypto Wallets and Keys, AI & Machine Learning Intro, Deep Learning Fundamentals, Generative AI Intro, Large Language Models, Computer Vision Basics, Cybersecurity Fundamentals, Network Security for Defenders, Ethical Hacking Basics, Incident Response, Threat Modeling, Secure Coding Practices, Identity and Access Management, Blockchain Fundamentals, Smart Contract Design, Consensus Mechanisms, Ethereum Development, Distributed Ledger Architecture, Blockchain Nodes and Networks, On-Chain Data Models, SQL Fundamentals, Database Design Basics, PostgreSQL Essentials, Database Indexing, Transactions and Locking, TCP/IP Essentials, Network Security Basics, Routing Fundamentals, DNS Resolution, Subnetting Practice, AWS Cloud Intro, Docker & Containers, Kubernetes Orchestration, Cloud Architecture Basics, Serverless Compute, Arduino Basics, ESP32 Development, Raspberry Pi for IoT, MQTT Messaging, Embedded C for IoT, Node-RED Flows, and LoRaWAN Networks.

| Category | Courses |
| --- | --- |
| Linux Administration | Linux Admin Basics, Shell Scripting Fundamentals, Linux File System, Linux File Permissions, Linux Users and Groups, Linux Process Management, Linux Package Management, Linux Disk and Storage, Linux System Logs, Linux Networking Commands, Linux SSH Access, Linux Cron and Scheduling, Linux Text Processing, Linux System Services, Linux Boot Process, Linux Environment Variables, Linux Archive and Compression, Linux Find and Search, Linux Editors Basics, Linux System Monitoring, Linux Kernel Modules, Linux Swap and Memory, Linux Hostname and Time, Linux Troubleshooting Basics |
| Web Development | Web Development Basics, HTML & CSS Essentials, JavaScript Foundations, React Fundamentals, TypeScript for the Web, Next.js App Development, Node.js Backend Basics, Responsive Web Design, CSS Grid and Flexbox, REST API Design, Web Accessibility Basics, Vue.js Essentials, PHP for Web Apps, Git for Web Developers, Bootstrap UI Toolkit, Tailwind CSS Practice, Express.js APIs, Web Performance Basics, Progressive Web Apps, GraphQL for Frontends, Web Security Essentials, Sass and CSS Architecture, Webpack and Frontend Tooling, Full-Stack Web Projects |
| Databases | SQL Fundamentals, Database Design Basics, PostgreSQL Essentials, MySQL Administration, SQL Joins and Queries, Database Indexing, Transactions and Locking, Query Optimization, NoSQL Data Stores, MongoDB Document Basics, Redis Caching Basics, Database Normalization, Stored Procedures and Views, ACID Properties, Database Replication, Backup and Recovery, Data Warehousing, ETL Pipeline Basics, SQLite for Applications, Window Functions, Schema Migrations, Connection Pooling, Graph Database Basics, Database Administration |
| Networking | TCP/IP Essentials, Network Security Basics, Routing Fundamentals, Switching Basics, DNS Resolution, DHCP Addressing, Subnetting Practice, IPv6 Essentials, OSI Model Overview, Ethernet and Cabling, Network Topologies, NAT and Address Sharing, HTTP Protocol Basics, UDP and Real-Time Traffic, Network Troubleshooting, Packet Capture Basics, Load Balancing Concepts, Quality of Service, BGP Routing Overview, LAN and WAN Design, Wireless Networking Basics, Network Monitoring, Bandwidth and Latency, Network Virtualization |
| Cloud | AWS Cloud Intro, Docker & Containers, Microsoft Azure Intro, Google Cloud Intro, Kubernetes Orchestration, Cloud Architecture Basics, Serverless Compute, Cloud Object Storage, Virtual Private Clouds, Cloud Load Balancing, Autoscaling Workloads, Infrastructure as Code, Cloud Monitoring, Managed Cloud Databases, Cloud Message Queues, Content Delivery Networks, Multi-Cloud Basics, Hybrid Cloud Design, Cloud Cost Management, Regions and Availability, Cloud Identity Operations, Container Orchestration Patterns, Cloud Migration Basics, Cloud CI/CD Pipelines |
| Cybersecurity | Cybersecurity Fundamentals, Network Security for Defenders, Ethical Hacking Basics, Incident Response, Threat Modeling, Secure Coding Practices, Identity and Access Management, Password Security, Multi-Factor Authentication, Phishing Defense, Malware Awareness, Endpoint Protection, Firewall Fundamentals, VPN Security, Wireless Security, Email Security, Web Application Security, API Security Basics, Cloud Security Basics, Container Security, Cryptography for Security, Public Key Infrastructure, Security Logging, SIEM Fundamentals, Vulnerability Management, Patch Management, Security Policies, Risk Assessment, Business Continuity, Disaster Recovery Security, Insider Threat Awareness, Social Engineering Defense, Physical Security Basics, Mobile Device Security, IoT Security Basics, Zero Trust Concepts, Security Awareness Training, Digital Forensics Intro, Malware Analysis Intro, Penetration Testing Overview, Red Team and Blue Team, SOC Operations, Threat Intelligence, Data Loss Prevention, Backup Security, Secure Remote Work, Browser Security, DNS Security Basics, Supply Chain Security, Privacy and Data Protection |
| Blockchain | Blockchain Fundamentals, Smart Contract Design, Consensus Mechanisms, Ethereum Development, Distributed Ledger Architecture, Blockchain Nodes and Networks, On-Chain Data Models, Permissioned Blockchains, Public Blockchain Networks, Block Structure and Headers, Merkle Trees in Ledgers, Cryptographic Hashes for Chains, Digital Signatures on Chains, Transaction Lifecycle, Mempool and Block Assembly, Forks and Chain Reorganization, Finality and Confirmations, Peer-to-Peer Ledger Gossip, Light Clients and SPV, Blockchain State Machines, Account Model and UTXO, Gas and Execution Fees, EVM Execution Basics, Solidity Language Basics, Smart Contract Testing, Contract Upgrade Patterns, Oracles for Smart Contracts, Event Logs and Indexing, Blockchain Indexers, Interoperability Protocols, Cross-Chain Messaging, Rollup Architecture, State Channels, Sidechains and Child Chains, Sharding Concepts, Zero-Knowledge Proofs for Chains, Privacy-Preserving Ledgers, Identity on Distributed Ledgers, Supply Chain Ledgers, Token Standards Overview, NFT Technical Standards, DAO Technical Design, On-Chain Governance Mechanics, Blockchain Security Reviews, Smart Contract Auditing, Formal Verification for Contracts, Blockchain Client Development, RPC and Node APIs, Testnets and Local Chains, Enterprise Blockchain Use Cases |
| Artificial Intelligence | AI & Machine Learning Intro, Neural Network Basics, Deep Learning Fundamentals, Generative AI Intro, Prompt Engineering, Computer Vision Basics, Natural Language Processing, Supervised Learning Methods, Unsupervised Learning Methods, Reinforcement Learning, Model Evaluation Metrics, Feature Engineering, Decision Trees and Forests, Recommendation Systems, Speech Recognition Basics, AI Ethics and Bias, Large Language Models, Retrieval Augmented Generation, MLOps Basics, Time Series Forecasting, Clustering Methods, Dimensionality Reduction, Transfer Learning, AI Chatbot Design, Object Detection, Embeddings and Vectors, AI Search Ranking, Responsible AI Deployment, Fine-Tuning Models, AI Agents and Tools |
| Cryptocurrency | Cryptocurrency Essentials, Bitcoin Basics, Ethereum Fundamentals, Crypto Wallets and Keys, Stablecoins Explained, Crypto Trading Basics, DeFi Introduction, NFT Fundamentals, Crypto Smart Contracts, Crypto Mining Basics, Proof of Stake Essentials, Crypto Security Practices, Tokenomics Basics, Crypto Exchanges, Layer 2 Scaling, Crypto Regulation Overview, On-Chain Analysis, Crypto Payments, DAO Governance, Tokens and Meme Coins, Crypto Tax Basics, Hardware Wallets, Cross-Chain Bridges, Web3 Identity |
| Game Development | Unity, Unreal Engine, Lua, Roblox, Game Design Basics, Godot Engine, C# for Game Development, 2D Game Development, Motion Graphics, Computer Graphics, C++ for Gaming, Three.js, Web Games, Mobile Games, Game Physics, Level Design, Pixel Art, Blender for Games, Game Shaders, Game Audio, Multiplayer Games, Phaser, Character Animation, Narrative Design |
| Internet of Things | Arduino Basics, ESP32 Development, Raspberry Pi for IoT, MQTT Messaging, IoT Sensors and Actuators, Embedded C for IoT, Node-RED Flows, LoRaWAN Networks, Home Automation Basics, Industrial IoT Overview, IoT Device Security, Edge Computing for IoT, Zigbee and Thread, BLE for IoT, MicroPython on Boards, GPIO and Serial Buses, Sensor Calibration, IoT Data Dashboards, Digital Twins Basics, CoAP and Lightweight Protocols, Firmware Updates for Devices, IoT Gateways, Power Management for Devices, RTOS for Embedded Devices, SCADA and IIoT, Smart Agriculture IoT, Wearable IoT Devices, IoT Cloud Platforms, Time Series for IoT, IoT Prototyping Labs |

The same catalog is added by `database/patches/seed_catalog_expansion.sql` when those rows are missing. Existing databases that already have the original 15 courses can add the extra Web Development rows with `database/patches/seed_webdev_courses.sql`, the extra Cryptocurrency rows with `database/patches/seed_crypto_courses.sql`, the extra Artificial Intelligence rows with `database/patches/seed_ai_courses.sql`, the extra Cybersecurity rows with `database/patches/seed_cyber_courses.sql`, the extra Blockchain rows with `database/patches/seed_blockchain_courses.sql`, the extra Databases, Networking, and Cloud rows with `database/patches/seed_db_network_cloud_courses.sql`, the extra Linux Administration rows with `database/patches/seed_linux_courses.sql`, the Game Development category and its first eight courses with `database/patches/seed_gamedev_courses.sql`, the remaining Game Development courses with `database/patches/seed_gamedev_more_courses.sql`, and the Internet of Things category with `database/patches/seed_iot_courses.sql`.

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

The local redirect URI is `http://127.0.0.1:8001/auth/googleCallback`. Match it to `app.baseURL`. Login and register both show a Google button. When these values are empty, clicking the button returns to the same auth page with a notice that Google login is not configured yet. Email and password login continues to work.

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
