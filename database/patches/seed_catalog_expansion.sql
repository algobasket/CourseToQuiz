-- Expand demo catalog without removing users, subscriptions, or quiz attempts.
USE course2quiz;

INSERT INTO category (category_title, category_name, parent_id, created, status)
SELECT 'Linux Administration', 'linux', 0, '01-01-2026', 1
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'linux');
INSERT INTO category (category_title, category_name, parent_id, created, status)
SELECT 'Web Development', 'webdev', 0, '01-01-2026', 1
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'webdev');
INSERT INTO category (category_title, category_name, parent_id, created, status)
SELECT 'Databases', 'databases', 0, '01-01-2026', 1
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'databases');
INSERT INTO category (category_title, category_name, parent_id, created, status)
SELECT 'Networking', 'networking', 0, '01-01-2026', 1
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'networking');
INSERT INTO category (category_title, category_name, parent_id, created, status)
SELECT 'Cloud', 'cloud', 0, '01-01-2026', 1
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'cloud');
INSERT INTO category (category_title, category_name, parent_id, created, status)
SELECT 'Cybersecurity', 'cybersecurity', 0, '01-01-2026', 1
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'cybersecurity');
INSERT INTO category (category_title, category_name, parent_id, created, status)
SELECT 'Blockchain', 'blockchain', 0, '01-01-2026', 1
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'blockchain');
INSERT INTO category (category_title, category_name, parent_id, created, status)
SELECT 'Artificial Intelligence', 'ai', 0, '01-01-2026', 1
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'ai');
INSERT INTO category (category_title, category_name, parent_id, created, status)
SELECT 'Cryptocurrency', 'crypto', 0, '01-01-2026', 1
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'crypto');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Linux Admin Basics', 'linuxadmin', c.id, 'assets/img/course/linuxadmin_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxadmin');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Shell Scripting Fundamentals', 'shellscripting', c.id, 'assets/img/course/shellscripting_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'shellscripting');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Web Development Basics', 'webdev', c.id, 'assets/img/course/webdev_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'webdev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'webdev');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'HTML & CSS Essentials', 'htmlcss', c.id, 'assets/img/course/htmlcss_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'webdev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'htmlcss');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'JavaScript Foundations', 'javascriptfoundations', c.id, 'assets/img/course/javascriptfoundations_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'webdev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'javascriptfoundations');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'SQL Fundamentals', 'sqlfundamentals', c.id, 'assets/img/course/sqlfundamentals_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'databases'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'sqlfundamentals');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Database Design Basics', 'databasedesign', c.id, 'assets/img/course/databasedesign_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'databases'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'databasedesign');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'TCP/IP Essentials', 'tcpipessentials', c.id, 'assets/img/course/tcpipessentials_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'networking'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'tcpipessentials');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Network Security Basics', 'networksecurity', c.id, 'assets/img/course/networksecurity_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'networking'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'networksecurity');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'AWS Cloud Intro', 'awscloudintro', c.id, 'assets/img/course/awscloudintro_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'cloud'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'awscloudintro');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Docker & Containers', 'dockercontainers', c.id, 'assets/img/course/dockercontainers_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'cloud'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'dockercontainers');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Cybersecurity Fundamentals', 'cybersecurityfundamentals', c.id, 'assets/img/course/cybersecurityfundamentals_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'cybersecurity'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cybersecurityfundamentals');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Blockchain Fundamentals', 'blockchainfundamentals', c.id, 'assets/img/course/blockchainfundamentals_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'blockchain'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'blockchainfundamentals');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'AI & Machine Learning Intro', 'aimlintro', c.id, 'assets/img/course/aimlintro_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'aimlintro');
INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Cryptocurrency Essentials', 'cryptoessentials', c.id, 'assets/img/course/cryptoessentials_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'crypto'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cryptoessentials');

UPDATE course co
INNER JOIN category c ON c.category_name = 'webdev'
SET co.category_id = c.id
WHERE co.course_name = 'webdev';

UPDATE course co
INNER JOIN category c ON c.category_name = 'linux'
SET co.category_id = c.id
WHERE co.course_name = 'linuxadmin';

UPDATE course
SET image_link = 'assets/img/course/webdev_thumb.png', updated = '01-01-2026'
WHERE course_name = 'webdev';

