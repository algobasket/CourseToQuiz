#!/usr/bin/env python3
"""Generate course cover images and SQL seed fragments for the demo catalog."""

from __future__ import annotations

from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

from ai_extra_catalog import (
    AI_EXTRA_COURSES,
    AI_EXTRA_QUESTIONS,
    AI_TRENDING_SLUGS,
)
from blockchain_extra_catalog import (
    BLOCKCHAIN_EXTRA_COURSES,
    BLOCKCHAIN_EXTRA_QUESTIONS,
    BLOCKCHAIN_TRENDING_SLUGS,
)
from cyber_extra_catalog import (
    CYBER_EXTRA_COURSES,
    CYBER_EXTRA_QUESTIONS,
    CYBER_TRENDING_SLUGS,
)
from cloud_extra_catalog import (
    CLOUD_EXTRA_COURSES,
    CLOUD_EXTRA_QUESTIONS,
    CLOUD_TRENDING_SLUGS,
)
from crypto_extra_catalog import (
    CRYPTO_EXTRA_COURSES,
    CRYPTO_EXTRA_QUESTIONS,
    CRYPTO_TRENDING_SLUGS,
)
from databases_extra_catalog import (
    DATABASES_EXTRA_COURSES,
    DATABASES_EXTRA_QUESTIONS,
    DATABASES_TRENDING_SLUGS,
)
from linux_extra_catalog import (
    LINUX_EXTRA_COURSES,
    LINUX_EXTRA_QUESTIONS,
    LINUX_TRENDING_SLUGS,
)
from networking_extra_catalog import (
    NETWORKING_EXTRA_COURSES,
    NETWORKING_EXTRA_QUESTIONS,
    NETWORKING_TRENDING_SLUGS,
)
from webdev_extra_catalog import (
    TRENDING_COURSE_SLUGS as WEBDEV_TRENDING_SLUGS,
    WEBDEV_EXTRA_COURSES,
    WEBDEV_EXTRA_QUESTIONS,
)

TRENDING_COURSE_SLUGS = (
    WEBDEV_TRENDING_SLUGS
    + CRYPTO_TRENDING_SLUGS
    + AI_TRENDING_SLUGS
    + CYBER_TRENDING_SLUGS
    + BLOCKCHAIN_TRENDING_SLUGS
    + DATABASES_TRENDING_SLUGS
    + NETWORKING_TRENDING_SLUGS
    + CLOUD_TRENDING_SLUGS
    + LINUX_TRENDING_SLUGS
)

ROOT = Path(__file__).resolve().parents[1]
IMG_DIR = ROOT / "public" / "assets" / "img" / "course"
IMG_DIR_LEGACY = ROOT / "assets" / "img" / "course"
DATE = "01-01-2026"

CATEGORIES = [
    ("Linux Administration", "linux"),
    ("Web Development", "webdev"),
    ("Databases", "databases"),
    ("Networking", "networking"),
    ("Cloud", "cloud"),
    ("Cybersecurity", "cybersecurity"),
    ("Blockchain", "blockchain"),
    ("Artificial Intelligence", "ai"),
    ("Cryptocurrency", "crypto"),
]

# (title, slug, category_name)
COURSES = [
    ("Linux Admin Basics", "linuxadmin", "linux"),
    ("Shell Scripting Fundamentals", "shellscripting", "linux"),
    ("Web Development Basics", "webdev", "webdev"),
    ("HTML & CSS Essentials", "htmlcss", "webdev"),
    ("JavaScript Foundations", "javascriptfoundations", "webdev"),
    ("SQL Fundamentals", "sqlfundamentals", "databases"),
    ("Database Design Basics", "databasedesign", "databases"),
    ("TCP/IP Essentials", "tcpipessentials", "networking"),
    ("Network Security Basics", "networksecurity", "networking"),
    ("AWS Cloud Intro", "awscloudintro", "cloud"),
    ("Docker & Containers", "dockercontainers", "cloud"),
    ("Cybersecurity Fundamentals", "cybersecurityfundamentals", "cybersecurity"),
    ("Blockchain Fundamentals", "blockchainfundamentals", "blockchain"),
    ("AI & Machine Learning Intro", "aimlintro", "ai"),
    ("Cryptocurrency Essentials", "cryptoessentials", "crypto"),
    *WEBDEV_EXTRA_COURSES,
    *CRYPTO_EXTRA_COURSES,
    *AI_EXTRA_COURSES,
    *CYBER_EXTRA_COURSES,
    *BLOCKCHAIN_EXTRA_COURSES,
    *DATABASES_EXTRA_COURSES,
    *NETWORKING_EXTRA_COURSES,
    *CLOUD_EXTRA_COURSES,
    *LINUX_EXTRA_COURSES,
]