UPDATE questions q
INNER JOIN course c ON c.id = q.course_id
SET q.category_id = c.category_id
WHERE q.category_id <> c.category_id;

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CSS', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which language styles a web page?'
  AND NOT EXISTS (SELECT 1 FROM options o WHERE o.question_id = q.id AND o.option_title = 'CSS');

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HTML', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which language styles a web page?'
  AND NOT EXISTS (SELECT 1 FROM options o WHERE o.question_id = q.id AND o.option_title = 'HTML');

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SQL', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which language styles a web page?'
  AND NOT EXISTS (SELECT 1 FROM options o WHERE o.question_id = q.id AND o.option_title = 'SQL');

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What command lists directory contents?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxadmin'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What command lists directory contents?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ls', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What command lists directory contents?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ls'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'dir', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What command lists directory contents?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'dir'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'list', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What command lists directory contents?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'list'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What command lists directory contents?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxadmin'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What command lists directory contents?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ls', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What command lists directory contents?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ls'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'dir', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What command lists directory contents?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'dir'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'list', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What command lists directory contents?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'list'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which user is the superuser on Linux?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxadmin'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which user is the superuser on Linux?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'root', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which user is the superuser on Linux?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'root'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'admin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which user is the superuser on Linux?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'admin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'guest', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which user is the superuser on Linux?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'guest'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which user is the superuser on Linux?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxadmin'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which user is the superuser on Linux?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'root', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which user is the superuser on Linux?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'root'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'admin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which user is the superuser on Linux?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'admin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'guest', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which user is the superuser on Linux?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'guest'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which command changes file permissions?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxadmin'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which command changes file permissions?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chmod', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which command changes file permissions?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chmod'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chown', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which command changes file permissions?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chown'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chgrp', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which command changes file permissions?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chgrp'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which command changes file permissions?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxadmin'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which command changes file permissions?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chmod', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which command changes file permissions?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chmod'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chown', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which command changes file permissions?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chown'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chgrp', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which command changes file permissions?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chgrp'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the pwd command print?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxadmin'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the pwd command print?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Current working directory', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What does the pwd command print?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Current working directory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Password file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What does the pwd command print?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Password file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Process list', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What does the pwd command print?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Process list'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the pwd command print?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxadmin'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the pwd command print?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Current working directory', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What does the pwd command print?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Current working directory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Password file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What does the pwd command print?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Password file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Process list', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'What does the pwd command print?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Process list'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which signal stops a process by default?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxadmin'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which signal stops a process by default?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SIGTERM', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which signal stops a process by default?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SIGTERM'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SIGKILL', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which signal stops a process by default?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SIGKILL'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SIGSTOP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which signal stops a process by default?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SIGSTOP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which signal stops a process by default?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxadmin'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which signal stops a process by default?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SIGTERM', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which signal stops a process by default?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SIGTERM'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SIGKILL', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which signal stops a process by default?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SIGKILL'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SIGSTOP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxadmin'
  AND q.question_title = 'Which signal stops a process by default?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SIGSTOP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which line starts a Bash script?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'shellscripting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which line starts a Bash script?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '#!/bin/bash', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which line starts a Bash script?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '#!/bin/bash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '#!/bin/sh', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which line starts a Bash script?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '#!/bin/sh'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '#shell', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which line starts a Bash script?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '#shell'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which line starts a Bash script?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'shellscripting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which line starts a Bash script?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '#!/bin/bash', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which line starts a Bash script?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '#!/bin/bash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '#!/bin/sh', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which line starts a Bash script?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '#!/bin/sh'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '#shell', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which line starts a Bash script?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '#shell'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How do you assign a variable in Bash?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'shellscripting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How do you assign a variable in Bash?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'name=value', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'How do you assign a variable in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'name=value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'let name = value', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'How do you assign a variable in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'let name = value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'var name := value', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'How do you assign a variable in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'var name := value'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How do you assign a variable in Bash?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'shellscripting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How do you assign a variable in Bash?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'name=value', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'How do you assign a variable in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'name=value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'let name = value', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'How do you assign a variable in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'let name = value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'var name := value', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'How do you assign a variable in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'var name := value'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which test checks if a file exists?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'shellscripting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which test checks if a file exists?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '[[ -f file ]]', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which test checks if a file exists?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '[[ -f file ]]'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '[[ -d file ]]', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which test checks if a file exists?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '[[ -d file ]]'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '[[ -x file ]]', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which test checks if a file exists?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '[[ -x file ]]'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which test checks if a file exists?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'shellscripting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which test checks if a file exists?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '[[ -f file ]]', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which test checks if a file exists?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '[[ -f file ]]'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '[[ -d file ]]', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which test checks if a file exists?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '[[ -d file ]]'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '[[ -x file ]]', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which test checks if a file exists?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '[[ -x file ]]'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does $? hold after a command?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'shellscripting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does $? hold after a command?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Exit status of last command', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'What does $? hold after a command?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Exit status of last command'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Process ID', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'What does $? hold after a command?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Process ID'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User ID', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'What does $? hold after a command?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User ID'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does $? hold after a command?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'shellscripting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does $? hold after a command?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Exit status of last command', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'What does $? hold after a command?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Exit status of last command'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Process ID', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'What does $? hold after a command?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Process ID'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User ID', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'What does $? hold after a command?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User ID'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which loop iterates over words in Bash?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'shellscripting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which loop iterates over words in Bash?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'for', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which loop iterates over words in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'for'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'while', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which loop iterates over words in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'while'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'until', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which loop iterates over words in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'until'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which loop iterates over words in Bash?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'shellscripting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which loop iterates over words in Bash?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'for', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which loop iterates over words in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'for'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'while', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which loop iterates over words in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'while'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'until', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'shellscripting'
  AND q.question_title = 'Which loop iterates over words in Bash?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'until'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does HTML stand for?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'webdev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does HTML stand for?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HyperText Markup Language', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What does HTML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HyperText Markup Language'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'High Transfer Markup Language', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What does HTML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'High Transfer Markup Language'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Home Tool Markup Language', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What does HTML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Home Tool Markup Language'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does HTML stand for?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'webdev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does HTML stand for?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HyperText Markup Language', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What does HTML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HyperText Markup Language'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'High Transfer Markup Language', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What does HTML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'High Transfer Markup Language'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Home Tool Markup Language', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What does HTML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Home Tool Markup Language'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which tag creates a hyperlink?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'webdev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which tag creates a hyperlink?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<a>', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which tag creates a hyperlink?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<a>'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<link>', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which tag creates a hyperlink?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<link>'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<href>', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which tag creates a hyperlink?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<href>'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which tag creates a hyperlink?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'webdev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which tag creates a hyperlink?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<a>', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which tag creates a hyperlink?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<a>'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<link>', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which tag creates a hyperlink?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<link>'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<href>', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which tag creates a hyperlink?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<href>'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which HTTP method is idempotent for updates?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'webdev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which HTTP method is idempotent for updates?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'PUT', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which HTTP method is idempotent for updates?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'PUT'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'POST', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which HTTP method is idempotent for updates?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'POST'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'PATCH', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which HTTP method is idempotent for updates?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'PATCH'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which HTTP method is idempotent for updates?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'webdev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which HTTP method is idempotent for updates?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'PUT', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which HTTP method is idempotent for updates?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'PUT'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'POST', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which HTTP method is idempotent for updates?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'POST'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'PATCH', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which HTTP method is idempotent for updates?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'PATCH'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What status code means Not Found?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'webdev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What status code means Not Found?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '404', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What status code means Not Found?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '404'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '500', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What status code means Not Found?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '500'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '301', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What status code means Not Found?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '301'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What status code means Not Found?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'webdev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What status code means Not Found?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '404', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What status code means Not Found?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '404'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '500', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What status code means Not Found?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '500'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '301', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'What status code means Not Found?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '301'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which header carries cookies from the browser?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'webdev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which header carries cookies from the browser?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cookie', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which header carries cookies from the browser?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cookie'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Set-Cookie', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which header carries cookies from the browser?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Set-Cookie'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authorization', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which header carries cookies from the browser?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authorization'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which header carries cookies from the browser?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'webdev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which header carries cookies from the browser?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cookie', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which header carries cookies from the browser?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cookie'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Set-Cookie', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which header carries cookies from the browser?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Set-Cookie'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authorization', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webdev'
  AND q.question_title = 'Which header carries cookies from the browser?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authorization'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which element is for the main page heading?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'htmlcss'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which element is for the main page heading?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<h1>', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which element is for the main page heading?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<h1>'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<head>', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which element is for the main page heading?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<head>'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<header>', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which element is for the main page heading?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<header>'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which element is for the main page heading?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'htmlcss'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which element is for the main page heading?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<h1>', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which element is for the main page heading?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<h1>'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<head>', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which element is for the main page heading?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<head>'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '<header>', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which element is for the main page heading?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '<header>'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which CSS property sets text color?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'htmlcss'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which CSS property sets text color?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'color', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which CSS property sets text color?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'background', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which CSS property sets text color?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'background'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'font-color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which CSS property sets text color?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'font-color'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which CSS property sets text color?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'htmlcss'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which CSS property sets text color?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'color', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which CSS property sets text color?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'background', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which CSS property sets text color?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'background'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'font-color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which CSS property sets text color?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'font-color'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does display: flex do?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'htmlcss'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does display: flex do?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Enables flexbox layout', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'What does display: flex do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Enables flexbox layout'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hides the element', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'What does display: flex do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hides the element'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Floats the element', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'What does display: flex do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Floats the element'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does display: flex do?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'htmlcss'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does display: flex do?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Enables flexbox layout', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'What does display: flex do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Enables flexbox layout'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hides the element', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'What does display: flex do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hides the element'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Floats the element', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'What does display: flex do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Floats the element'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which attribute makes an input required?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'htmlcss'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which attribute makes an input required?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'required', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which attribute makes an input required?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'required'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'mandatory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which attribute makes an input required?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'mandatory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'validate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which attribute makes an input required?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'validate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which attribute makes an input required?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'htmlcss'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which attribute makes an input required?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'required', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which attribute makes an input required?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'required'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'mandatory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which attribute makes an input required?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'mandatory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'validate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which attribute makes an input required?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'validate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which unit is relative to root font size?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'htmlcss'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which unit is relative to root font size?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'rem', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which unit is relative to root font size?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'rem'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'em', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which unit is relative to root font size?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'em'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'px', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which unit is relative to root font size?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'px'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which unit is relative to root font size?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'htmlcss'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which unit is relative to root font size?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'rem', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which unit is relative to root font size?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'rem'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'em', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which unit is relative to root font size?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'em'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'px', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'htmlcss'
  AND q.question_title = 'Which unit is relative to root font size?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'px'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How do you declare a block-scoped variable?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'javascriptfoundations'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How do you declare a block-scoped variable?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'let', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'How do you declare a block-scoped variable?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'let'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'var', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'How do you declare a block-scoped variable?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'var'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'define', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'How do you declare a block-scoped variable?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'define'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How do you declare a block-scoped variable?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'javascriptfoundations'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How do you declare a block-scoped variable?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'let', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'How do you declare a block-scoped variable?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'let'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'var', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'How do you declare a block-scoped variable?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'var'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'define', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'How do you declare a block-scoped variable?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'define'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which method parses JSON text?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'javascriptfoundations'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which method parses JSON text?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'JSON.parse', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which method parses JSON text?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'JSON.parse'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'JSON.stringify', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which method parses JSON text?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'JSON.stringify'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'parseJSON', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which method parses JSON text?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'parseJSON'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which method parses JSON text?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'javascriptfoundations'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which method parses JSON text?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'JSON.parse', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which method parses JSON text?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'JSON.parse'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'JSON.stringify', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which method parses JSON text?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'JSON.stringify'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'parseJSON', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which method parses JSON text?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'parseJSON'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the type of null in JavaScript?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'javascriptfoundations'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the type of null in JavaScript?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'object', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'What is the type of null in JavaScript?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'null', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'What is the type of null in JavaScript?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'null'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'undefined', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'What is the type of null in JavaScript?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'undefined'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the type of null in JavaScript?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'javascriptfoundations'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the type of null in JavaScript?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'object', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'What is the type of null in JavaScript?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'null', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'What is the type of null in JavaScript?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'null'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'undefined', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'What is the type of null in JavaScript?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'undefined'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which operator checks strict equality?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'javascriptfoundations'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which operator checks strict equality?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '===', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which operator checks strict equality?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '==='
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '==', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which operator checks strict equality?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '=='
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '=', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which operator checks strict equality?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '='
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which operator checks strict equality?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'javascriptfoundations'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which operator checks strict equality?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '===', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which operator checks strict equality?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '==='
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '==', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which operator checks strict equality?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '=='
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '=', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which operator checks strict equality?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '='
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which array method returns a new filtered array?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'javascriptfoundations'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which array method returns a new filtered array?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'filter', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which array method returns a new filtered array?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'filter'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'map', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which array method returns a new filtered array?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'map'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'forEach', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which array method returns a new filtered array?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'forEach'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which array method returns a new filtered array?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'webdev'
WHERE co.course_name = 'javascriptfoundations'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which array method returns a new filtered array?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'filter', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which array method returns a new filtered array?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'filter'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'map', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which array method returns a new filtered array?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'map'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'forEach', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'javascriptfoundations'
  AND q.question_title = 'Which array method returns a new filtered array?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'forEach'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which clause filters rows after grouping?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'sqlfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which clause filters rows after grouping?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HAVING', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which clause filters rows after grouping?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HAVING'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'WHERE', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which clause filters rows after grouping?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'WHERE'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'FILTER', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which clause filters rows after grouping?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'FILTER'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which clause filters rows after grouping?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'sqlfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which clause filters rows after grouping?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'HAVING', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which clause filters rows after grouping?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'HAVING'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'WHERE', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which clause filters rows after grouping?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'WHERE'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'FILTER', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which clause filters rows after grouping?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'FILTER'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which keyword removes duplicate rows?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'sqlfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which keyword removes duplicate rows?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DISTINCT', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which keyword removes duplicate rows?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DISTINCT'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'UNIQUE', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which keyword removes duplicate rows?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'UNIQUE'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DEDUP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which keyword removes duplicate rows?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DEDUP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which keyword removes duplicate rows?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'sqlfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which keyword removes duplicate rows?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DISTINCT', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which keyword removes duplicate rows?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DISTINCT'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'UNIQUE', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which keyword removes duplicate rows?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'UNIQUE'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DEDUP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which keyword removes duplicate rows?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DEDUP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does JOIN combine?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'sqlfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does JOIN combine?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rows from two tables', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'What does JOIN combine?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rows from two tables'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Columns only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'What does JOIN combine?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Columns only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Databases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'What does JOIN combine?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Databases'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does JOIN combine?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'sqlfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does JOIN combine?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rows from two tables', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'What does JOIN combine?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rows from two tables'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Columns only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'What does JOIN combine?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Columns only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Databases', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'What does JOIN combine?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Databases'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which type enforces uniqueness and NOT NULL?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'sqlfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which type enforces uniqueness and NOT NULL?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'PRIMARY KEY', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which type enforces uniqueness and NOT NULL?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'PRIMARY KEY'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'INDEX', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which type enforces uniqueness and NOT NULL?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'INDEX'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CHECK', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which type enforces uniqueness and NOT NULL?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CHECK'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which type enforces uniqueness and NOT NULL?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'sqlfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which type enforces uniqueness and NOT NULL?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'PRIMARY KEY', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which type enforces uniqueness and NOT NULL?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'PRIMARY KEY'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'INDEX', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which type enforces uniqueness and NOT NULL?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'INDEX'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CHECK', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which type enforces uniqueness and NOT NULL?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CHECK'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which command rolls back a transaction?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'sqlfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which command rolls back a transaction?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ROLLBACK', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which command rolls back a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ROLLBACK'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'COMMIT', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which command rolls back a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'COMMIT'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SAVEPOINT', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which command rolls back a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SAVEPOINT'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which command rolls back a transaction?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'sqlfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which command rolls back a transaction?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ROLLBACK', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which command rolls back a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ROLLBACK'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'COMMIT', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which command rolls back a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'COMMIT'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SAVEPOINT', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'sqlfundamentals'
  AND q.question_title = 'Which command rolls back a transaction?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SAVEPOINT'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'First normal form removes what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'databasedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'First normal form removes what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Repeating groups', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'First normal form removes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Repeating groups'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All joins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'First normal form removes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All joins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Primary keys', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'First normal form removes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Primary keys'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'First normal form removes what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'databasedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'First normal form removes what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Repeating groups', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'First normal form removes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Repeating groups'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All joins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'First normal form removes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All joins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Primary keys', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'First normal form removes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Primary keys'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A foreign key enforces what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'databasedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A foreign key enforces what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Referential integrity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'A foreign key enforces what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Referential integrity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encryption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'A foreign key enforces what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encryption'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Indexing only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'A foreign key enforces what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Indexing only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A foreign key enforces what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'databasedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A foreign key enforces what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Referential integrity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'A foreign key enforces what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Referential integrity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encryption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'A foreign key enforces what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encryption'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Indexing only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'A foreign key enforces what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Indexing only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a surrogate key?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'databasedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a surrogate key?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'System-generated identifier', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'What is a surrogate key?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'System-generated identifier'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Natural business key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'What is a surrogate key?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Natural business key'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Composite key only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'What is a surrogate key?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Composite key only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a surrogate key?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'databasedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a surrogate key?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'System-generated identifier', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'What is a surrogate key?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'System-generated identifier'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Natural business key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'What is a surrogate key?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Natural business key'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Composite key only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'What is a surrogate key?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Composite key only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which relationship needs a junction table?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'databasedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which relationship needs a junction table?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Many-to-many', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Which relationship needs a junction table?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Many-to-many'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'One-to-one', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Which relationship needs a junction table?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'One-to-one'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'One-to-many', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Which relationship needs a junction table?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'One-to-many'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which relationship needs a junction table?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'databasedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which relationship needs a junction table?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Many-to-many', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Which relationship needs a junction table?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Many-to-many'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'One-to-one', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Which relationship needs a junction table?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'One-to-one'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'One-to-many', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Which relationship needs a junction table?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'One-to-many'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Denormalization is used to improve what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'databasedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Denormalization is used to improve what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Read performance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Denormalization is used to improve what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Read performance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Write safety only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Denormalization is used to improve what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Write safety only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Backup size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Denormalization is used to improve what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Backup size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Denormalization is used to improve what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'databases'
WHERE co.course_name = 'databasedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Denormalization is used to improve what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Read performance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Denormalization is used to improve what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Read performance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Write safety only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Denormalization is used to improve what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Write safety only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Backup size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'databasedesign'
  AND q.question_title = 'Denormalization is used to improve what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Backup size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which layer handles routing between networks?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'tcpipessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which layer handles routing between networks?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network layer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which layer handles routing between networks?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network layer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Data link layer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which layer handles routing between networks?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Data link layer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Application layer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which layer handles routing between networks?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Application layer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which layer handles routing between networks?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'tcpipessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which layer handles routing between networks?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network layer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which layer handles routing between networks?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network layer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Data link layer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which layer handles routing between networks?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Data link layer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Application layer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which layer handles routing between networks?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Application layer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does DNS resolve?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'tcpipessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does DNS resolve?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Domain names to IP addresses', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What does DNS resolve?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Domain names to IP addresses'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MAC to IP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What does DNS resolve?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MAC to IP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ports to services', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What does DNS resolve?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ports to services'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does DNS resolve?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'tcpipessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does DNS resolve?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Domain names to IP addresses', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What does DNS resolve?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Domain names to IP addresses'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MAC to IP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What does DNS resolve?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MAC to IP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ports to services', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What does DNS resolve?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ports to services'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which protocol is connection-oriented?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'tcpipessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which protocol is connection-oriented?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'TCP', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which protocol is connection-oriented?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'TCP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'UDP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which protocol is connection-oriented?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'UDP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ICMP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which protocol is connection-oriented?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ICMP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which protocol is connection-oriented?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'tcpipessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which protocol is connection-oriented?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'TCP', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which protocol is connection-oriented?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'TCP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'UDP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which protocol is connection-oriented?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'UDP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ICMP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which protocol is connection-oriented?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ICMP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the default subnet mask for a /24 network?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'tcpipessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the default subnet mask for a /24 network?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '255.255.255.0', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What is the default subnet mask for a /24 network?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '255.255.255.0'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '255.255.0.0', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What is the default subnet mask for a /24 network?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '255.255.0.0'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '255.0.0.0', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What is the default subnet mask for a /24 network?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '255.0.0.0'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the default subnet mask for a /24 network?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'tcpipessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the default subnet mask for a /24 network?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '255.255.255.0', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What is the default subnet mask for a /24 network?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '255.255.255.0'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '255.255.0.0', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What is the default subnet mask for a /24 network?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '255.255.0.0'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '255.0.0.0', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'What is the default subnet mask for a /24 network?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '255.0.0.0'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which port is commonly used for HTTPS?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'tcpipessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which port is commonly used for HTTPS?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '443', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which port is commonly used for HTTPS?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '443'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '80', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which port is commonly used for HTTPS?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '80'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '22', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which port is commonly used for HTTPS?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '22'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which port is commonly used for HTTPS?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'tcpipessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which port is commonly used for HTTPS?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '443', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which port is commonly used for HTTPS?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '443'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '80', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which port is commonly used for HTTPS?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '80'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '22', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'tcpipessentials'
  AND q.question_title = 'Which port is commonly used for HTTPS?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '22'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a firewall primarily filter?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'networksecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a firewall primarily filter?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network traffic', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does a firewall primarily filter?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network traffic'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk encryption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does a firewall primarily filter?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk encryption'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CPU usage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does a firewall primarily filter?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CPU usage'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a firewall primarily filter?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'networksecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a firewall primarily filter?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network traffic', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does a firewall primarily filter?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network traffic'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk encryption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does a firewall primarily filter?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk encryption'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CPU usage', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does a firewall primarily filter?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CPU usage'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which attack floods a service with traffic?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'networksecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which attack floods a service with traffic?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DoS', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which attack floods a service with traffic?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DoS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'XSS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which attack floods a service with traffic?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'XSS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CSRF', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which attack floods a service with traffic?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CSRF'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which attack floods a service with traffic?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'networksecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which attack floods a service with traffic?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DoS', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which attack floods a service with traffic?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DoS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'XSS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which attack floods a service with traffic?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'XSS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CSRF', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which attack floods a service with traffic?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CSRF'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'VPNs primarily provide what on public networks?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'networksecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'VPNs primarily provide what on public networks?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypted tunnel', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'VPNs primarily provide what on public networks?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypted tunnel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Faster DNS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'VPNs primarily provide what on public networks?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Faster DNS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MAC filtering', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'VPNs primarily provide what on public networks?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MAC filtering'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'VPNs primarily provide what on public networks?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'networksecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'VPNs primarily provide what on public networks?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypted tunnel', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'VPNs primarily provide what on public networks?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypted tunnel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Faster DNS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'VPNs primarily provide what on public networks?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Faster DNS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MAC filtering', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'VPNs primarily provide what on public networks?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MAC filtering'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does MFA add beyond a password?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'networksecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does MFA add beyond a password?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Another authentication factor', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does MFA add beyond a password?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Another authentication factor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Longer sessions only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does MFA add beyond a password?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Longer sessions only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Open ports', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does MFA add beyond a password?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Open ports'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does MFA add beyond a password?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'networksecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does MFA add beyond a password?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Another authentication factor', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does MFA add beyond a password?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Another authentication factor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Longer sessions only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does MFA add beyond a password?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Longer sessions only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Open ports', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'What does MFA add beyond a password?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Open ports'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which protocol secures web traffic?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'networksecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which protocol secures web traffic?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'TLS', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which protocol secures web traffic?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'TLS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'FTP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which protocol secures web traffic?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'FTP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Telnet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which protocol secures web traffic?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Telnet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which protocol secures web traffic?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'networking'