# Per course: list of (question, level, [(option, is_answer), ...])
QUESTIONS_BY_SLUG: dict[str, list[tuple[str, str, list[tuple[str, int]]]]] = {
    "linuxadmin": [
        (
            "What command lists directory contents?",
            "easy",
            [("ls", 1), ("dir", 0), ("list", 0)],
        ),
        (
            "Which user is the superuser on Linux?",
            "easy",
            [("root", 1), ("admin", 0), ("guest", 0)],
        ),
        (
            "Which command changes file permissions?",
            "easy",
            [("chmod", 1), ("chown", 0), ("chgrp", 0)],
        ),
        (
            "What does the pwd command print?",
            "easy",
            [("Current working directory", 1), ("Password file", 0), ("Process list", 0)],
        ),
        (
            "Which signal stops a process by default?",
            "medium",
            [("SIGTERM", 1), ("SIGKILL", 0), ("SIGSTOP", 0)],
        ),
    ],
    "shellscripting": [
        (
            "Which line starts a Bash script?",
            "easy",
            [("#!/bin/bash", 1), ("#!/bin/sh", 0), ("#shell", 0)],
        ),
        (
            "How do you assign a variable in Bash?",
            "easy",
            [("name=value", 1), ("let name = value", 0), ("var name := value", 0)],
        ),
        (
            "Which test checks if a file exists?",
            "medium",
            [("[[ -f file ]]", 1), ("[[ -d file ]]", 0), ("[[ -x file ]]", 0)],
        ),
        (
            "What does $? hold after a command?",
            "medium",
            [("Exit status of last command", 1), ("Process ID", 0), ("User ID", 0)],
        ),
        (
            "Which loop iterates over words in Bash?",
            "easy",
            [("for", 1), ("while", 0), ("until", 0)],
        ),
    ],
    "webdev": [
        (
            "What does HTML stand for?",
            "easy",
            [("HyperText Markup Language", 1), ("High Transfer Markup Language", 0), ("Home Tool Markup Language", 0)],
        ),
        (
            "Which tag creates a hyperlink?",
            "easy",
            [("<a>", 1), ("<link>", 0), ("<href>", 0)],
        ),
        (
            "Which HTTP method is idempotent for updates?",
            "medium",
            [("PUT", 1), ("POST", 0), ("PATCH", 0)],
        ),
        (
            "What status code means Not Found?",
            "easy",
            [("404", 1), ("500", 0), ("301", 0)],
        ),
        (
            "Which header carries cookies from the browser?",
            "medium",
            [("Cookie", 1), ("Set-Cookie", 0), ("Authorization", 0)],
        ),
    ],
    "htmlcss": [
        (
            "Which element is for the main page heading?",
            "easy",
            [("<h1>", 1), ("<head>", 0), ("<header>", 0)],
        ),
        (
            "Which CSS property sets text color?",
            "easy",
            [("color", 1), ("background", 0), ("font-color", 0)],
        ),
        (
            "What does display: flex do?",
            "medium",
            [("Enables flexbox layout", 1), ("Hides the element", 0), ("Floats the element", 0)],
        ),
        (
            "Which attribute makes an input required?",
            "easy",
            [("required", 1), ("mandatory", 0), ("validate", 0)],
        ),
        (
            "Which unit is relative to root font size?",
            "medium",
            [("rem", 1), ("em", 0), ("px", 0)],
        ),
    ],
    "javascriptfoundations": [
        (
            "How do you declare a block-scoped variable?",
            "easy",
            [("let", 1), ("var", 0), ("define", 0)],
        ),
        (
            "Which method parses JSON text?",
            "easy",
            [("JSON.parse", 1), ("JSON.stringify", 0), ("parseJSON", 0)],
        ),
        (
            "What is the type of null in JavaScript?",
            "medium",
            [("object", 1), ("null", 0), ("undefined", 0)],
        ),
        (
            "Which operator checks strict equality?",
            "easy",
            [("===", 1), ("==", 0), ("=", 0)],
        ),
        (
            "Which array method returns a new filtered array?",
            "medium",
            [("filter", 1), ("map", 0), ("forEach", 0)],
        ),
    ],
    "sqlfundamentals": [
        (
            "Which clause filters rows after grouping?",
            "medium",
            [("HAVING", 1), ("WHERE", 0), ("FILTER", 0)],
        ),
        (
            "Which keyword removes duplicate rows?",
            "easy",
            [("DISTINCT", 1), ("UNIQUE", 0), ("DEDUP", 0)],
        ),
        (
            "What does JOIN combine?",
            "easy",
            [("Rows from two tables", 1), ("Columns only", 0), ("Databases", 0)],
        ),
        (
            "Which type enforces uniqueness and NOT NULL?",
            "medium",
            [("PRIMARY KEY", 1), ("INDEX", 0), ("CHECK", 0)],
        ),
        (
            "Which command rolls back a transaction?",
            "easy",
            [("ROLLBACK", 1), ("COMMIT", 0), ("SAVEPOINT", 0)],
        ),
    ],
    "databasedesign": [
        (
            "First normal form removes what?",
            "medium",
            [("Repeating groups", 1), ("All joins", 0), ("Primary keys", 0)],
        ),
        (
            "A foreign key enforces what?",
            "easy",
            [("Referential integrity", 1), ("Encryption", 0), ("Indexing only", 0)],
        ),
        (
            "What is a surrogate key?",
            "medium",
            [("System-generated identifier", 1), ("Natural business key", 0), ("Composite key only", 0)],
        ),
        (
            "Which relationship needs a junction table?",
            "medium",
            [("Many-to-many", 1), ("One-to-one", 0), ("One-to-many", 0)],
        ),
        (
            "Denormalization is used to improve what?",
            "easy",
            [("Read performance", 1), ("Write safety only", 0), ("Backup size", 0)],
        ),
    ],
    "tcpipessentials": [
        (
            "Which layer handles routing between networks?",
            "medium",
            [("Network layer", 1), ("Data link layer", 0), ("Application layer", 0)],
        ),
        (
            "What does DNS resolve?",
            "easy",
            [("Domain names to IP addresses", 1), ("MAC to IP", 0), ("Ports to services", 0)],
        ),
        (
            "Which protocol is connection-oriented?",
            "easy",
            [("TCP", 1), ("UDP", 0), ("ICMP", 0)],
        ),
        (
            "What is the default subnet mask for a /24 network?",
            "medium",
            [("255.255.255.0", 1), ("255.255.0.0", 0), ("255.0.0.0", 0)],
        ),
        (
            "Which port is commonly used for HTTPS?",
            "easy",
            [("443", 1), ("80", 0), ("22", 0)],
        ),
    ],
    "networksecurity": [
        (
            "What does a firewall primarily filter?",
            "easy",
            [("Network traffic", 1), ("Disk encryption", 0), ("CPU usage", 0)],
        ),
        (
            "Which attack floods a service with traffic?",
            "easy",
            [("DoS", 1), ("XSS", 0), ("CSRF", 0)],
        ),
        (
            "VPNs primarily provide what on public networks?",
            "medium",
            [("Encrypted tunnel", 1), ("Faster DNS", 0), ("MAC filtering", 0)],
        ),
        (
            "What does MFA add beyond a password?",
            "easy",
            [("Another authentication factor", 1), ("Longer sessions only", 0), ("Open ports", 0)],
        ),
        (
            "Which protocol secures web traffic?",
            "easy",
            [("TLS", 1), ("FTP", 0), ("Telnet", 0)],
        ),
    ],
    "awscloudintro": [
        (
            "What is an AWS Region?",
            "easy",
            [("Geographic area with data centers", 1), ("A single server", 0), ("A VPC only", 0)],
        ),
        (
            "Which service provides object storage?",
            "easy",
            [("Amazon S3", 1), ("Amazon EBS", 0), ("Amazon RDS", 0)],
        ),
        (
            "EC2 provides what?",
            "easy",
            [("Virtual servers", 1), ("DNS only", 0), ("Email delivery", 0)],
        ),
        (
            "IAM controls what in AWS?",
            "medium",
            [("Access and permissions", 1), ("Billing reports only", 0), ("Subnet sizing", 0)],
        ),
        (
            "What is an Availability Zone?",
            "medium",
            [("Isolated data center within a Region", 1), ("Global edge location", 0), ("S3 bucket", 0)],
        ),
    ],
    "dockercontainers": [
        (
            "What is a Docker image?",
            "easy",
            [("Read-only template for containers", 1), ("Running process only", 0), ("Volume mount", 0)],
        ),
        (
            "Which file defines a Docker image build?",
            "easy",
            [("Dockerfile", 1), ("compose.yml only", 0), ("container.json", 0)],
        ),
        (
            "What does docker run start?",
            "easy",
            [("A container from an image", 1), ("Only a registry", 0), ("A VM hypervisor", 0)],
        ),
        (
            "Docker Compose is used for what?",
            "medium",
            [("Multi-container applications", 1), ("Kernel tuning", 0), ("IAM policies", 0)],
        ),
        (
            "A container shares what with its host?",
            "medium",
            [("The OS kernel", 1), ("Its own full OS kernel", 0), ("Physical RAM only", 0)],
        ),
    ],
    "cybersecurityfundamentals": [
        (
            "What is phishing?",
            "easy",
            [("Tricking users to reveal credentials", 1), ("Port scanning only", 0), ("Disk formatting", 0)],
        ),
        (
            "CIA triad stands for Confidentiality, Integrity, and what?",
            "easy",
            [("Availability", 1), ("Authentication", 0), ("Authorization", 0)],
        ),
        (
            "Hashing is primarily used for what?",
            "medium",
            [("Verifying data integrity", 1), ("Encrypting reversible secrets", 0), ("Compressing backups", 0)],
        ),
        (
            "Least privilege means users get what?",
            "easy",
            [("Minimum access needed", 1), ("Admin rights by default", 0), ("Shared accounts", 0)],
        ),
        (
            "A vulnerability scan finds what?",
            "medium",
            [("Known weaknesses", 1), ("Guaranteed exploits only", 0), ("Employee passwords in clear text", 0)],
        ),
    ],
    "blockchainfundamentals": [
        (
            "What is a blockchain at a high level?",
            "easy",
            [("A distributed ledger of linked records", 1), ("A single-company SQL database", 0), ("A browser cache", 0)],
        ),
        (
            "What links one block to the previous block?",
            "easy",
            [("The previous block's hash", 1), ("The next miner name", 0), ("A random UUID only", 0)],
        ),
        (
            "What is a common role of mining in proof-of-work chains?",
            "medium",
            [("Validating transactions and securing the network", 1), ("Printing paper money", 0), ("Deleting history", 0)],
        ),
        (
            "What is a smart contract?",
            "medium",
            [("Self-executing code on a blockchain", 1), ("A legal PDF attachment", 0), ("An email template", 0)],
        ),
        (
            "Immutability in a blockchain context means what?",
            "easy",
            [("Past records are extremely hard to alter", 1), ("Data expires every hour", 0), ("Anyone can erase all blocks", 0)],
        ),
    ],
    "aimlintro": [
        (
            "What does ML stand for?",
            "easy",
            [("Machine Learning", 1), ("Manual Logic", 0), ("Managed Linux", 0)],
        ),
        (
            "Supervised learning typically uses what kind of data?",
            "easy",
            [("Labeled examples", 1), ("Only unlabeled noise", 0), ("Encrypted hashes only", 0)],
        ),
        (
            "What is overfitting?",
            "medium",
            [("The model memorizes training data and generalizes poorly", 1), ("The model always under-trains", 0), ("The dataset is too small to open", 0)],
        ),
        (
            "Neural networks are loosely inspired by what?",
            "easy",
            [("Biological neurons", 1), ("Fiber-optic cables", 0), ("Spreadsheet formulas", 0)],
        ),
        (
            "What is an inference step in ML?",
            "medium",
            [("Using a trained model to make predictions", 1), ("Deleting the training set", 0), ("Reinstalling the OS", 0)],
        ),
    ],
    "cryptoessentials": [
        (
            "Under what pseudonym was Bitcoin introduced?",
            "easy",
            [("Satoshi Nakamoto", 1), ("Alan Turing", 0), ("Vitalik Buterin", 0)],
        ),
        (
            "A cryptocurrency wallet primarily stores what?",
            "easy",
            [("Cryptographic keys", 1), ("Physical coins in a vault", 0), ("Plaintext passwords only", 0)],
        ),
        (
            "Your public key or address is mainly used to do what?",
            "easy",
            [("Receive funds", 1), ("Mine blocks without software", 0), ("Shut down the network", 0)],
        ),
        (
            "What does the term altcoin mean?",
            "medium",
            [("An alternative cryptocurrency besides Bitcoin", 1), ("A coin made only of aluminum", 0), ("A expired stock ticker", 0)],
        ),
        (
            "What records Bitcoin ownership transfers?",
            "medium",
            [("The public distributed ledger", 1), ("A single private spreadsheet", 0), ("DNS TXT records only", 0)],
        ),
    ],
    **WEBDEV_EXTRA_QUESTIONS,
    **CRYPTO_EXTRA_QUESTIONS,
    **AI_EXTRA_QUESTIONS,
    **CYBER_EXTRA_QUESTIONS,
    **BLOCKCHAIN_EXTRA_QUESTIONS,
    **DATABASES_EXTRA_QUESTIONS,
    **NETWORKING_EXTRA_QUESTIONS,
    **CLOUD_EXTRA_QUESTIONS,
    **LINUX_EXTRA_QUESTIONS,
}