WHERE co.course_name = 'networksecurity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which protocol secures web traffic?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'TLS', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which protocol secures web traffic?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'TLS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'FTP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which protocol secures web traffic?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'FTP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Telnet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'networksecurity'
  AND q.question_title = 'Which protocol secures web traffic?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Telnet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an AWS Region?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'awscloudintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an AWS Region?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Geographic area with data centers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an AWS Region?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Geographic area with data centers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single server', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an AWS Region?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single server'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A VPC only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an AWS Region?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A VPC only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an AWS Region?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'awscloudintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an AWS Region?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Geographic area with data centers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an AWS Region?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Geographic area with data centers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single server', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an AWS Region?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single server'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A VPC only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an AWS Region?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A VPC only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which service provides object storage?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'awscloudintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which service provides object storage?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Amazon S3', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'Which service provides object storage?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Amazon S3'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Amazon EBS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'Which service provides object storage?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Amazon EBS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Amazon RDS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'Which service provides object storage?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Amazon RDS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which service provides object storage?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'awscloudintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which service provides object storage?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Amazon S3', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'Which service provides object storage?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Amazon S3'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Amazon EBS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'Which service provides object storage?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Amazon EBS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Amazon RDS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'Which service provides object storage?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Amazon RDS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'EC2 provides what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'awscloudintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'EC2 provides what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Virtual servers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'EC2 provides what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Virtual servers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DNS only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'EC2 provides what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DNS only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Email delivery', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'EC2 provides what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Email delivery'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'EC2 provides what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'awscloudintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'EC2 provides what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Virtual servers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'EC2 provides what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Virtual servers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DNS only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'EC2 provides what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DNS only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Email delivery', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'EC2 provides what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Email delivery'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'IAM controls what in AWS?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'awscloudintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'IAM controls what in AWS?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Access and permissions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'IAM controls what in AWS?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Access and permissions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Billing reports only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'IAM controls what in AWS?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Billing reports only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Subnet sizing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'IAM controls what in AWS?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Subnet sizing'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'IAM controls what in AWS?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'awscloudintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'IAM controls what in AWS?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Access and permissions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'IAM controls what in AWS?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Access and permissions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Billing reports only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'IAM controls what in AWS?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Billing reports only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Subnet sizing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'IAM controls what in AWS?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Subnet sizing'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an Availability Zone?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'awscloudintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an Availability Zone?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Isolated data center within a Region', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an Availability Zone?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Isolated data center within a Region'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Global edge location', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an Availability Zone?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Global edge location'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'S3 bucket', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an Availability Zone?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'S3 bucket'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an Availability Zone?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'awscloudintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an Availability Zone?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Isolated data center within a Region', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an Availability Zone?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Isolated data center within a Region'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Global edge location', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an Availability Zone?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Global edge location'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'S3 bucket', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'awscloudintro'
  AND q.question_title = 'What is an Availability Zone?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'S3 bucket'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Docker image?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'dockercontainers'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Docker image?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Read-only template for containers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What is a Docker image?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Read-only template for containers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Running process only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What is a Docker image?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Running process only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Volume mount', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What is a Docker image?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Volume mount'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Docker image?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'dockercontainers'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Docker image?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Read-only template for containers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What is a Docker image?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Read-only template for containers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Running process only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What is a Docker image?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Running process only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Volume mount', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What is a Docker image?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Volume mount'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which file defines a Docker image build?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'dockercontainers'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which file defines a Docker image build?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dockerfile', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Which file defines a Docker image build?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dockerfile'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'compose.yml only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Which file defines a Docker image build?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'compose.yml only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'container.json', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Which file defines a Docker image build?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'container.json'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which file defines a Docker image build?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'dockercontainers'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which file defines a Docker image build?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dockerfile', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Which file defines a Docker image build?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dockerfile'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'compose.yml only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Which file defines a Docker image build?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'compose.yml only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'container.json', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Which file defines a Docker image build?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'container.json'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does docker run start?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'dockercontainers'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does docker run start?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A container from an image', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What does docker run start?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A container from an image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only a registry', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What does docker run start?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only a registry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A VM hypervisor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What does docker run start?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A VM hypervisor'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does docker run start?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'dockercontainers'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does docker run start?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A container from an image', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What does docker run start?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A container from an image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only a registry', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What does docker run start?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only a registry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A VM hypervisor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'What does docker run start?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A VM hypervisor'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Docker Compose is used for what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'dockercontainers'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Docker Compose is used for what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Multi-container applications', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Docker Compose is used for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Multi-container applications'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Kernel tuning', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Docker Compose is used for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Kernel tuning'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'IAM policies', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Docker Compose is used for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'IAM policies'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Docker Compose is used for what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'dockercontainers'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Docker Compose is used for what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Multi-container applications', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Docker Compose is used for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Multi-container applications'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Kernel tuning', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Docker Compose is used for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Kernel tuning'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'IAM policies', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'Docker Compose is used for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'IAM policies'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A container shares what with its host?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'dockercontainers'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A container shares what with its host?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The OS kernel', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'A container shares what with its host?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The OS kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Its own full OS kernel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'A container shares what with its host?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Its own full OS kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Physical RAM only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'A container shares what with its host?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Physical RAM only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A container shares what with its host?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cloud'
WHERE co.course_name = 'dockercontainers'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A container shares what with its host?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The OS kernel', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'A container shares what with its host?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The OS kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Its own full OS kernel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'A container shares what with its host?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Its own full OS kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Physical RAM only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dockercontainers'
  AND q.question_title = 'A container shares what with its host?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Physical RAM only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is phishing?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cybersecurity'
WHERE co.course_name = 'cybersecurityfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is phishing?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tricking users to reveal credentials', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'What is phishing?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tricking users to reveal credentials'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Port scanning only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'What is phishing?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Port scanning only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk formatting', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'What is phishing?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk formatting'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is phishing?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cybersecurity'
WHERE co.course_name = 'cybersecurityfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is phishing?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tricking users to reveal credentials', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'What is phishing?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tricking users to reveal credentials'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Port scanning only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'What is phishing?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Port scanning only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk formatting', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'What is phishing?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk formatting'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'CIA triad stands for Confidentiality, Integrity, and what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cybersecurity'
WHERE co.course_name = 'cybersecurityfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'CIA triad stands for Confidentiality, Integrity, and what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Availability', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'CIA triad stands for Confidentiality, Integrity, and what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Availability'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authentication', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'CIA triad stands for Confidentiality, Integrity, and what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authentication'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authorization', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'CIA triad stands for Confidentiality, Integrity, and what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authorization'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'CIA triad stands for Confidentiality, Integrity, and what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cybersecurity'
WHERE co.course_name = 'cybersecurityfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'CIA triad stands for Confidentiality, Integrity, and what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Availability', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'CIA triad stands for Confidentiality, Integrity, and what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Availability'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authentication', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'CIA triad stands for Confidentiality, Integrity, and what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authentication'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authorization', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'CIA triad stands for Confidentiality, Integrity, and what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authorization'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Hashing is primarily used for what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cybersecurity'
WHERE co.course_name = 'cybersecurityfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Hashing is primarily used for what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Verifying data integrity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Hashing is primarily used for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Verifying data integrity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypting reversible secrets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Hashing is primarily used for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypting reversible secrets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing backups', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Hashing is primarily used for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing backups'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Hashing is primarily used for what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cybersecurity'
WHERE co.course_name = 'cybersecurityfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Hashing is primarily used for what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Verifying data integrity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Hashing is primarily used for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Verifying data integrity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypting reversible secrets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Hashing is primarily used for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypting reversible secrets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing backups', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Hashing is primarily used for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing backups'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Least privilege means users get what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cybersecurity'
WHERE co.course_name = 'cybersecurityfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Least privilege means users get what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Minimum access needed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Least privilege means users get what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Minimum access needed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Admin rights by default', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Least privilege means users get what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Admin rights by default'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shared accounts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Least privilege means users get what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shared accounts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Least privilege means users get what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cybersecurity'
WHERE co.course_name = 'cybersecurityfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Least privilege means users get what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Minimum access needed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Least privilege means users get what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Minimum access needed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Admin rights by default', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Least privilege means users get what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Admin rights by default'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shared accounts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'Least privilege means users get what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shared accounts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A vulnerability scan finds what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cybersecurity'
WHERE co.course_name = 'cybersecurityfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A vulnerability scan finds what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Known weaknesses', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'A vulnerability scan finds what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Known weaknesses'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Guaranteed exploits only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'A vulnerability scan finds what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Guaranteed exploits only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Employee passwords in clear text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'A vulnerability scan finds what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Employee passwords in clear text'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A vulnerability scan finds what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'cybersecurity'
WHERE co.course_name = 'cybersecurityfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A vulnerability scan finds what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Known weaknesses', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'A vulnerability scan finds what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Known weaknesses'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Guaranteed exploits only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'A vulnerability scan finds what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Guaranteed exploits only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Employee passwords in clear text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cybersecurityfundamentals'
  AND q.question_title = 'A vulnerability scan finds what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Employee passwords in clear text'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a blockchain at a high level?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'blockchain'