PALETTES = [
    "#1e3a5f",
    "#2d5a27",
    "#5c2d6e",
    "#8b4513",
    "#006d77",
    "#b5651d",
    "#4a4e69",
    "#3d405b",
    "#1b4332",
    "#5c4d7d",
    "#0f4c5c",
    "#6a040f",
    "#2b2d42",
    "#7209b7",
    "#f77f00",
]


def escape_sql(s: str) -> str:
    return s.replace("\\", "\\\\").replace("'", "''")


def trending_flag(slug: str) -> int:
    return 1 if slug in TRENDING_COURSE_SLUGS else 0


def make_images() -> None:
    IMG_DIR.mkdir(parents=True, exist_ok=True)
    IMG_DIR_LEGACY.mkdir(parents=True, exist_ok=True)
    try:
        font_lg = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 28)
        font_sm = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf", 18)
    except OSError:
        font_lg = ImageFont.load_default()
        font_sm = ImageFont.load_default()

    extra_slugs = {slug for _title, slug, _cat in (*WEBDEV_EXTRA_COURSES, *CRYPTO_EXTRA_COURSES, *AI_EXTRA_COURSES, *CYBER_EXTRA_COURSES, *BLOCKCHAIN_EXTRA_COURSES, *DATABASES_EXTRA_COURSES, *NETWORKING_EXTRA_COURSES, *CLOUD_EXTRA_COURSES, *LINUX_EXTRA_COURSES)}
    for idx, (title, slug, _cat) in enumerate(COURSES):
        color = PALETTES[idx % len(PALETTES)]
        for size, suffix in ((800, ""), (320, "_thumb")):
            path = IMG_DIR / f"{slug}{suffix}.png"
            if slug not in extra_slugs and path.exists():
                legacy = IMG_DIR_LEGACY / path.name
                if not legacy.exists():
                    legacy.write_bytes(path.read_bytes())
                continue
            w, h = (800, 450) if suffix == "" else (320, 180)
            img = Image.new("RGB", (w, h), color)
            draw = ImageDraw.Draw(img)
            words = title.split()
            line1, line2 = " ".join(words[: len(words) // 2 + len(words) % 2]), " ".join(words[len(words) // 2 + len(words) % 2 :])
            if line2 == "":
                line1, line2 = title, ""
            draw.text((w // 2, h // 2 - (12 if line2 else 0)), line1, fill="white", font=font_lg, anchor="mm")
            if line2:
                draw.text((w // 2, h // 2 + 28), line2, fill="#e0e0e0", font=font_sm, anchor="mm")
            img.save(path, "PNG")
            (IMG_DIR_LEGACY / path.name).write_bytes(path.read_bytes())
            print(f"Wrote {path}")


def emit_setup_sql() -> str:
    lines: list[str] = []
    lines.append("-- Demo catalog: categories, courses, questions, and options")
    lines.append("")
    lines.append("INSERT INTO category (id, category_title, category_name, parent_id, created, status) VALUES")
    cat_rows = []
    for i, (title, slug) in enumerate(CATEGORIES, start=1):
        cat_rows.append(
            f"({i}, '{escape_sql(title)}', '{escape_sql(slug)}', 0, '{DATE}', 1)"
        )
    lines.append(",\n".join(cat_rows) + ";")
    lines.append("")

    lines.append("INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending) VALUES")
    course_rows = []
    cat_id_by_slug = {slug: i for i, (_, slug) in enumerate(CATEGORIES, start=1)}
    for i, (title, slug, cat_slug) in enumerate(COURSES, start=1):
        cid = cat_id_by_slug[cat_slug]
        img = f"assets/img/course/{slug}_thumb.png"
        course_rows.append(
            f"({i}, '{escape_sql(title)}', '{escape_sql(slug)}', {cid}, '{img}', '{DATE}', '{DATE}', 1, {trending_flag(slug)})"
        )
    lines.append(",\n".join(course_rows) + ";")
    lines.append("")

    qid = 1
    oid = 1
    q_inserts: list[str] = []
    o_inserts: list[str] = []
    for ci, (_title, slug, cat_slug) in enumerate(COURSES, start=1):
        cat_id = cat_id_by_slug[cat_slug]
        for q_title, level, options in QUESTIONS_BY_SLUG[slug]:
            for real_or_test in (0, 1):
                q_inserts.append(
                    f"({qid}, '{escape_sql(q_title)}', {ci}, {cat_id}, '{level}', {real_or_test}, '{DATE}', '{DATE}', 1)"
                )
                for opt_title, is_answer in options:
                    o_inserts.append(
                        f"('{escape_sql(opt_title)}', {qid}, {is_answer}, 1)"
                    )
                qid += 1
    lines.append(
        "INSERT INTO questions (id, question_title, course_id, category_id, level, real_or_test, created, updated, status) VALUES"
    )
    lines.append(",\n".join(q_inserts) + ";")
    lines.append("")
    lines.append("INSERT INTO options (option_title, question_id, is_answer, status) VALUES")
    lines.append(",\n".join(o_inserts) + ";")
    return "\n".join(lines)


def emit_patch_sql() -> str:
    """Non-destructive patch for an existing course2quiz database."""
    lines: list[str] = [
        "-- Expand demo catalog without removing users, subscriptions, or quiz attempts.",
        "USE course2quiz;",
        "",
    ]
    for title, slug in CATEGORIES:
        lines.append(
            f"INSERT INTO category (category_title, category_name, parent_id, created, status)\n"
            f"SELECT '{escape_sql(title)}', '{escape_sql(slug)}', 0, '{DATE}', 1\n"
            f"WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = '{escape_sql(slug)}');"
        )
    lines.append("")
    for title, slug, cat_slug in COURSES:
        img = f"assets/img/course/{slug}_thumb.png"
        lines.append(
            f"INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)\n"
            f"SELECT '{escape_sql(title)}', '{escape_sql(slug)}', c.id, '{img}', '{DATE}', '{DATE}', 1\n"
            f"FROM category c WHERE c.category_name = '{escape_sql(cat_slug)}'\n"
            f"AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = '{escape_sql(slug)}');"
        )
    lines.append("")
    lines.append(
        "UPDATE course co\n"
        "INNER JOIN category c ON c.category_name = 'webdev'\n"
        "SET co.category_id = c.id\n"
        "WHERE co.course_name = 'webdev';"
    )
    lines.append("")
    # Ensure linuxadmin stays on linux category
    lines.append(
        "UPDATE course co\n"
        "INNER JOIN category c ON c.category_name = 'linux'\n"
        "SET co.category_id = c.id\n"
        "WHERE co.course_name = 'linuxadmin';"
    )
    lines.append("")
    lines.append(
        "UPDATE course\n"
        f"SET image_link = 'assets/img/course/webdev_thumb.png', updated = '{DATE}'\n"
        "WHERE course_name = 'webdev';"
    )
    lines.append("")
    lines.append(
        "UPDATE questions q\n"
        "INNER JOIN course c ON c.id = q.course_id\n"
        "SET q.category_id = c.category_id\n"
        "WHERE q.category_id <> c.category_id;"
    )
    lines.append("")
    for opt_title, is_answer in (("CSS", 1), ("HTML", 0), ("SQL", 0)):
        lines.append(
            "INSERT INTO options (option_title, question_id, is_answer, status)\n"
            f"SELECT '{escape_sql(opt_title)}', q.id, {is_answer}, 1\n"
            "FROM course co\n"
            "INNER JOIN questions q ON q.course_id = co.id\n"
            "WHERE co.course_name = 'webdev'\n"
            "  AND q.question_title = 'Which language styles a web page?'\n"
            f"  AND NOT EXISTS (SELECT 1 FROM options o WHERE o.question_id = q.id AND o.option_title = '{escape_sql(opt_title)}');"
        )
        lines.append("")

    for _title, slug, cat_slug in COURSES:
        for q_title, level, options in QUESTIONS_BY_SLUG[slug]:
            for real_or_test in (0, 1):
                lines.append(
                    f"INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)\n"
                    f"SELECT '{escape_sql(q_title)}', co.id, cat.id, '{level}', {real_or_test}, '{DATE}', '{DATE}', 1\n"
                    f"FROM course co\n"
                    f"INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = '{escape_sql(cat_slug)}'\n"
                    f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                    f"AND NOT EXISTS (\n"
                    f"  SELECT 1 FROM questions q\n"
                    f"  WHERE q.course_id = co.id AND q.question_title = '{escape_sql(q_title)}'\n"
                    f"    AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                    f");"
                )
                lines.append("")
                for opt_title, is_answer in options:
                    lines.append(
                        f"INSERT INTO options (option_title, question_id, is_answer, status)\n"
                        f"SELECT '{escape_sql(opt_title)}', q.id, {is_answer}, 1\n"
                        f"FROM course co\n"
                        f"INNER JOIN questions q ON q.course_id = co.id\n"
                        f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                        f"  AND q.question_title = '{escape_sql(q_title)}'\n"
                        f"  AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                        f"AND NOT EXISTS (\n"
                        f"  SELECT 1 FROM options o\n"
                        f"  WHERE o.question_id = q.id AND o.option_title = '{escape_sql(opt_title)}'\n"
                        f");"
                    )
                    lines.append("")
    return "\n".join(lines)


def emit_webdev_patch_sql() -> str:
    """Add extra Web Development courses and trending flags without dropping data."""
    lines: list[str] = [
        "-- Add Web Development catalog courses, quiz rows, and trending flags.",
        "-- Non-destructive: does not drop users, courses, or quiz attempts.",
        "-- Safe to run more than once.",
        "USE course2quiz;",
        "",
        "SET @db := DATABASE();",
        "",
        "SET @course_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'course'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @course_sql := IF(",
        "  @course_trending = 0,",
        "  'ALTER TABLE course ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE course_stmt FROM @course_sql;",
        "EXECUTE course_stmt;",
        "DEALLOCATE PREPARE course_stmt;",
        "",
        "SET @category_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'category'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @category_sql := IF(",
        "  @category_trending = 0,",
        "  'ALTER TABLE category ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE category_stmt FROM @category_sql;",
        "EXECUTE category_stmt;",
        "DEALLOCATE PREPARE category_stmt;",
        "",
    ]
    extra_slugs = {slug for _title, slug, _cat in WEBDEV_EXTRA_COURSES}
    for title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        img = f"assets/img/course/{slug}_thumb.png"
        lines.append(
            f"INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)\n"
            f"SELECT '{escape_sql(title)}', '{escape_sql(slug)}', c.id, '{img}', '{DATE}', '{DATE}', 1, {trending_flag(slug)}\n"
            f"FROM category c WHERE c.category_name = '{escape_sql(cat_slug)}'\n"
            f"AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = '{escape_sql(slug)}');"
        )
        lines.append("")
        lines.append(
            f"UPDATE course\n"
            f"SET image_link = '{img}', status = 1, updated = '{DATE}'\n"
            f"WHERE course_name = '{escape_sql(slug)}'\n"
            f"  AND (image_link IS NULL OR image_link = '' OR image_link <> '{img}');"
        )
        lines.append("")

    for _title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        for q_title, level, options in QUESTIONS_BY_SLUG[slug]:
            for real_or_test in (0, 1):
                lines.append(
                    f"INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)\n"
                    f"SELECT '{escape_sql(q_title)}', co.id, cat.id, '{level}', {real_or_test}, '{DATE}', '{DATE}', 1\n"
                    f"FROM course co\n"
                    f"INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = '{escape_sql(cat_slug)}'\n"
                    f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                    f"AND NOT EXISTS (\n"
                    f"  SELECT 1 FROM questions q\n"
                    f"  WHERE q.course_id = co.id AND q.question_title = '{escape_sql(q_title)}'\n"
                    f"    AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                    f");"
                )
                lines.append("")
                for opt_title, is_answer in options:
                    lines.append(
                        f"INSERT INTO options (option_title, question_id, is_answer, status)\n"
                        f"SELECT '{escape_sql(opt_title)}', q.id, {is_answer}, 1\n"
                        f"FROM course co\n"
                        f"INNER JOIN questions q ON q.course_id = co.id\n"
                        f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                        f"  AND q.question_title = '{escape_sql(q_title)}'\n"
                        f"  AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                        f"AND NOT EXISTS (\n"
                        f"  SELECT 1 FROM options o\n"
                        f"  WHERE o.question_id = q.id AND o.option_title = '{escape_sql(opt_title)}'\n"
                        f");"
                    )
                    lines.append("")

    trending_list = ", ".join(f"'{escape_sql(slug)}'" for slug in WEBDEV_TRENDING_SLUGS)
    lines.append(
        "UPDATE course\n"
        "SET trending = 1\n"
        f"WHERE course_name IN ({trending_list});"
    )
    lines.append("")
    return "\n".join(lines)


def emit_crypto_patch_sql() -> str:
    """Add extra Cryptocurrency courses and trending flags without dropping data."""
    lines: list[str] = [
        "-- Add Cryptocurrency catalog courses, quiz rows, and trending flags.",
        "-- Non-destructive: does not drop users, courses, or quiz attempts.",
        "-- Safe to run more than once.",
        "USE course2quiz;",
        "",
        "SET @db := DATABASE();",
        "",
        "SET @course_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'course'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @course_sql := IF(",
        "  @course_trending = 0,",
        "  'ALTER TABLE course ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE course_stmt FROM @course_sql;",
        "EXECUTE course_stmt;",
        "DEALLOCATE PREPARE course_stmt;",
        "",
        "SET @category_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'category'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @category_sql := IF(",
        "  @category_trending = 0,",
        "  'ALTER TABLE category ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE category_stmt FROM @category_sql;",
        "EXECUTE category_stmt;",
        "DEALLOCATE PREPARE category_stmt;",
        "",
    ]
    extra_slugs = {slug for _title, slug, _cat in CRYPTO_EXTRA_COURSES}
    for title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        img = f"assets/img/course/{slug}_thumb.png"
        lines.append(
            f"INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)\n"
            f"SELECT '{escape_sql(title)}', '{escape_sql(slug)}', c.id, '{img}', '{DATE}', '{DATE}', 1, {trending_flag(slug)}\n"
            f"FROM category c WHERE c.category_name = '{escape_sql(cat_slug)}'\n"
            f"AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = '{escape_sql(slug)}');"
        )
        lines.append("")
        lines.append(
            f"UPDATE course\n"
            f"SET image_link = '{img}', status = 1, updated = '{DATE}'\n"
            f"WHERE course_name = '{escape_sql(slug)}'\n"
            f"  AND (image_link IS NULL OR image_link = '' OR image_link <> '{img}');"
        )
        lines.append("")

    for _title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        for q_title, level, options in QUESTIONS_BY_SLUG[slug]:
            for real_or_test in (0, 1):
                lines.append(
                    f"INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)\n"
                    f"SELECT '{escape_sql(q_title)}', co.id, cat.id, '{level}', {real_or_test}, '{DATE}', '{DATE}', 1\n"
                    f"FROM course co\n"
                    f"INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = '{escape_sql(cat_slug)}'\n"
                    f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                    f"AND NOT EXISTS (\n"
                    f"  SELECT 1 FROM questions q\n"
                    f"  WHERE q.course_id = co.id AND q.question_title = '{escape_sql(q_title)}'\n"
                    f"    AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                    f");"
                )
                lines.append("")
                for opt_title, is_answer in options:
                    lines.append(
                        f"INSERT INTO options (option_title, question_id, is_answer, status)\n"
                        f"SELECT '{escape_sql(opt_title)}', q.id, {is_answer}, 1\n"
                        f"FROM course co\n"
                        f"INNER JOIN questions q ON q.course_id = co.id\n"
                        f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                        f"  AND q.question_title = '{escape_sql(q_title)}'\n"
                        f"  AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                        f"AND NOT EXISTS (\n"
                        f"  SELECT 1 FROM options o\n"
                        f"  WHERE o.question_id = q.id AND o.option_title = '{escape_sql(opt_title)}'\n"
                        f");"
                    )
                    lines.append("")

    trending_list = ", ".join(f"'{escape_sql(slug)}'" for slug in CRYPTO_TRENDING_SLUGS)
    lines.append(
        "UPDATE course\n"
        "SET trending = 1\n"
        f"WHERE course_name IN ({trending_list});"
    )
    lines.append("")
    return "\n".join(lines)


def emit_ai_patch_sql() -> str:
    """Add extra Artificial Intelligence courses and trending flags without dropping data."""
    lines: list[str] = [
        "-- Add Artificial Intelligence catalog courses, quiz rows, and trending flags.",
        "-- Non-destructive: does not drop users, courses, or quiz attempts.",
        "-- Safe to run more than once.",
        "USE course2quiz;",
        "",
        "SET @db := DATABASE();",
        "",
        "SET @course_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'course'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @course_sql := IF(",
        "  @course_trending = 0,",
        "  'ALTER TABLE course ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE course_stmt FROM @course_sql;",
        "EXECUTE course_stmt;",
        "DEALLOCATE PREPARE course_stmt;",
        "",
        "SET @category_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'category'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @category_sql := IF(",
        "  @category_trending = 0,",
        "  'ALTER TABLE category ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE category_stmt FROM @category_sql;",
        "EXECUTE category_stmt;",
        "DEALLOCATE PREPARE category_stmt;",
        "",
    ]
    extra_slugs = {slug for _title, slug, _cat in AI_EXTRA_COURSES}
    for title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        img = f"assets/img/course/{slug}_thumb.png"
        lines.append(
            f"INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)\n"
            f"SELECT '{escape_sql(title)}', '{escape_sql(slug)}', c.id, '{img}', '{DATE}', '{DATE}', 1, {trending_flag(slug)}\n"
            f"FROM category c WHERE c.category_name = '{escape_sql(cat_slug)}'\n"
            f"AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = '{escape_sql(slug)}');"
        )
        lines.append("")
        lines.append(
            f"UPDATE course\n"
            f"SET image_link = '{img}', status = 1, updated = '{DATE}'\n"
            f"WHERE course_name = '{escape_sql(slug)}'\n"
            f"  AND (image_link IS NULL OR image_link = '' OR image_link <> '{img}');"
        )
        lines.append("")

    for _title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        for q_title, level, options in QUESTIONS_BY_SLUG[slug]:
            for real_or_test in (0, 1):
                lines.append(
                    f"INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)\n"
                    f"SELECT '{escape_sql(q_title)}', co.id, cat.id, '{level}', {real_or_test}, '{DATE}', '{DATE}', 1\n"
                    f"FROM course co\n"
                    f"INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = '{escape_sql(cat_slug)}'\n"
                    f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                    f"AND NOT EXISTS (\n"
                    f"  SELECT 1 FROM questions q\n"
                    f"  WHERE q.course_id = co.id AND q.question_title = '{escape_sql(q_title)}'\n"
                    f"    AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                    f");"
                )
                lines.append("")
                for opt_title, is_answer in options:
                    lines.append(
                        f"INSERT INTO options (option_title, question_id, is_answer, status)\n"
                        f"SELECT '{escape_sql(opt_title)}', q.id, {is_answer}, 1\n"
                        f"FROM course co\n"
                        f"INNER JOIN questions q ON q.course_id = co.id\n"
                        f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                        f"  AND q.question_title = '{escape_sql(q_title)}'\n"
                        f"  AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                        f"AND NOT EXISTS (\n"
                        f"  SELECT 1 FROM options o\n"
                        f"  WHERE o.question_id = q.id AND o.option_title = '{escape_sql(opt_title)}'\n"
                        f");"
                    )
                    lines.append("")

    trending_list = ", ".join(f"'{escape_sql(slug)}'" for slug in AI_TRENDING_SLUGS)
    lines.append(
        "UPDATE course\n"
        "SET trending = 1\n"
        f"WHERE course_name IN ({trending_list});"
    )
    lines.append("")
    return "\n".join(lines)


def emit_cyber_patch_sql() -> str:
    """Add extra Cybersecurity courses and trending flags without dropping data."""
    lines: list[str] = [
        "-- Add Cybersecurity catalog courses, quiz rows, and trending flags.",
        "-- Non-destructive: does not drop users, courses, or quiz attempts.",
        "-- Safe to run more than once.",
        "USE course2quiz;",
        "",
        "SET @db := DATABASE();",
        "",
        "SET @course_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'course'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @course_sql := IF(",
        "  @course_trending = 0,",
        "  'ALTER TABLE course ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE course_stmt FROM @course_sql;",
        "EXECUTE course_stmt;",
        "DEALLOCATE PREPARE course_stmt;",
        "",
        "SET @category_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'category'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @category_sql := IF(",
        "  @category_trending = 0,",
        "  'ALTER TABLE category ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE category_stmt FROM @category_sql;",
        "EXECUTE category_stmt;",
        "DEALLOCATE PREPARE category_stmt;",
        "",
    ]
    extra_slugs = {slug for _title, slug, _cat in CYBER_EXTRA_COURSES}
    for title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        img = f"assets/img/course/{slug}_thumb.png"
        lines.append(
            f"INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)\n"
            f"SELECT '{escape_sql(title)}', '{escape_sql(slug)}', c.id, '{img}', '{DATE}', '{DATE}', 1, {trending_flag(slug)}\n"
            f"FROM category c WHERE c.category_name = '{escape_sql(cat_slug)}'\n"
            f"AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = '{escape_sql(slug)}');"
        )
        lines.append("")
        lines.append(
            f"UPDATE course\n"
            f"SET image_link = '{img}', status = 1, updated = '{DATE}'\n"
            f"WHERE course_name = '{escape_sql(slug)}'\n"
            f"  AND (image_link IS NULL OR image_link = '' OR image_link <> '{img}');"
        )
        lines.append("")

    for _title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        for q_title, level, options in QUESTIONS_BY_SLUG[slug]:
            for real_or_test in (0, 1):
                lines.append(
                    f"INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)\n"
                    f"SELECT '{escape_sql(q_title)}', co.id, cat.id, '{level}', {real_or_test}, '{DATE}', '{DATE}', 1\n"
                    f"FROM course co\n"
                    f"INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = '{escape_sql(cat_slug)}'\n"
                    f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                    f"AND NOT EXISTS (\n"
                    f"  SELECT 1 FROM questions q\n"
                    f"  WHERE q.course_id = co.id AND q.question_title = '{escape_sql(q_title)}'\n"
                    f"    AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                    f");"
                )
                lines.append("")
                for opt_title, is_answer in options:
                    lines.append(
                        f"INSERT INTO options (option_title, question_id, is_answer, status)\n"
                        f"SELECT '{escape_sql(opt_title)}', q.id, {is_answer}, 1\n"
                        f"FROM course co\n"
                        f"INNER JOIN questions q ON q.course_id = co.id\n"
                        f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                        f"  AND q.question_title = '{escape_sql(q_title)}'\n"
                        f"  AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                        f"AND NOT EXISTS (\n"
                        f"  SELECT 1 FROM options o\n"
                        f"  WHERE o.question_id = q.id AND o.option_title = '{escape_sql(opt_title)}'\n"
                        f");"
                    )
                    lines.append("")

    trending_list = ", ".join(f"'{escape_sql(slug)}'" for slug in CYBER_TRENDING_SLUGS)
    lines.append(
        "UPDATE course\n"
        "SET trending = 1\n"
        f"WHERE course_name IN ({trending_list});"
    )
    lines.append("")
    return "\n".join(lines)


def emit_blockchain_patch_sql() -> str:
    """Add extra Blockchain courses and trending flags without dropping data."""
    lines: list[str] = [
        "-- Add Blockchain catalog courses, quiz rows, and trending flags.",
        "-- Non-destructive: does not drop users, courses, or quiz attempts.",
        "-- Safe to run more than once.",
        "USE course2quiz;",
        "",
        "SET @db := DATABASE();",
        "",
        "SET @course_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'course'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @course_sql := IF(",
        "  @course_trending = 0,",
        "  'ALTER TABLE course ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE course_stmt FROM @course_sql;",
        "EXECUTE course_stmt;",
        "DEALLOCATE PREPARE course_stmt;",
        "",
        "SET @category_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'category'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @category_sql := IF(",
        "  @category_trending = 0,",
        "  'ALTER TABLE category ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE category_stmt FROM @category_sql;",
        "EXECUTE category_stmt;",
        "DEALLOCATE PREPARE category_stmt;",
        "",
    ]
    extra_slugs = {slug for _title, slug, _cat in BLOCKCHAIN_EXTRA_COURSES}
    for title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        img = f"assets/img/course/{slug}_thumb.png"
        lines.append(
            f"INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)\n"
            f"SELECT '{escape_sql(title)}', '{escape_sql(slug)}', c.id, '{img}', '{DATE}', '{DATE}', 1, {trending_flag(slug)}\n"
            f"FROM category c WHERE c.category_name = '{escape_sql(cat_slug)}'\n"
            f"AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = '{escape_sql(slug)}');"
        )
        lines.append("")
        lines.append(
            f"UPDATE course\n"
            f"SET image_link = '{img}', status = 1, updated = '{DATE}'\n"
            f"WHERE course_name = '{escape_sql(slug)}'\n"
            f"  AND (image_link IS NULL OR image_link = '' OR image_link <> '{img}');"
        )
        lines.append("")

    for _title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        for q_title, level, options in QUESTIONS_BY_SLUG[slug]:
            for real_or_test in (0, 1):
                lines.append(
                    f"INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)\n"
                    f"SELECT '{escape_sql(q_title)}', co.id, cat.id, '{level}', {real_or_test}, '{DATE}', '{DATE}', 1\n"
                    f"FROM course co\n"
                    f"INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = '{escape_sql(cat_slug)}'\n"
                    f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                    f"AND NOT EXISTS (\n"
                    f"  SELECT 1 FROM questions q\n"
                    f"  WHERE q.course_id = co.id AND q.question_title = '{escape_sql(q_title)}'\n"
                    f"    AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                    f");"
                )
                lines.append("")
                for opt_title, is_answer in options:
                    lines.append(
                        f"INSERT INTO options (option_title, question_id, is_answer, status)\n"
                        f"SELECT '{escape_sql(opt_title)}', q.id, {is_answer}, 1\n"
                        f"FROM course co\n"
                        f"INNER JOIN questions q ON q.course_id = co.id\n"
                        f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                        f"  AND q.question_title = '{escape_sql(q_title)}'\n"
                        f"  AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                        f"AND NOT EXISTS (\n"
                        f"  SELECT 1 FROM options o\n"
                        f"  WHERE o.question_id = q.id AND o.option_title = '{escape_sql(opt_title)}'\n"
                        f");"
                    )
                    lines.append("")

    trending_list = ", ".join(f"'{escape_sql(slug)}'" for slug in BLOCKCHAIN_TRENDING_SLUGS)
    lines.append(
        "UPDATE course\n"
        "SET trending = 1\n"
        f"WHERE course_name IN ({trending_list});"
    )
    lines.append("")
    return "\n".join(lines)


def emit_db_network_cloud_patch_sql() -> str:
    """Add extra Databases, Networking, and Cloud courses without dropping data."""
    lines: list[str] = [
        "-- Add Databases, Networking, and Cloud catalog courses, quiz rows, and trending flags.",
        "-- Non-destructive: does not drop users, courses, or quiz attempts.",
        "-- Safe to run more than once.",
        "USE course2quiz;",
        "",
        "SET @db := DATABASE();",
        "",
        "SET @course_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'course'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @course_sql := IF(",
        "  @course_trending = 0,",
        "  'ALTER TABLE course ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE course_stmt FROM @course_sql;",
        "EXECUTE course_stmt;",
        "DEALLOCATE PREPARE course_stmt;",
        "",
        "SET @category_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'category'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @category_sql := IF(",
        "  @category_trending = 0,",
        "  'ALTER TABLE category ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE category_stmt FROM @category_sql;",
        "EXECUTE category_stmt;",
        "DEALLOCATE PREPARE category_stmt;",
        "",
    ]
    extra_slugs = {
        slug
        for _title, slug, _cat in (*DATABASES_EXTRA_COURSES, *NETWORKING_EXTRA_COURSES, *CLOUD_EXTRA_COURSES)
    }
    for title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        img = f"assets/img/course/{slug}_thumb.png"
        lines.append(
            f"INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)\n"
            f"SELECT '{escape_sql(title)}', '{escape_sql(slug)}', c.id, '{img}', '{DATE}', '{DATE}', 1, {trending_flag(slug)}\n"
            f"FROM category c WHERE c.category_name = '{escape_sql(cat_slug)}'\n"
            f"AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = '{escape_sql(slug)}');"
        )
        lines.append("")
        lines.append(
            f"UPDATE course\n"
            f"SET image_link = '{img}', status = 1, updated = '{DATE}'\n"
            f"WHERE course_name = '{escape_sql(slug)}'\n"
            f"  AND (image_link IS NULL OR image_link = '' OR image_link <> '{img}');"
        )
        lines.append("")

    for _title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        for q_title, level, options in QUESTIONS_BY_SLUG[slug]:
            for real_or_test in (0, 1):
                lines.append(
                    f"INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)\n"
                    f"SELECT '{escape_sql(q_title)}', co.id, cat.id, '{level}', {real_or_test}, '{DATE}', '{DATE}', 1\n"
                    f"FROM course co\n"
                    f"INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = '{escape_sql(cat_slug)}'\n"
                    f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                    f"AND NOT EXISTS (\n"
                    f"  SELECT 1 FROM questions q\n"
                    f"  WHERE q.course_id = co.id AND q.question_title = '{escape_sql(q_title)}'\n"
                    f"    AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                    f");"
                )
                lines.append("")
                for opt_title, is_answer in options:
                    lines.append(
                        f"INSERT INTO options (option_title, question_id, is_answer, status)\n"
                        f"SELECT '{escape_sql(opt_title)}', q.id, {is_answer}, 1\n"
                        f"FROM course co\n"
                        f"INNER JOIN questions q ON q.course_id = co.id\n"
                        f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                        f"  AND q.question_title = '{escape_sql(q_title)}'\n"
                        f"  AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                        f"AND NOT EXISTS (\n"
                        f"  SELECT 1 FROM options o\n"
                        f"  WHERE o.question_id = q.id AND o.option_title = '{escape_sql(opt_title)}'\n"
                        f");"
                    )
                    lines.append("")

    trending_slugs = DATABASES_TRENDING_SLUGS + NETWORKING_TRENDING_SLUGS + CLOUD_TRENDING_SLUGS
    trending_list = ", ".join(f"'{escape_sql(slug)}'" for slug in trending_slugs)
    lines.append(
        "UPDATE course\n"
        "SET trending = 1\n"
        f"WHERE course_name IN ({trending_list});"
    )
    lines.append("")
    return "\n".join(lines)


def emit_linux_patch_sql() -> str:
    """Add extra Linux Administration courses without dropping data."""
    lines: list[str] = [
        "-- Add Linux Administration catalog courses, quiz rows, and trending flags.",
        "-- Non-destructive: does not drop users, courses, or quiz attempts.",
        "-- Safe to run more than once.",
        "USE course2quiz;",
        "",
        "SET @db := DATABASE();",
        "",
        "SET @course_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'course'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @course_sql := IF(",
        "  @course_trending = 0,",
        "  'ALTER TABLE course ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE course_stmt FROM @course_sql;",
        "EXECUTE course_stmt;",
        "DEALLOCATE PREPARE course_stmt;",
        "",
        "SET @category_trending := (",
        "  SELECT COUNT(*)",
        "  FROM information_schema.COLUMNS",
        "  WHERE TABLE_SCHEMA = @db",
        "    AND TABLE_NAME = 'category'",
        "    AND COLUMN_NAME = 'trending'",
        ");",
        "SET @category_sql := IF(",
        "  @category_trending = 0,",
        "  'ALTER TABLE category ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',",
        "  'SELECT 1'",
        ");",
        "PREPARE category_stmt FROM @category_sql;",
        "EXECUTE category_stmt;",
        "DEALLOCATE PREPARE category_stmt;",
        "",
    ]
    extra_slugs = {slug for _title, slug, _cat in LINUX_EXTRA_COURSES}
    for title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        img = f"assets/img/course/{slug}_thumb.png"
        lines.append(
            f"INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)\n"
            f"SELECT '{escape_sql(title)}', '{escape_sql(slug)}', c.id, '{img}', '{DATE}', '{DATE}', 1, {trending_flag(slug)}\n"
            f"FROM category c WHERE c.category_name = '{escape_sql(cat_slug)}'\n"
            f"AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = '{escape_sql(slug)}');"
        )
        lines.append("")
        lines.append(
            f"UPDATE course\n"
            f"SET image_link = '{img}', status = 1, updated = '{DATE}'\n"
            f"WHERE course_name = '{escape_sql(slug)}'\n"
            f"  AND (image_link IS NULL OR image_link = '' OR image_link <> '{img}');"
        )
        lines.append("")

    for _title, slug, cat_slug in COURSES:
        if slug not in extra_slugs:
            continue
        for q_title, level, options in QUESTIONS_BY_SLUG[slug]:
            for real_or_test in (0, 1):
                lines.append(
                    f"INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)\n"
                    f"SELECT '{escape_sql(q_title)}', co.id, cat.id, '{level}', {real_or_test}, '{DATE}', '{DATE}', 1\n"
                    f"FROM course co\n"
                    f"INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = '{escape_sql(cat_slug)}'\n"
                    f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                    f"AND NOT EXISTS (\n"
                    f"  SELECT 1 FROM questions q\n"
                    f"  WHERE q.course_id = co.id AND q.question_title = '{escape_sql(q_title)}'\n"
                    f"    AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                    f");"
                )
                lines.append("")
                for opt_title, is_answer in options:
                    lines.append(
                        f"INSERT INTO options (option_title, question_id, is_answer, status)\n"
                        f"SELECT '{escape_sql(opt_title)}', q.id, {is_answer}, 1\n"
                        f"FROM course co\n"
                        f"INNER JOIN questions q ON q.course_id = co.id\n"
                        f"WHERE co.course_name = '{escape_sql(slug)}'\n"
                        f"  AND q.question_title = '{escape_sql(q_title)}'\n"
                        f"  AND q.level = '{level}' AND q.real_or_test = {real_or_test}\n"
                        f"AND NOT EXISTS (\n"
                        f"  SELECT 1 FROM options o\n"
                        f"  WHERE o.question_id = q.id AND o.option_title = '{escape_sql(opt_title)}'\n"
                        f");"
                    )
                    lines.append("")

    trending_list = ", ".join(f"'{escape_sql(slug)}'" for slug in LINUX_TRENDING_SLUGS)
    lines.append(
        "UPDATE course\n"
        "SET trending = 1\n"
        f"WHERE course_name IN ({trending_list});"
    )
    lines.append("")
    return "\n".join(lines)


def splice_setup_sql(catalog_sql: str) -> None:
    setup_path = ROOT / "database" / "setup_course2quiz.sql"
    text = setup_path.read_text(encoding="utf-8")
    start = text.find("-- Demo catalog:")
    end = text.find("INSERT INTO setting")
    if start < 0 or end < 0 or end <= start:
        raise RuntimeError("Could not find catalog section in setup_course2quiz.sql")
    updated = text[:start] + catalog_sql.rstrip() + "\n\n\n" + text[end:]
    setup_path.write_text(updated, encoding="utf-8")
    print(f"Updated {setup_path}")


def main() -> None:
    missing = [slug for _t, slug, _c in COURSES if slug not in QUESTIONS_BY_SLUG]
    if missing:
        raise RuntimeError(f"Missing questions for: {', '.join(missing)}")
    for slug, questions in QUESTIONS_BY_SLUG.items():
        if len(questions) != 5:
            raise RuntimeError(f"{slug} must have 5 questions, found {len(questions)}")
        for q_title, _level, options in questions:
            answers = [flag for _opt, flag in options if flag == 1]
            if len(answers) != 1:
                raise RuntimeError(f"{slug!r} question {q_title!r} must have exactly one correct option")

    make_images()
    setup_part = emit_setup_sql()
    patch_sql = emit_patch_sql()
    webdev_patch = emit_webdev_patch_sql()
    crypto_patch = emit_crypto_patch_sql()
    ai_patch = emit_ai_patch_sql()
    cyber_patch = emit_cyber_patch_sql()
    blockchain_patch = emit_blockchain_patch_sql()
    db_network_cloud_patch = emit_db_network_cloud_patch_sql()
    linux_patch = emit_linux_patch_sql()
    setup_path = ROOT / "database" / "_catalog_seed_fragment.sql"
    patch_path = ROOT / "database" / "patches" / "seed_catalog_expansion.sql"
    webdev_patch_path = ROOT / "database" / "patches" / "seed_webdev_courses.sql"
    crypto_patch_path = ROOT / "database" / "patches" / "seed_crypto_courses.sql"
    ai_patch_path = ROOT / "database" / "patches" / "seed_ai_courses.sql"
    cyber_patch_path = ROOT / "database" / "patches" / "seed_cyber_courses.sql"
    blockchain_patch_path = ROOT / "database" / "patches" / "seed_blockchain_courses.sql"
    db_network_cloud_patch_path = ROOT / "database" / "patches" / "seed_db_network_cloud_courses.sql"
    linux_patch_path = ROOT / "database" / "patches" / "seed_linux_courses.sql"
    setup_path.write_text(setup_part + "\n", encoding="utf-8")
    patch_path.write_text(patch_sql + "\n", encoding="utf-8")
    webdev_patch_path.write_text(webdev_patch + "\n", encoding="utf-8")
    crypto_patch_path.write_text(crypto_patch + "\n", encoding="utf-8")
    ai_patch_path.write_text(ai_patch + "\n", encoding="utf-8")
    cyber_patch_path.write_text(cyber_patch + "\n", encoding="utf-8")
    blockchain_patch_path.write_text(blockchain_patch + "\n", encoding="utf-8")
    db_network_cloud_patch_path.write_text(db_network_cloud_patch + "\n", encoding="utf-8")
    linux_patch_path.write_text(linux_patch + "\n", encoding="utf-8")
    splice_setup_sql(setup_part)
    print(f"Wrote {setup_path}")
    print(f"Wrote {patch_path}")
    print(f"Wrote {webdev_patch_path}")
    print(f"Wrote {crypto_patch_path}")
    print(f"Wrote {ai_patch_path}")
    print(f"Wrote {cyber_patch_path}")
    print(f"Wrote {blockchain_patch_path}")
    print(f"Wrote {db_network_cloud_patch_path}")
    print(f"Wrote {linux_patch_path}")


if __name__ == "__main__":
    main()