WHERE co.course_name = 'blockchainfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a blockchain at a high level?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A distributed ledger of linked records', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a blockchain at a high level?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A distributed ledger of linked records'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single-company SQL database', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a blockchain at a high level?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single-company SQL database'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A browser cache', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a blockchain at a high level?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A browser cache'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a blockchain at a high level?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'blockchain'
WHERE co.course_name = 'blockchainfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a blockchain at a high level?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A distributed ledger of linked records', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a blockchain at a high level?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A distributed ledger of linked records'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single-company SQL database', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a blockchain at a high level?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single-company SQL database'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A browser cache', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a blockchain at a high level?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A browser cache'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What links one block to the previous block?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'blockchain'
WHERE co.course_name = 'blockchainfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What links one block to the previous block?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The previous block''s hash', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What links one block to the previous block?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The previous block''s hash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The next miner name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What links one block to the previous block?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The next miner name'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A random UUID only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What links one block to the previous block?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A random UUID only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What links one block to the previous block?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'blockchain'
WHERE co.course_name = 'blockchainfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What links one block to the previous block?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The previous block''s hash', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What links one block to the previous block?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The previous block''s hash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The next miner name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What links one block to the previous block?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The next miner name'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A random UUID only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What links one block to the previous block?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A random UUID only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a common role of mining in proof-of-work chains?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'blockchain'
WHERE co.course_name = 'blockchainfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a common role of mining in proof-of-work chains?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Validating transactions and securing the network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a common role of mining in proof-of-work chains?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Validating transactions and securing the network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Printing paper money', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a common role of mining in proof-of-work chains?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Printing paper money'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting history', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a common role of mining in proof-of-work chains?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting history'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a common role of mining in proof-of-work chains?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'blockchain'
WHERE co.course_name = 'blockchainfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a common role of mining in proof-of-work chains?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Validating transactions and securing the network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a common role of mining in proof-of-work chains?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Validating transactions and securing the network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Printing paper money', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a common role of mining in proof-of-work chains?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Printing paper money'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting history', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a common role of mining in proof-of-work chains?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting history'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a smart contract?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'blockchain'
WHERE co.course_name = 'blockchainfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a smart contract?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Self-executing code on a blockchain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a smart contract?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Self-executing code on a blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A legal PDF attachment', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a smart contract?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A legal PDF attachment'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An email template', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a smart contract?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An email template'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a smart contract?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'blockchain'
WHERE co.course_name = 'blockchainfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a smart contract?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Self-executing code on a blockchain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a smart contract?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Self-executing code on a blockchain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A legal PDF attachment', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a smart contract?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A legal PDF attachment'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An email template', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'What is a smart contract?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An email template'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Immutability in a blockchain context means what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'blockchain'
WHERE co.course_name = 'blockchainfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Immutability in a blockchain context means what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Past records are extremely hard to alter', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'Immutability in a blockchain context means what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Past records are extremely hard to alter'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Data expires every hour', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'Immutability in a blockchain context means what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Data expires every hour'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Anyone can erase all blocks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'Immutability in a blockchain context means what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Anyone can erase all blocks'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Immutability in a blockchain context means what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'blockchain'
WHERE co.course_name = 'blockchainfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Immutability in a blockchain context means what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Past records are extremely hard to alter', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'Immutability in a blockchain context means what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Past records are extremely hard to alter'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Data expires every hour', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'Immutability in a blockchain context means what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Data expires every hour'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Anyone can erase all blocks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blockchainfundamentals'
  AND q.question_title = 'Immutability in a blockchain context means what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Anyone can erase all blocks'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does ML stand for?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aimlintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does ML stand for?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Machine Learning', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What does ML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Machine Learning'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Manual Logic', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What does ML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Manual Logic'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Managed Linux', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What does ML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Managed Linux'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does ML stand for?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aimlintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does ML stand for?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Machine Learning', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What does ML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Machine Learning'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Manual Logic', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What does ML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Manual Logic'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Managed Linux', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What does ML stand for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Managed Linux'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Supervised learning typically uses what kind of data?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aimlintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Supervised learning typically uses what kind of data?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Labeled examples', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Supervised learning typically uses what kind of data?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Labeled examples'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only unlabeled noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Supervised learning typically uses what kind of data?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only unlabeled noise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypted hashes only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Supervised learning typically uses what kind of data?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypted hashes only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Supervised learning typically uses what kind of data?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aimlintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Supervised learning typically uses what kind of data?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Labeled examples', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Supervised learning typically uses what kind of data?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Labeled examples'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only unlabeled noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Supervised learning typically uses what kind of data?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only unlabeled noise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypted hashes only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Supervised learning typically uses what kind of data?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypted hashes only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is overfitting?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aimlintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is overfitting?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The model memorizes training data and generalizes poorly', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is overfitting?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The model memorizes training data and generalizes poorly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The model always under-trains', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is overfitting?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The model always under-trains'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dataset is too small to open', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is overfitting?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dataset is too small to open'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is overfitting?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aimlintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is overfitting?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The model memorizes training data and generalizes poorly', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is overfitting?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The model memorizes training data and generalizes poorly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The model always under-trains', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is overfitting?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The model always under-trains'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The dataset is too small to open', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is overfitting?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The dataset is too small to open'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Neural networks are loosely inspired by what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aimlintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Neural networks are loosely inspired by what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Biological neurons', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Neural networks are loosely inspired by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Biological neurons'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fiber-optic cables', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Neural networks are loosely inspired by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fiber-optic cables'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Spreadsheet formulas', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Neural networks are loosely inspired by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Spreadsheet formulas'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Neural networks are loosely inspired by what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aimlintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Neural networks are loosely inspired by what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Biological neurons', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Neural networks are loosely inspired by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Biological neurons'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fiber-optic cables', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Neural networks are loosely inspired by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fiber-optic cables'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Spreadsheet formulas', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'Neural networks are loosely inspired by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Spreadsheet formulas'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an inference step in ML?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aimlintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an inference step in ML?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Using a trained model to make predictions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is an inference step in ML?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Using a trained model to make predictions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting the training set', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is an inference step in ML?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting the training set'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reinstalling the OS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is an inference step in ML?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reinstalling the OS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an inference step in ML?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aimlintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an inference step in ML?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Using a trained model to make predictions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is an inference step in ML?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Using a trained model to make predictions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting the training set', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is an inference step in ML?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting the training set'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reinstalling the OS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aimlintro'
  AND q.question_title = 'What is an inference step in ML?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reinstalling the OS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Under what pseudonym was Bitcoin introduced?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Under what pseudonym was Bitcoin introduced?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Satoshi Nakamoto', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Under what pseudonym was Bitcoin introduced?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Satoshi Nakamoto'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Alan Turing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Under what pseudonym was Bitcoin introduced?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Alan Turing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Vitalik Buterin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Under what pseudonym was Bitcoin introduced?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Vitalik Buterin'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Under what pseudonym was Bitcoin introduced?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Under what pseudonym was Bitcoin introduced?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Satoshi Nakamoto', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Under what pseudonym was Bitcoin introduced?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Satoshi Nakamoto'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Alan Turing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Under what pseudonym was Bitcoin introduced?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Alan Turing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Vitalik Buterin', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Under what pseudonym was Bitcoin introduced?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Vitalik Buterin'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A cryptocurrency wallet primarily stores what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A cryptocurrency wallet primarily stores what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cryptographic keys', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'A cryptocurrency wallet primarily stores what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cryptographic keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Physical coins in a vault', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'A cryptocurrency wallet primarily stores what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Physical coins in a vault'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Plaintext passwords only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'A cryptocurrency wallet primarily stores what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Plaintext passwords only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A cryptocurrency wallet primarily stores what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A cryptocurrency wallet primarily stores what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cryptographic keys', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'A cryptocurrency wallet primarily stores what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cryptographic keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Physical coins in a vault', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'A cryptocurrency wallet primarily stores what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Physical coins in a vault'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Plaintext passwords only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'A cryptocurrency wallet primarily stores what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Plaintext passwords only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Your public key or address is mainly used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Your public key or address is mainly used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Receive funds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Your public key or address is mainly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Receive funds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mine blocks without software', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Your public key or address is mainly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mine blocks without software'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shut down the network', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Your public key or address is mainly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shut down the network'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Your public key or address is mainly used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Your public key or address is mainly used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Receive funds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Your public key or address is mainly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Receive funds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mine blocks without software', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Your public key or address is mainly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mine blocks without software'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shut down the network', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'Your public key or address is mainly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shut down the network'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the term altcoin mean?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the term altcoin mean?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An alternative cryptocurrency besides Bitcoin', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What does the term altcoin mean?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An alternative cryptocurrency besides Bitcoin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A coin made only of aluminum', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What does the term altcoin mean?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A coin made only of aluminum'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A expired stock ticker', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What does the term altcoin mean?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A expired stock ticker'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the term altcoin mean?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the term altcoin mean?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An alternative cryptocurrency besides Bitcoin', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What does the term altcoin mean?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An alternative cryptocurrency besides Bitcoin'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A coin made only of aluminum', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What does the term altcoin mean?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A coin made only of aluminum'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A expired stock ticker', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What does the term altcoin mean?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A expired stock ticker'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What records Bitcoin ownership transfers?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What records Bitcoin ownership transfers?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The public distributed ledger', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What records Bitcoin ownership transfers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The public distributed ledger'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single private spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What records Bitcoin ownership transfers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single private spreadsheet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DNS TXT records only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What records Bitcoin ownership transfers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DNS TXT records only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What records Bitcoin ownership transfers?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'crypto'
WHERE co.course_name = 'cryptoessentials'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What records Bitcoin ownership transfers?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The public distributed ledger', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What records Bitcoin ownership transfers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The public distributed ledger'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single private spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What records Bitcoin ownership transfers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single private spreadsheet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DNS TXT records only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cryptoessentials'
  AND q.question_title = 'What records Bitcoin ownership transfers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DNS TXT records only'
);

