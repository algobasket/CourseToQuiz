-- Add Linux Administration catalog courses, quiz rows, and trending flags.
-- Non-destructive: does not drop users, courses, or quiz attempts.
-- Safe to run more than once.
USE course2quiz;

SET @db := DATABASE();

SET @course_trending := (
  SELECT COUNT(*)
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db
    AND TABLE_NAME = 'course'
    AND COLUMN_NAME = 'trending'
);
SET @course_sql := IF(
  @course_trending = 0,
  'ALTER TABLE course ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',
  'SELECT 1'
);
PREPARE course_stmt FROM @course_sql;
EXECUTE course_stmt;
DEALLOCATE PREPARE course_stmt;

SET @category_trending := (
  SELECT COUNT(*)
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db
    AND TABLE_NAME = 'category'
    AND COLUMN_NAME = 'trending'
);
SET @category_sql := IF(
  @category_trending = 0,
  'ALTER TABLE category ADD COLUMN trending TINYINT(1) NOT NULL DEFAULT 0',
  'SELECT 1'
);
PREPARE category_stmt FROM @category_sql;
EXECUTE category_stmt;
DEALLOCATE PREPARE category_stmt;

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux File System', 'linuxfilesystem', c.id, 'assets/img/course/linuxfilesystem_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxfilesystem');

UPDATE course
SET image_link = 'assets/img/course/linuxfilesystem_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxfilesystem'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxfilesystem_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux File Permissions', 'linuxpermissions', c.id, 'assets/img/course/linuxpermissions_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxpermissions');

UPDATE course
SET image_link = 'assets/img/course/linuxpermissions_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxpermissions'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxpermissions_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Users and Groups', 'linuxusersgroups', c.id, 'assets/img/course/linuxusersgroups_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxusersgroups');

UPDATE course
SET image_link = 'assets/img/course/linuxusersgroups_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxusersgroups'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxusersgroups_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Process Management', 'linuxprocesses', c.id, 'assets/img/course/linuxprocesses_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxprocesses');

UPDATE course
SET image_link = 'assets/img/course/linuxprocesses_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxprocesses'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxprocesses_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Package Management', 'linuxpackages', c.id, 'assets/img/course/linuxpackages_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxpackages');

UPDATE course
SET image_link = 'assets/img/course/linuxpackages_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxpackages'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxpackages_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Disk and Storage', 'linuxdiskstorage', c.id, 'assets/img/course/linuxdiskstorage_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxdiskstorage');

UPDATE course
SET image_link = 'assets/img/course/linuxdiskstorage_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxdiskstorage'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxdiskstorage_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux System Logs', 'linuxsystemlogs', c.id, 'assets/img/course/linuxsystemlogs_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxsystemlogs');

UPDATE course
SET image_link = 'assets/img/course/linuxsystemlogs_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxsystemlogs'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxsystemlogs_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Networking Commands', 'linuxnetcommands', c.id, 'assets/img/course/linuxnetcommands_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxnetcommands');

UPDATE course
SET image_link = 'assets/img/course/linuxnetcommands_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxnetcommands'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxnetcommands_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux SSH Access', 'linuxsshaccess', c.id, 'assets/img/course/linuxsshaccess_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxsshaccess');

UPDATE course
SET image_link = 'assets/img/course/linuxsshaccess_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxsshaccess'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxsshaccess_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Cron and Scheduling', 'linuxcronschedule', c.id, 'assets/img/course/linuxcronschedule_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxcronschedule');

UPDATE course
SET image_link = 'assets/img/course/linuxcronschedule_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxcronschedule'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxcronschedule_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Text Processing', 'linuxtextprocessing', c.id, 'assets/img/course/linuxtextprocessing_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxtextprocessing');

UPDATE course
SET image_link = 'assets/img/course/linuxtextprocessing_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxtextprocessing'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxtextprocessing_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux System Services', 'linuxservices', c.id, 'assets/img/course/linuxservices_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxservices');

UPDATE course
SET image_link = 'assets/img/course/linuxservices_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxservices'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxservices_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Boot Process', 'linuxbootprocess', c.id, 'assets/img/course/linuxbootprocess_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxbootprocess');

UPDATE course
SET image_link = 'assets/img/course/linuxbootprocess_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxbootprocess'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxbootprocess_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Environment Variables', 'linuxenvvars', c.id, 'assets/img/course/linuxenvvars_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxenvvars');

UPDATE course
SET image_link = 'assets/img/course/linuxenvvars_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxenvvars'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxenvvars_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Archive and Compression', 'linuxarchives', c.id, 'assets/img/course/linuxarchives_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxarchives');

UPDATE course
SET image_link = 'assets/img/course/linuxarchives_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxarchives'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxarchives_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Find and Search', 'linuxfindsearch', c.id, 'assets/img/course/linuxfindsearch_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxfindsearch');

UPDATE course
SET image_link = 'assets/img/course/linuxfindsearch_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxfindsearch'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxfindsearch_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Editors Basics', 'linuxeditors', c.id, 'assets/img/course/linuxeditors_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxeditors');

UPDATE course
SET image_link = 'assets/img/course/linuxeditors_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxeditors'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxeditors_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux System Monitoring', 'linuxsysmonitoring', c.id, 'assets/img/course/linuxsysmonitoring_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxsysmonitoring');

UPDATE course
SET image_link = 'assets/img/course/linuxsysmonitoring_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxsysmonitoring'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxsysmonitoring_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Kernel Modules', 'linuxkernelmodules', c.id, 'assets/img/course/linuxkernelmodules_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxkernelmodules');

UPDATE course
SET image_link = 'assets/img/course/linuxkernelmodules_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxkernelmodules'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxkernelmodules_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Swap and Memory', 'linuxswapmemory', c.id, 'assets/img/course/linuxswapmemory_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxswapmemory');

UPDATE course
SET image_link = 'assets/img/course/linuxswapmemory_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxswapmemory'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxswapmemory_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Hostname and Time', 'linuxhostnametime', c.id, 'assets/img/course/linuxhostnametime_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxhostnametime');

UPDATE course
SET image_link = 'assets/img/course/linuxhostnametime_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxhostnametime'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxhostnametime_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Linux Troubleshooting Basics', 'linuxtroubleshoot', c.id, 'assets/img/course/linuxtroubleshoot_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'linux'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'linuxtroubleshoot');

UPDATE course
SET image_link = 'assets/img/course/linuxtroubleshoot_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'linuxtroubleshoot'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/linuxtroubleshoot_thumb.png');

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the Linux file system start from?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfilesystem'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the Linux file system start from?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The root directory /', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does the Linux file system start from?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The root directory /'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A drive letter such as C:', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does the Linux file system start from?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A drive letter such as C:'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The home folder only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does the Linux file system start from?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The home folder only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the Linux file system start from?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfilesystem'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the Linux file system start from?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The root directory /', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does the Linux file system start from?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The root directory /'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A drive letter such as C:', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does the Linux file system start from?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A drive letter such as C:'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The home folder only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does the Linux file system start from?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The home folder only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which directory commonly holds user home folders?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfilesystem'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which directory commonly holds user home folders?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/home', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Which directory commonly holds user home folders?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/home'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/boot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Which directory commonly holds user home folders?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/boot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/proc', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Which directory commonly holds user home folders?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/proc'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which directory commonly holds user home folders?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfilesystem'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which directory commonly holds user home folders?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/home', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Which directory commonly holds user home folders?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/home'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/boot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Which directory commonly holds user home folders?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/boot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/proc', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Which directory commonly holds user home folders?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/proc'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does /etc mainly store?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfilesystem'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does /etc mainly store?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'System configuration files', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does /etc mainly store?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'System configuration files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User downloads only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does /etc mainly store?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User downloads only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Temporary browser caches', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does /etc mainly store?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Temporary browser caches'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does /etc mainly store?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfilesystem'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does /etc mainly store?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'System configuration files', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does /etc mainly store?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'System configuration files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User downloads only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does /etc mainly store?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User downloads only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Temporary browser caches', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'What does /etc mainly store?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Temporary browser caches'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is /proc useful to an administrator?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfilesystem'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is /proc useful to an administrator?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It exposes process and kernel information as files', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Why is /proc useful to an administrator?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It exposes process and kernel information as files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It stores only old backups', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Why is /proc useful to an administrator?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It stores only old backups'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It replaces the package manager', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Why is /proc useful to an administrator?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It replaces the package manager'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is /proc useful to an administrator?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfilesystem'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is /proc useful to an administrator?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It exposes process and kernel information as files', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Why is /proc useful to an administrator?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It exposes process and kernel information as files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It stores only old backups', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Why is /proc useful to an administrator?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It stores only old backups'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It replaces the package manager', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'Why is /proc useful to an administrator?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It replaces the package manager'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An absolute path begins with what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfilesystem'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An absolute path begins with what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A leading slash', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'An absolute path begins with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A leading slash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A relative folder name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'An absolute path begins with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A relative folder name'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'An absolute path begins with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A file extension'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An absolute path begins with what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfilesystem'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An absolute path begins with what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A leading slash', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'An absolute path begins with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A leading slash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A relative folder name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'An absolute path begins with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A relative folder name'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfilesystem'
  AND q.question_title = 'An absolute path begins with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A file extension'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Linux permission bits describe access for whom?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpermissions'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Linux permission bits describe access for whom?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The owner, the group, and others', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Linux permission bits describe access for whom?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The owner, the group, and others'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the web browser', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Linux permission bits describe access for whom?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the web browser'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the package manager', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Linux permission bits describe access for whom?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the package manager'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Linux permission bits describe access for whom?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpermissions'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Linux permission bits describe access for whom?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The owner, the group, and others', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Linux permission bits describe access for whom?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The owner, the group, and others'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the web browser', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Linux permission bits describe access for whom?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the web browser'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the package manager', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Linux permission bits describe access for whom?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the package manager'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the execute bit allow on a directory?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpermissions'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the execute bit allow on a directory?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Entering or searching that directory', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'What does the execute bit allow on a directory?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Entering or searching that directory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Renaming the kernel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'What does the execute bit allow on a directory?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Renaming the kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formatting the disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'What does the execute bit allow on a directory?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formatting the disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the execute bit allow on a directory?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpermissions'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the execute bit allow on a directory?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Entering or searching that directory', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'What does the execute bit allow on a directory?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Entering or searching that directory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Renaming the kernel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'What does the execute bit allow on a directory?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Renaming the kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formatting the disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'What does the execute bit allow on a directory?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formatting the disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which command changes the owner of a file?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpermissions'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which command changes the owner of a file?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chown', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Which command changes the owner of a file?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chown'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chmod', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Which command changes the owner of a file?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chmod'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'pwd', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Which command changes the owner of a file?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'pwd'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which command changes the owner of a file?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpermissions'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which command changes the owner of a file?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chown', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Which command changes the owner of a file?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chown'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chmod', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Which command changes the owner of a file?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chmod'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'pwd', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Which command changes the owner of a file?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'pwd'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why avoid granting world-writable permissions casually?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpermissions'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why avoid granting world-writable permissions casually?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Any local user could change the file', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Why avoid granting world-writable permissions casually?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Any local user could change the file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'World-writable files cannot be read', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Why avoid granting world-writable permissions casually?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'World-writable files cannot be read'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Permissions do not affect access', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Why avoid granting world-writable permissions casually?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Permissions do not affect access'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why avoid granting world-writable permissions casually?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpermissions'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why avoid granting world-writable permissions casually?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Any local user could change the file', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Why avoid granting world-writable permissions casually?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Any local user could change the file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'World-writable files cannot be read', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Why avoid granting world-writable permissions casually?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'World-writable files cannot be read'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Permissions do not affect access', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Why avoid granting world-writable permissions casually?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Permissions do not affect access'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Numeric mode 644 typically means what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpermissions'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Numeric mode 644 typically means what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Owner can read and write; others can read', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Numeric mode 644 typically means what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Owner can read and write; others can read'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Everyone can execute the file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Numeric mode 644 typically means what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Everyone can execute the file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The file is deleted', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Numeric mode 644 typically means what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The file is deleted'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Numeric mode 644 typically means what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpermissions'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Numeric mode 644 typically means what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Owner can read and write; others can read', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Numeric mode 644 typically means what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Owner can read and write; others can read'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Everyone can execute the file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Numeric mode 644 typically means what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Everyone can execute the file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The file is deleted', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpermissions'
  AND q.question_title = 'Numeric mode 644 typically means what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The file is deleted'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Where does Linux commonly store local user account names?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxusersgroups'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Where does Linux commonly store local user account names?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/etc/passwd', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Where does Linux commonly store local user account names?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/etc/passwd'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/etc/hosts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Where does Linux commonly store local user account names?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/etc/hosts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/var/log only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Where does Linux commonly store local user account names?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/var/log only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Where does Linux commonly store local user account names?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxusersgroups'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Where does Linux commonly store local user account names?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/etc/passwd', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Where does Linux commonly store local user account names?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/etc/passwd'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/etc/hosts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Where does Linux commonly store local user account names?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/etc/hosts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '/var/log only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Where does Linux commonly store local user account names?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '/var/log only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a primary group used for?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxusersgroups'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a primary group used for?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The default group ownership of files a user creates', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'What is a primary group used for?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The default group ownership of files a user creates'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The hostname of the machine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'What is a primary group used for?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The hostname of the machine'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The kernel version', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'What is a primary group used for?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The kernel version'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a primary group used for?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxusersgroups'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a primary group used for?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The default group ownership of files a user creates', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'What is a primary group used for?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The default group ownership of files a user creates'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The hostname of the machine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'What is a primary group used for?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The hostname of the machine'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The kernel version', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'What is a primary group used for?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The kernel version'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which command adds a local user account?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxusersgroups'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which command adds a local user account?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'useradd', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Which command adds a local user account?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'useradd'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chmod', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Which command adds a local user account?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chmod'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'df', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Which command adds a local user account?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'df'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which command adds a local user account?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxusersgroups'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which command adds a local user account?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'useradd', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Which command adds a local user account?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'useradd'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chmod', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Which command adds a local user account?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chmod'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'df', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Which command adds a local user account?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'df'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why disable a departed user''s account?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxusersgroups'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why disable a departed user''s account?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The account should no longer be able to sign in', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Why disable a departed user''s account?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The account should no longer be able to sign in'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disabled accounts free all disk space', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Why disable a departed user''s account?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disabled accounts free all disk space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux cannot lock an account', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Why disable a departed user''s account?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux cannot lock an account'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why disable a departed user''s account?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxusersgroups'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why disable a departed user''s account?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The account should no longer be able to sign in', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Why disable a departed user''s account?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The account should no longer be able to sign in'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disabled accounts free all disk space', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Why disable a departed user''s account?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disabled accounts free all disk space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux cannot lock an account', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'Why disable a departed user''s account?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux cannot lock an account'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The id command shows what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxusersgroups'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The id command shows what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User and group identifiers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'The id command shows what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User and group identifiers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk free space', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'The id command shows what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk free space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Open network ports', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'The id command shows what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Open network ports'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The id command shows what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxusersgroups'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The id command shows what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User and group identifiers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'The id command shows what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User and group identifiers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk free space', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'The id command shows what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk free space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Open network ports', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxusersgroups'
  AND q.question_title = 'The id command shows what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Open network ports'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What identifies a running Linux process?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxprocesses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What identifies a running Linux process?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A process ID', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What identifies a running Linux process?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A process ID'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What identifies a running Linux process?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A file extension'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A MAC address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What identifies a running Linux process?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A MAC address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What identifies a running Linux process?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxprocesses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What identifies a running Linux process?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A process ID', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What identifies a running Linux process?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A process ID'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What identifies a running Linux process?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A file extension'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A MAC address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What identifies a running Linux process?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A MAC address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which command lists running processes?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxprocesses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which command lists running processes?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ps', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Which command lists running processes?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ps'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'mkdir', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Which command lists running processes?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'mkdir'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'touch', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Which command lists running processes?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'touch'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which command lists running processes?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxprocesses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which command lists running processes?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ps', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Which command lists running processes?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ps'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'mkdir', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Which command lists running processes?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'mkdir'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'touch', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Which command lists running processes?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'touch'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a parent process usually do when it starts work?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxprocesses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a parent process usually do when it starts work?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create child processes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What does a parent process usually do when it starts work?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create child processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rewrite the bootloader', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What does a parent process usually do when it starts work?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rewrite the bootloader'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete /etc', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What does a parent process usually do when it starts work?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete /etc'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a parent process usually do when it starts work?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxprocesses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a parent process usually do when it starts work?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create child processes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What does a parent process usually do when it starts work?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create child processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rewrite the bootloader', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What does a parent process usually do when it starts work?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rewrite the bootloader'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete /etc', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'What does a parent process usually do when it starts work?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete /etc'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why inspect CPU and memory use before killing a process?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxprocesses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why inspect CPU and memory use before killing a process?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The process may be busy for a valid reason', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Why inspect CPU and memory use before killing a process?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The process may be busy for a valid reason'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'kill always restarts the machine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Why inspect CPU and memory use before killing a process?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'kill always restarts the machine'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Process lists cannot show resource use', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Why inspect CPU and memory use before killing a process?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Process lists cannot show resource use'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why inspect CPU and memory use before killing a process?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxprocesses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why inspect CPU and memory use before killing a process?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The process may be busy for a valid reason', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Why inspect CPU and memory use before killing a process?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The process may be busy for a valid reason'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'kill always restarts the machine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Why inspect CPU and memory use before killing a process?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'kill always restarts the machine'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Process lists cannot show resource use', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'Why inspect CPU and memory use before killing a process?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Process lists cannot show resource use'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A background job in a shell continues how?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxprocesses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A background job in a shell continues how?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Without holding the terminal prompt', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'A background job in a shell continues how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Without holding the terminal prompt'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only after a reboot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'A background job in a shell continues how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only after a reboot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only as the root user', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'A background job in a shell continues how?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only as the root user'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A background job in a shell continues how?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxprocesses'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A background job in a shell continues how?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Without holding the terminal prompt', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'A background job in a shell continues how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Without holding the terminal prompt'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only after a reboot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'A background job in a shell continues how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only after a reboot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only as the root user', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxprocesses'
  AND q.question_title = 'A background job in a shell continues how?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only as the root user'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Linux package manager installs software from what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpackages'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Linux package manager installs software from what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Configured repositories', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'A Linux package manager installs software from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Configured repositories'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only USB printers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'A Linux package manager installs software from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only USB printers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only DNS servers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'A Linux package manager installs software from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only DNS servers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Linux package manager installs software from what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpackages'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Linux package manager installs software from what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Configured repositories', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'A Linux package manager installs software from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Configured repositories'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only USB printers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'A Linux package manager installs software from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only USB printers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only DNS servers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'A Linux package manager installs software from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only DNS servers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why refresh the package index before installing?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpackages'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why refresh the package index before installing?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The local list of available packages may be stale', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why refresh the package index before installing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The local list of available packages may be stale'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Refreshing deletes installed software', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why refresh the package index before installing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Refreshing deletes installed software'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Indexes are unused by package tools', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why refresh the package index before installing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Indexes are unused by package tools'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why refresh the package index before installing?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpackages'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why refresh the package index before installing?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The local list of available packages may be stale', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why refresh the package index before installing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The local list of available packages may be stale'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Refreshing deletes installed software', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why refresh the package index before installing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Refreshing deletes installed software'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Indexes are unused by package tools', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why refresh the package index before installing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Indexes are unused by package tools'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does removing a package usually take away?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpackages'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does removing a package usually take away?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The installed program files for that package', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'What does removing a package usually take away?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The installed program files for that package'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The entire operating system', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'What does removing a package usually take away?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The entire operating system'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All user home folders', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'What does removing a package usually take away?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All user home folders'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does removing a package usually take away?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpackages'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does removing a package usually take away?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The installed program files for that package', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'What does removing a package usually take away?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The installed program files for that package'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The entire operating system', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'What does removing a package usually take away?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The entire operating system'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All user home folders', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'What does removing a package usually take away?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All user home folders'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check a package signature or repository trust?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpackages'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check a package signature or repository trust?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The system should install software from an expected source', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why check a package signature or repository trust?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The system should install software from an expected source'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Signatures change file permissions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why check a package signature or repository trust?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Signatures change file permissions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Repositories cannot be identified', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why check a package signature or repository trust?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Repositories cannot be identified'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check a package signature or repository trust?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpackages'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check a package signature or repository trust?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The system should install software from an expected source', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why check a package signature or repository trust?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The system should install software from an expected source'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Signatures change file permissions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why check a package signature or repository trust?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Signatures change file permissions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Repositories cannot be identified', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Why check a package signature or repository trust?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Repositories cannot be identified'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Dependency resolution means the package tool does what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpackages'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Dependency resolution means the package tool does what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Installs other packages the software needs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Dependency resolution means the package tool does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Installs other packages the software needs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Renames the hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Dependency resolution means the package tool does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Renames the hostname'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formats a disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Dependency resolution means the package tool does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formats a disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Dependency resolution means the package tool does what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxpackages'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Dependency resolution means the package tool does what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Installs other packages the software needs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Dependency resolution means the package tool does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Installs other packages the software needs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Renames the hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Dependency resolution means the package tool does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Renames the hostname'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formats a disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxpackages'
  AND q.question_title = 'Dependency resolution means the package tool does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formats a disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The df command reports what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxdiskstorage'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The df command reports what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Free and used space on mounted file systems', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'The df command reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Free and used space on mounted file systems'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Open SSH sessions only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'The df command reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Open SSH sessions only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'The df command reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User passwords'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The df command reports what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxdiskstorage'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The df command reports what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Free and used space on mounted file systems', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'The df command reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Free and used space on mounted file systems'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Open SSH sessions only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'The df command reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Open SSH sessions only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'The df command reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User passwords'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does mounting do?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxdiskstorage'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does mounting do?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Attaches a file system to a directory', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'What does mounting do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Attaches a file system to a directory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes a partition', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'What does mounting do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes a partition'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Changes the kernel version', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'What does mounting do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Changes the kernel version'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does mounting do?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxdiskstorage'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does mounting do?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Attaches a file system to a directory', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'What does mounting do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Attaches a file system to a directory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes a partition', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'What does mounting do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes a partition'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Changes the kernel version', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'What does mounting do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Changes the kernel version'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check inode usage as well as disk space?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxdiskstorage'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check inode usage as well as disk space?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A file system can run out of inodes while space remains', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Why check inode usage as well as disk space?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A file system can run out of inodes while space remains'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Inodes store only hostnames', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Why check inode usage as well as disk space?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Inodes store only hostnames'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk space and inodes are the same counter', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Why check inode usage as well as disk space?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk space and inodes are the same counter'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check inode usage as well as disk space?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxdiskstorage'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check inode usage as well as disk space?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A file system can run out of inodes while space remains', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Why check inode usage as well as disk space?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A file system can run out of inodes while space remains'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Inodes store only hostnames', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Why check inode usage as well as disk space?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Inodes store only hostnames'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk space and inodes are the same counter', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Why check inode usage as well as disk space?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk space and inodes are the same counter'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A block device usually represents what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxdiskstorage'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A block device usually represents what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A disk or partition', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'A block device usually represents what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A disk or partition'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shell variable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'A block device usually represents what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shell variable'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A DNS record', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'A block device usually represents what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A DNS record'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A block device usually represents what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxdiskstorage'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A block device usually represents what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A disk or partition', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'A block device usually represents what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A disk or partition'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shell variable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'A block device usually represents what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shell variable'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A DNS record', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'A block device usually represents what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A DNS record'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Unmounting a file system should happen when?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxdiskstorage'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Unmounting a file system should happen when?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Before removing a disk that is still in use', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Unmounting a file system should happen when?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Before removing a disk that is still in use'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Before every ls command', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Unmounting a file system should happen when?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Before every ls command'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only after deleting /home', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Unmounting a file system should happen when?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only after deleting /home'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Unmounting a file system should happen when?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxdiskstorage'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Unmounting a file system should happen when?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Before removing a disk that is still in use', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Unmounting a file system should happen when?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Before removing a disk that is still in use'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Before every ls command', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Unmounting a file system should happen when?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Before every ls command'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only after deleting /home', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxdiskstorage'
  AND q.question_title = 'Unmounting a file system should happen when?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only after deleting /home'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Linux system logs record what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsystemlogs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Linux system logs record what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Events from the kernel, services, and applications', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Linux system logs record what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Events from the kernel, services, and applications'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only desktop wallpapers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Linux system logs record what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only desktop wallpapers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only package names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Linux system logs record what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only package names'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Linux system logs record what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsystemlogs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Linux system logs record what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Events from the kernel, services, and applications', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Linux system logs record what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Events from the kernel, services, and applications'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only desktop wallpapers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Linux system logs record what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only desktop wallpapers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only package names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Linux system logs record what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only package names'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why read logs after a service fails to start?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsystemlogs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why read logs after a service fails to start?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The log often states the error', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why read logs after a service fails to start?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The log often states the error'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Logs replace configuration files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why read logs after a service fails to start?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Logs replace configuration files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Failed services never write messages', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why read logs after a service fails to start?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Failed services never write messages'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why read logs after a service fails to start?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsystemlogs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why read logs after a service fails to start?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The log often states the error', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why read logs after a service fails to start?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The log often states the error'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Logs replace configuration files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why read logs after a service fails to start?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Logs replace configuration files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Failed services never write messages', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why read logs after a service fails to start?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Failed services never write messages'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'journalctl is commonly used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsystemlogs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'journalctl is commonly used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Read systemd journal entries', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'journalctl is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Read systemd journal entries'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create user accounts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'journalctl is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create user accounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Format a disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'journalctl is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Format a disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'journalctl is commonly used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsystemlogs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'journalctl is commonly used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Read systemd journal entries', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'journalctl is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Read systemd journal entries'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create user accounts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'journalctl is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create user accounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Format a disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'journalctl is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Format a disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why rotate log files?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsystemlogs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why rotate log files?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Old logs should not fill the disk forever', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why rotate log files?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Old logs should not fill the disk forever'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rotation deletes the operating system', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why rotate log files?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rotation deletes the operating system'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Logs cannot grow', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why rotate log files?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Logs cannot grow'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why rotate log files?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsystemlogs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why rotate log files?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Old logs should not fill the disk forever', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why rotate log files?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Old logs should not fill the disk forever'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rotation deletes the operating system', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why rotate log files?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rotation deletes the operating system'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Logs cannot grow', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'Why rotate log files?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Logs cannot grow'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A log timestamp helps an administrator do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsystemlogs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A log timestamp helps an administrator do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Order events and match them to an incident', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'A log timestamp helps an administrator do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Order events and match them to an incident'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Change file ownership', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'A log timestamp helps an administrator do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Change file ownership'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assign an IP address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'A log timestamp helps an administrator do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assign an IP address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A log timestamp helps an administrator do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsystemlogs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A log timestamp helps an administrator do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Order events and match them to an incident', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'A log timestamp helps an administrator do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Order events and match them to an incident'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Change file ownership', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'A log timestamp helps an administrator do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Change file ownership'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assign an IP address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsystemlogs'
  AND q.question_title = 'A log timestamp helps an administrator do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assign an IP address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Linux command is commonly used to test reachability?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxnetcommands'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Linux command is commonly used to test reachability?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ping', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Which Linux command is commonly used to test reachability?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ping'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chmod', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Which Linux command is commonly used to test reachability?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chmod'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'mkdir', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Which Linux command is commonly used to test reachability?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'mkdir'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Linux command is commonly used to test reachability?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxnetcommands'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Linux command is commonly used to test reachability?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ping', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Which Linux command is commonly used to test reachability?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ping'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chmod', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Which Linux command is commonly used to test reachability?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chmod'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'mkdir', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Which Linux command is commonly used to test reachability?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'mkdir'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the ip command inspect or change?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxnetcommands'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the ip command inspect or change?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network interfaces, addresses, and routes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does the ip command inspect or change?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network interfaces, addresses, and routes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only file permissions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does the ip command inspect or change?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only file permissions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only cron jobs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does the ip command inspect or change?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only cron jobs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the ip command inspect or change?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxnetcommands'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the ip command inspect or change?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network interfaces, addresses, and routes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does the ip command inspect or change?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network interfaces, addresses, and routes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only file permissions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does the ip command inspect or change?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only file permissions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only cron jobs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does the ip command inspect or change?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only cron jobs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check listening ports on a Linux server?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxnetcommands'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check listening ports on a Linux server?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To see which services are accepting connections', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Why check listening ports on a Linux server?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To see which services are accepting connections'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To rename the hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Why check listening ports on a Linux server?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To rename the hostname'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To compress log files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Why check listening ports on a Linux server?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To compress log files'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check listening ports on a Linux server?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxnetcommands'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check listening ports on a Linux server?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To see which services are accepting connections', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Why check listening ports on a Linux server?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To see which services are accepting connections'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To rename the hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Why check listening ports on a Linux server?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To rename the hostname'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To compress log files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'Why check listening ports on a Linux server?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To compress log files'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does /etc/resolv.conf usually configure?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxnetcommands'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does /etc/resolv.conf usually configure?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DNS resolver settings', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does /etc/resolv.conf usually configure?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DNS resolver settings'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk partitions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does /etc/resolv.conf usually configure?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk partitions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does /etc/resolv.conf usually configure?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User passwords'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does /etc/resolv.conf usually configure?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxnetcommands'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does /etc/resolv.conf usually configure?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'DNS resolver settings', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does /etc/resolv.conf usually configure?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'DNS resolver settings'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk partitions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does /etc/resolv.conf usually configure?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk partitions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'User passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'What does /etc/resolv.conf usually configure?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'User passwords'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A default route tells Linux where to send what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxnetcommands'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A default route tells Linux where to send what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Traffic for destinations without a more specific route', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'A default route tells Linux where to send what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Traffic for destinations without a more specific route'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only local file copies', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'A default route tells Linux where to send what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only local file copies'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only print jobs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'A default route tells Linux where to send what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only print jobs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A default route tells Linux where to send what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxnetcommands'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A default route tells Linux where to send what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Traffic for destinations without a more specific route', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'A default route tells Linux where to send what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Traffic for destinations without a more specific route'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only local file copies', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'A default route tells Linux where to send what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only local file copies'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only print jobs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxnetcommands'
  AND q.question_title = 'A default route tells Linux where to send what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only print jobs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'SSH is used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsshaccess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'SSH is used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Open an encrypted remote shell session', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'SSH is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Open an encrypted remote shell session'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Format a local disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'SSH is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Format a local disk'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit CSS files only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'SSH is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit CSS files only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'SSH is used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsshaccess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'SSH is used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Open an encrypted remote shell session', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'SSH is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Open an encrypted remote shell session'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Format a local disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'SSH is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Format a local disk'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit CSS files only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'SSH is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit CSS files only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why prefer SSH keys over a shared password?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsshaccess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why prefer SSH keys over a shared password?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A key can authenticate without sending the private key', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why prefer SSH keys over a shared password?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A key can authenticate without sending the private key'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keys disable encryption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why prefer SSH keys over a shared password?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keys disable encryption'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Passwords cannot be used on Linux', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why prefer SSH keys over a shared password?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Passwords cannot be used on Linux'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why prefer SSH keys over a shared password?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsshaccess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why prefer SSH keys over a shared password?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A key can authenticate without sending the private key', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why prefer SSH keys over a shared password?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A key can authenticate without sending the private key'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keys disable encryption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why prefer SSH keys over a shared password?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keys disable encryption'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Passwords cannot be used on Linux', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why prefer SSH keys over a shared password?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Passwords cannot be used on Linux'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Where are a user''s authorized SSH public keys often stored?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsshaccess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Where are a user''s authorized SSH public keys often stored?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In ~/.ssh/authorized_keys', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Where are a user''s authorized SSH public keys often stored?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In ~/.ssh/authorized_keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In /etc/fstab', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Where are a user''s authorized SSH public keys often stored?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In /etc/fstab'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In /boot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Where are a user''s authorized SSH public keys often stored?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In /boot'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Where are a user''s authorized SSH public keys often stored?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsshaccess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Where are a user''s authorized SSH public keys often stored?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In ~/.ssh/authorized_keys', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Where are a user''s authorized SSH public keys often stored?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In ~/.ssh/authorized_keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In /etc/fstab', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Where are a user''s authorized SSH public keys often stored?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In /etc/fstab'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'In /boot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Where are a user''s authorized SSH public keys often stored?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'In /boot'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why restrict which users may log in over SSH?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsshaccess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why restrict which users may log in over SSH?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Remote access should be limited to intended accounts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why restrict which users may log in over SSH?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Remote access should be limited to intended accounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SSH cannot authenticate users', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why restrict which users may log in over SSH?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SSH cannot authenticate users'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Every account must accept remote login', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why restrict which users may log in over SSH?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Every account must accept remote login'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why restrict which users may log in over SSH?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsshaccess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why restrict which users may log in over SSH?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Remote access should be limited to intended accounts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why restrict which users may log in over SSH?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Remote access should be limited to intended accounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SSH cannot authenticate users', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why restrict which users may log in over SSH?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SSH cannot authenticate users'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Every account must accept remote login', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'Why restrict which users may log in over SSH?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Every account must accept remote login'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The ssh command needs what to reach a server?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsshaccess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The ssh command needs what to reach a server?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A host name or address and a user account', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'The ssh command needs what to reach a server?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A host name or address and a user account'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A local printer queue', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'The ssh command needs what to reach a server?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A local printer queue'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A spreadsheet file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'The ssh command needs what to reach a server?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A spreadsheet file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The ssh command needs what to reach a server?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsshaccess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The ssh command needs what to reach a server?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A host name or address and a user account', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'The ssh command needs what to reach a server?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A host name or address and a user account'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A local printer queue', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'The ssh command needs what to reach a server?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A local printer queue'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A spreadsheet file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsshaccess'
  AND q.question_title = 'The ssh command needs what to reach a server?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A spreadsheet file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'cron is used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxcronschedule'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'cron is used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Run commands on a schedule', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'cron is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Run commands on a schedule'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mount disks by hand', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'cron is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mount disks by hand'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit file permissions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'cron is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit file permissions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'cron is used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxcronschedule'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'cron is used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Run commands on a schedule', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'cron is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Run commands on a schedule'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mount disks by hand', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'cron is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mount disks by hand'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit file permissions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'cron is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit file permissions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A crontab line specifies what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxcronschedule'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A crontab line specifies what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'When a command should run and which command to run', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'A crontab line specifies what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'When a command should run and which command to run'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'A crontab line specifies what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the hostname'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the kernel version', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'A crontab line specifies what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the kernel version'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A crontab line specifies what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxcronschedule'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A crontab line specifies what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'When a command should run and which command to run', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'A crontab line specifies what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'When a command should run and which command to run'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'A crontab line specifies what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the hostname'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the kernel version', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'A crontab line specifies what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the kernel version'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why redirect cron job output?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxcronschedule'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why redirect cron job output?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Scheduled commands may fail without a terminal to show errors', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'Why redirect cron job output?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Scheduled commands may fail without a terminal to show errors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'cron cannot run commands otherwise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'Why redirect cron job output?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'cron cannot run commands otherwise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Output redirection deletes the schedule', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'Why redirect cron job output?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Output redirection deletes the schedule'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why redirect cron job output?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxcronschedule'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why redirect cron job output?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Scheduled commands may fail without a terminal to show errors', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'Why redirect cron job output?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Scheduled commands may fail without a terminal to show errors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'cron cannot run commands otherwise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'Why redirect cron job output?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'cron cannot run commands otherwise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Output redirection deletes the schedule', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'Why redirect cron job output?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Output redirection deletes the schedule'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the @reboot cron shortcut mean?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxcronschedule'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the @reboot cron shortcut mean?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Run the command when the system starts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'What does the @reboot cron shortcut mean?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Run the command when the system starts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete the crontab', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'What does the @reboot cron shortcut mean?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete the crontab'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reboot after every command', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'What does the @reboot cron shortcut mean?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reboot after every command'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the @reboot cron shortcut mean?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxcronschedule'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the @reboot cron shortcut mean?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Run the command when the system starts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'What does the @reboot cron shortcut mean?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Run the command when the system starts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete the crontab', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'What does the @reboot cron shortcut mean?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete the crontab'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reboot after every command', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'What does the @reboot cron shortcut mean?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reboot after every command'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'User crontabs are separate so that what is true?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxcronschedule'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'User crontabs are separate so that what is true?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Each user can schedule that user''s own jobs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'User crontabs are separate so that what is true?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Each user can schedule that user''s own jobs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only root can ever schedule work', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'User crontabs are separate so that what is true?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only root can ever schedule work'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'cron ignores user identity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'User crontabs are separate so that what is true?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'cron ignores user identity'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'User crontabs are separate so that what is true?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxcronschedule'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'User crontabs are separate so that what is true?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Each user can schedule that user''s own jobs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'User crontabs are separate so that what is true?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Each user can schedule that user''s own jobs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only root can ever schedule work', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'User crontabs are separate so that what is true?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only root can ever schedule work'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'cron ignores user identity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxcronschedule'
  AND q.question_title = 'User crontabs are separate so that what is true?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'cron ignores user identity'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'grep is commonly used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtextprocessing'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'grep is commonly used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Find lines that match a pattern', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'grep is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Find lines that match a pattern'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create user accounts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'grep is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create user accounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mount a file system', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'grep is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mount a file system'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'grep is commonly used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtextprocessing'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'grep is commonly used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Find lines that match a pattern', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'grep is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Find lines that match a pattern'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create user accounts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'grep is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create user accounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mount a file system', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'grep is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mount a file system'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why pipe one command into another?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtextprocessing'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why pipe one command into another?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The second command can process the first command''s output', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why pipe one command into another?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The second command can process the first command''s output'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Pipes delete the source file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why pipe one command into another?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Pipes delete the source file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux commands cannot share data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why pipe one command into another?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux commands cannot share data'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why pipe one command into another?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtextprocessing'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why pipe one command into another?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The second command can process the first command''s output', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why pipe one command into another?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The second command can process the first command''s output'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Pipes delete the source file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why pipe one command into another?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Pipes delete the source file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux commands cannot share data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why pipe one command into another?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux commands cannot share data'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does sort do to input lines?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtextprocessing'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does sort do to input lines?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Orders them', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'What does sort do to input lines?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Orders them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypts them', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'What does sort do to input lines?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypts them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes them', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'What does sort do to input lines?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes them'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does sort do to input lines?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtextprocessing'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does sort do to input lines?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Orders them', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'What does sort do to input lines?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Orders them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypts them', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'What does sort do to input lines?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypts them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes them', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'What does sort do to input lines?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes them'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why use cut or awk on structured text?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtextprocessing'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why use cut or awk on structured text?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They can extract selected fields', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why use cut or awk on structured text?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They can extract selected fields'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They format disks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why use cut or awk on structured text?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They format disks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They change the hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why use cut or awk on structured text?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They change the hostname'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why use cut or awk on structured text?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtextprocessing'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why use cut or awk on structured text?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They can extract selected fields', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why use cut or awk on structured text?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They can extract selected fields'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They format disks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why use cut or awk on structured text?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They format disks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They change the hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'Why use cut or awk on structured text?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They change the hostname'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'wc -l reports what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtextprocessing'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'wc -l reports what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of lines', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'wc -l reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of lines'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The file owner', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'wc -l reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The file owner'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The process ID', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'wc -l reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The process ID'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'wc -l reports what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtextprocessing'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'wc -l reports what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of lines', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'wc -l reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of lines'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The file owner', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'wc -l reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The file owner'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The process ID', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtextprocessing'
  AND q.question_title = 'wc -l reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The process ID'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Linux system service is what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxservices'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Linux system service is what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A background program managed by the system', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'A Linux system service is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A background program managed by the system'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user home folder', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'A Linux system service is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user home folder'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A disk partition only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'A Linux system service is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A disk partition only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Linux system service is what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxservices'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Linux system service is what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A background program managed by the system', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'A Linux system service is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A background program managed by the system'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user home folder', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'A Linux system service is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user home folder'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A disk partition only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'A Linux system service is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A disk partition only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which tool commonly starts and stops services on modern Linux?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxservices'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which tool commonly starts and stops services on modern Linux?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'systemctl', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Which tool commonly starts and stops services on modern Linux?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'systemctl'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chmod', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Which tool commonly starts and stops services on modern Linux?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chmod'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'pwd', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Which tool commonly starts and stops services on modern Linux?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'pwd'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which tool commonly starts and stops services on modern Linux?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxservices'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which tool commonly starts and stops services on modern Linux?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'systemctl', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Which tool commonly starts and stops services on modern Linux?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'systemctl'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'chmod', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Which tool commonly starts and stops services on modern Linux?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'chmod'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'pwd', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Which tool commonly starts and stops services on modern Linux?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'pwd'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why enable a service?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxservices'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why enable a service?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So it starts automatically at boot', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Why enable a service?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So it starts automatically at boot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So the disk is formatted', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Why enable a service?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So the disk is formatted'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So all users are deleted', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Why enable a service?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So all users are deleted'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why enable a service?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxservices'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why enable a service?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So it starts automatically at boot', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Why enable a service?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So it starts automatically at boot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So the disk is formatted', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Why enable a service?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So the disk is formatted'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So all users are deleted', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Why enable a service?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So all users are deleted'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What should an administrator check if a service is inactive?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxservices'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What should an administrator check if a service is inactive?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Its status and recent logs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'What should an administrator check if a service is inactive?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Its status and recent logs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the desktop theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'What should an administrator check if a service is inactive?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the desktop theme'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'What should an administrator check if a service is inactive?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the file extension'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What should an administrator check if a service is inactive?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxservices'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What should an administrator check if a service is inactive?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Its status and recent logs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'What should an administrator check if a service is inactive?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Its status and recent logs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the desktop theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'What should an administrator check if a service is inactive?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the desktop theme'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'What should an administrator check if a service is inactive?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the file extension'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Restarting a service does what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxservices'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Restarting a service does what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stops it and starts it again', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Restarting a service does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stops it and starts it again'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes its package', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Restarting a service does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes its package'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Changes the machine hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Restarting a service does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Changes the machine hostname'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Restarting a service does what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxservices'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Restarting a service does what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stops it and starts it again', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Restarting a service does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stops it and starts it again'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes its package', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Restarting a service does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes its package'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Changes the machine hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxservices'
  AND q.question_title = 'Restarting a service does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Changes the machine hostname'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the bootloader do?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxbootprocess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the bootloader do?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Loads the Linux kernel', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What does the bootloader do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Loads the Linux kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Creates user passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What does the bootloader do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Creates user passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formats every disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What does the bootloader do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formats every disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the bootloader do?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxbootprocess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the bootloader do?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Loads the Linux kernel', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What does the bootloader do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Loads the Linux kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Creates user passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What does the bootloader do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Creates user passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formats every disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What does the bootloader do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formats every disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why does the kernel mount a root file system?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxbootprocess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why does the kernel mount a root file system?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The system needs its files before services can start', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why does the kernel mount a root file system?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The system needs its files before services can start'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The root file system is unused after boot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why does the kernel mount a root file system?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The root file system is unused after boot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Bootloaders cannot load a kernel otherwise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why does the kernel mount a root file system?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Bootloaders cannot load a kernel otherwise'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why does the kernel mount a root file system?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxbootprocess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why does the kernel mount a root file system?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The system needs its files before services can start', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why does the kernel mount a root file system?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The system needs its files before services can start'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The root file system is unused after boot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why does the kernel mount a root file system?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The root file system is unused after boot'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Bootloaders cannot load a kernel otherwise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why does the kernel mount a root file system?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Bootloaders cannot load a kernel otherwise'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the role of an init system such as systemd?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxbootprocess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the role of an init system such as systemd?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Start and manage system services', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What is the role of an init system such as systemd?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Start and manage system services'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace the CPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What is the role of an init system such as systemd?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace the CPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assign MAC addresses only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What is the role of an init system such as systemd?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assign MAC addresses only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the role of an init system such as systemd?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxbootprocess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the role of an init system such as systemd?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Start and manage system services', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What is the role of an init system such as systemd?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Start and manage system services'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replace the CPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What is the role of an init system such as systemd?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replace the CPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Assign MAC addresses only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'What is the role of an init system such as systemd?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Assign MAC addresses only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why review boot messages after a failed start?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxbootprocess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why review boot messages after a failed start?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They can show which step failed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why review boot messages after a failed start?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They can show which step failed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Boot messages are only decorative', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why review boot messages after a failed start?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Boot messages are only decorative'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Failed boots never record messages', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why review boot messages after a failed start?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Failed boots never record messages'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why review boot messages after a failed start?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxbootprocess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why review boot messages after a failed start?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They can show which step failed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why review boot messages after a failed start?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They can show which step failed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Boot messages are only decorative', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why review boot messages after a failed start?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Boot messages are only decorative'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Failed boots never record messages', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'Why review boot messages after a failed start?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Failed boots never record messages'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A rescue or emergency target is used when?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxbootprocess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A rescue or emergency target is used when?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Normal multi-user startup cannot proceed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'A rescue or emergency target is used when?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Normal multi-user startup cannot proceed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user opens a text editor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'A rescue or emergency target is used when?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user opens a text editor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A package index is refreshed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'A rescue or emergency target is used when?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A package index is refreshed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A rescue or emergency target is used when?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxbootprocess'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A rescue or emergency target is used when?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Normal multi-user startup cannot proceed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'A rescue or emergency target is used when?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Normal multi-user startup cannot proceed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user opens a text editor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'A rescue or emergency target is used when?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user opens a text editor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A package index is refreshed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxbootprocess'
  AND q.question_title = 'A rescue or emergency target is used when?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A package index is refreshed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An environment variable stores what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxenvvars'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An environment variable stores what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A named value available to processes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'An environment variable stores what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A named value available to processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A disk partition', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'An environment variable stores what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A disk partition'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'An environment variable stores what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network cable'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An environment variable stores what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxenvvars'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An environment variable stores what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A named value available to processes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'An environment variable stores what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A named value available to processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A disk partition', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'An environment variable stores what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A disk partition'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'An environment variable stores what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network cable'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does PATH control?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxenvvars'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does PATH control?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Where the shell looks for commands', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'What does PATH control?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Where the shell looks for commands'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The file permission mask only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'What does PATH control?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The file permission mask only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The system clock', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'What does PATH control?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The system clock'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does PATH control?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxenvvars'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does PATH control?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Where the shell looks for commands', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'What does PATH control?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Where the shell looks for commands'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The file permission mask only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'What does PATH control?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The file permission mask only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The system clock', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'What does PATH control?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The system clock'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How does a child process receive environment variables?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxenvvars'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How does a child process receive environment variables?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They are inherited from the parent process', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'How does a child process receive environment variables?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They are inherited from the parent process'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They are read only from DNS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'How does a child process receive environment variables?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They are read only from DNS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They are stored only in /boot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'How does a child process receive environment variables?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They are stored only in /boot'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How does a child process receive environment variables?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxenvvars'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How does a child process receive environment variables?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They are inherited from the parent process', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'How does a child process receive environment variables?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They are inherited from the parent process'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They are read only from DNS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'How does a child process receive environment variables?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They are read only from DNS'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They are stored only in /boot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'How does a child process receive environment variables?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They are stored only in /boot'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why avoid putting secrets in a world-readable profile file?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxenvvars'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why avoid putting secrets in a world-readable profile file?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Other users on the system could read them', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'Why avoid putting secrets in a world-readable profile file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Other users on the system could read them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Profile files cannot store text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'Why avoid putting secrets in a world-readable profile file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Profile files cannot store text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Environment variables are never inherited', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'Why avoid putting secrets in a world-readable profile file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Environment variables are never inherited'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why avoid putting secrets in a world-readable profile file?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxenvvars'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why avoid putting secrets in a world-readable profile file?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Other users on the system could read them', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'Why avoid putting secrets in a world-readable profile file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Other users on the system could read them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Profile files cannot store text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'Why avoid putting secrets in a world-readable profile file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Profile files cannot store text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Environment variables are never inherited', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'Why avoid putting secrets in a world-readable profile file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Environment variables are never inherited'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The export command in Bash does what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxenvvars'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The export command in Bash does what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Marks a variable for the environment of child processes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'The export command in Bash does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Marks a variable for the environment of child processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the variable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'The export command in Bash does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the variable'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mounts a disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'The export command in Bash does what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mounts a disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The export command in Bash does what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxenvvars'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The export command in Bash does what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Marks a variable for the environment of child processes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'The export command in Bash does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Marks a variable for the environment of child processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the variable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'The export command in Bash does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the variable'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mounts a disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxenvvars'
  AND q.question_title = 'The export command in Bash does what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mounts a disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'tar is commonly used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxarchives'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'tar is commonly used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Combine files into an archive', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'tar is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Combine files into an archive'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Start a system service', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'tar is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Start a system service'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Change a hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'tar is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Change a hostname'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'tar is commonly used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxarchives'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'tar is commonly used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Combine files into an archive', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'tar is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Combine files into an archive'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Start a system service', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'tar is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Start a system service'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Change a hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'tar is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Change a hostname'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why compress an archive?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxarchives'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why compress an archive?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The stored files can take less space', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why compress an archive?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The stored files can take less space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compression changes file ownership', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why compress an archive?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compression changes file ownership'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Archives cannot be copied otherwise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why compress an archive?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Archives cannot be copied otherwise'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why compress an archive?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxarchives'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why compress an archive?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The stored files can take less space', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why compress an archive?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The stored files can take less space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compression changes file ownership', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why compress an archive?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compression changes file ownership'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Archives cannot be copied otherwise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why compress an archive?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Archives cannot be copied otherwise'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'gzip is used for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxarchives'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'gzip is used for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing a file', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'gzip is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing a file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Listing processes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'gzip is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Listing processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Editing crontab entries', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'gzip is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Editing crontab entries'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'gzip is used for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxarchives'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'gzip is used for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing a file', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'gzip is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing a file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Listing processes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'gzip is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Listing processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Editing crontab entries', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'gzip is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Editing crontab entries'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why list archive contents before extracting?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxarchives'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why list archive contents before extracting?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Extraction may overwrite files or unpack unexpected paths', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why list archive contents before extracting?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Extraction may overwrite files or unpack unexpected paths'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Archives cannot be listed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why list archive contents before extracting?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Archives cannot be listed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Listing deletes the archive', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why list archive contents before extracting?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Listing deletes the archive'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why list archive contents before extracting?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxarchives'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why list archive contents before extracting?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Extraction may overwrite files or unpack unexpected paths', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why list archive contents before extracting?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Extraction may overwrite files or unpack unexpected paths'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Archives cannot be listed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why list archive contents before extracting?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Archives cannot be listed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Listing deletes the archive', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'Why list archive contents before extracting?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Listing deletes the archive'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A compressed archive should be checked for what before use?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxarchives'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A compressed archive should be checked for what before use?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'That it extracts to the expected files', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'A compressed archive should be checked for what before use?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'That it extracts to the expected files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'That it changes the kernel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'A compressed archive should be checked for what before use?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'That it changes the kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'That it assigns an IP address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'A compressed archive should be checked for what before use?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'That it assigns an IP address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A compressed archive should be checked for what before use?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxarchives'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A compressed archive should be checked for what before use?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'That it extracts to the expected files', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'A compressed archive should be checked for what before use?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'That it extracts to the expected files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'That it changes the kernel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'A compressed archive should be checked for what before use?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'That it changes the kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'That it assigns an IP address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxarchives'
  AND q.question_title = 'A compressed archive should be checked for what before use?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'That it assigns an IP address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The find command searches for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfindsearch'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The find command searches for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Files and directories that match given tests', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'The find command searches for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Files and directories that match given tests'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only running processes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'The find command searches for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only running processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only DNS records', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'The find command searches for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only DNS records'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The find command searches for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfindsearch'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The find command searches for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Files and directories that match given tests', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'The find command searches for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Files and directories that match given tests'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only running processes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'The find command searches for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only running processes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only DNS records', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'The find command searches for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only DNS records'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why limit a find search to one directory tree?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfindsearch'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why limit a find search to one directory tree?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A search from / can be slow and noisy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why limit a find search to one directory tree?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A search from / can be slow and noisy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'find cannot search a single directory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why limit a find search to one directory tree?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'find cannot search a single directory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Directory trees cannot contain files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why limit a find search to one directory tree?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Directory trees cannot contain files'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why limit a find search to one directory tree?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfindsearch'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why limit a find search to one directory tree?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A search from / can be slow and noisy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why limit a find search to one directory tree?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A search from / can be slow and noisy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'find cannot search a single directory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why limit a find search to one directory tree?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'find cannot search a single directory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Directory trees cannot contain files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why limit a find search to one directory tree?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Directory trees cannot contain files'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does locate use to find files quickly?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfindsearch'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does locate use to find files quickly?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A previously built file index', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'What does locate use to find files quickly?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A previously built file index'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A live disk format', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'What does locate use to find files quickly?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A live disk format'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'What does locate use to find files quickly?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does locate use to find files quickly?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfindsearch'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does locate use to find files quickly?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A previously built file index', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'What does locate use to find files quickly?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A previously built file index'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A live disk format', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'What does locate use to find files quickly?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A live disk format'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'What does locate use to find files quickly?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why can locate miss a newly created file?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfindsearch'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why can locate miss a newly created file?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The index may not have been updated yet', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why can locate miss a newly created file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The index may not have been updated yet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'locate deletes new files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why can locate miss a newly created file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'locate deletes new files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'New files cannot be indexed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why can locate miss a newly created file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'New files cannot be indexed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why can locate miss a newly created file?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfindsearch'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why can locate miss a newly created file?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The index may not have been updated yet', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why can locate miss a newly created file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The index may not have been updated yet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'locate deletes new files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why can locate miss a newly created file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'locate deletes new files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'New files cannot be indexed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'Why can locate miss a newly created file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'New files cannot be indexed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'find -name matches what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfindsearch'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'find -name matches what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'File names against a pattern', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'find -name matches what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'File names against a pattern'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only process IDs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'find -name matches what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only process IDs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only IP addresses', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'find -name matches what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only IP addresses'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'find -name matches what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxfindsearch'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'find -name matches what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'File names against a pattern', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'find -name matches what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'File names against a pattern'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only process IDs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'find -name matches what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only process IDs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only IP addresses', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxfindsearch'
  AND q.question_title = 'find -name matches what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only IP addresses'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Linux text editor is used to change what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxeditors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Linux text editor is used to change what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Configuration and other text files', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'A Linux text editor is used to change what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Configuration and other text files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The CPU microcode only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'A Linux text editor is used to change what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The CPU microcode only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network cable labels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'A Linux text editor is used to change what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network cable labels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A Linux text editor is used to change what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxeditors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A Linux text editor is used to change what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Configuration and other text files', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'A Linux text editor is used to change what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Configuration and other text files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The CPU microcode only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'A Linux text editor is used to change what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The CPU microcode only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network cable labels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'A Linux text editor is used to change what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network cable labels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep a backup before editing a critical config file?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxeditors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep a backup before editing a critical config file?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A mistaken edit can stop a service', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why keep a backup before editing a critical config file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A mistaken edit can stop a service'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Editors cannot save files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why keep a backup before editing a critical config file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Editors cannot save files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Backups change file permissions automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why keep a backup before editing a critical config file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Backups change file permissions automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep a backup before editing a critical config file?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxeditors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep a backup before editing a critical config file?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A mistaken edit can stop a service', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why keep a backup before editing a critical config file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A mistaken edit can stop a service'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Editors cannot save files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why keep a backup before editing a critical config file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Editors cannot save files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Backups change file permissions automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why keep a backup before editing a critical config file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Backups change file permissions automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'In vi or vim, what does insert mode allow?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxeditors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'In vi or vim, what does insert mode allow?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Typing new text into the file', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'In vi or vim, what does insert mode allow?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Typing new text into the file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formatting the disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'In vi or vim, what does insert mode allow?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formatting the disk'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Starting cron jobs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'In vi or vim, what does insert mode allow?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Starting cron jobs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'In vi or vim, what does insert mode allow?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxeditors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'In vi or vim, what does insert mode allow?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Typing new text into the file', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'In vi or vim, what does insert mode allow?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Typing new text into the file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formatting the disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'In vi or vim, what does insert mode allow?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formatting the disk'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Starting cron jobs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'In vi or vim, what does insert mode allow?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Starting cron jobs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why use a pager such as less to read a file?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxeditors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why use a pager such as less to read a file?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Long files can be viewed without editing them', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why use a pager such as less to read a file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Long files can be viewed without editing them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Pagers rewrite the file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why use a pager such as less to read a file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Pagers rewrite the file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'less deletes configuration', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why use a pager such as less to read a file?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'less deletes configuration'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why use a pager such as less to read a file?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxeditors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why use a pager such as less to read a file?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Long files can be viewed without editing them', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why use a pager such as less to read a file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Long files can be viewed without editing them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Pagers rewrite the file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why use a pager such as less to read a file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Pagers rewrite the file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'less deletes configuration', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Why use a pager such as less to read a file?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'less deletes configuration'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Saving a file in an editor writes what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxeditors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Saving a file in an editor writes what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The edited text back to storage', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Saving a file in an editor writes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The edited text back to storage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new kernel image always', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Saving a file in an editor writes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new kernel image always'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A DNS zone', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Saving a file in an editor writes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A DNS zone'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Saving a file in an editor writes what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxeditors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Saving a file in an editor writes what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The edited text back to storage', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Saving a file in an editor writes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The edited text back to storage'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new kernel image always', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Saving a file in an editor writes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new kernel image always'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A DNS zone', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxeditors'
  AND q.question_title = 'Saving a file in an editor writes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A DNS zone'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Linux system monitoring watches what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsysmonitoring'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Linux system monitoring watches what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CPU, memory, disk, and process activity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Linux system monitoring watches what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CPU, memory, disk, and process activity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only desktop icons', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Linux system monitoring watches what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only desktop icons'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only package descriptions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Linux system monitoring watches what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only package descriptions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Linux system monitoring watches what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsysmonitoring'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Linux system monitoring watches what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CPU, memory, disk, and process activity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Linux system monitoring watches what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CPU, memory, disk, and process activity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only desktop icons', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Linux system monitoring watches what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only desktop icons'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only package descriptions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Linux system monitoring watches what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only package descriptions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the uptime command show?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsysmonitoring'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the uptime command show?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How long the system has been running and recent load', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'What does the uptime command show?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How long the system has been running and recent load'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The list of installed packages', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'What does the uptime command show?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The list of installed packages'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The SSH host key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'What does the uptime command show?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The SSH host key'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the uptime command show?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsysmonitoring'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the uptime command show?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How long the system has been running and recent load', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'What does the uptime command show?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How long the system has been running and recent load'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The list of installed packages', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'What does the uptime command show?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The list of installed packages'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The SSH host key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'What does the uptime command show?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The SSH host key'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why watch free memory and swap together?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsysmonitoring'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why watch free memory and swap together?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Heavy swapping can mean memory pressure', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Why watch free memory and swap together?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Heavy swapping can mean memory pressure'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Swap usage never relates to memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Why watch free memory and swap together?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Swap usage never relates to memory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Monitoring cannot see memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Why watch free memory and swap together?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Monitoring cannot see memory'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why watch free memory and swap together?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsysmonitoring'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why watch free memory and swap together?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Heavy swapping can mean memory pressure', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Why watch free memory and swap together?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Heavy swapping can mean memory pressure'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Swap usage never relates to memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Why watch free memory and swap together?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Swap usage never relates to memory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Monitoring cannot see memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'Why watch free memory and swap together?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Monitoring cannot see memory'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'top or a similar tool refreshes what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsysmonitoring'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'top or a similar tool refreshes what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A live view of processes and resource use', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'top or a similar tool refreshes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A live view of processes and resource use'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The bootloader configuration', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'top or a similar tool refreshes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The bootloader configuration'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The hostname only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'top or a similar tool refreshes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The hostname only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'top or a similar tool refreshes what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsysmonitoring'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'top or a similar tool refreshes what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A live view of processes and resource use', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'top or a similar tool refreshes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A live view of processes and resource use'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The bootloader configuration', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'top or a similar tool refreshes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The bootloader configuration'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The hostname only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'top or a similar tool refreshes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The hostname only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A sudden rise in disk use should prompt an administrator to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsysmonitoring'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A sudden rise in disk use should prompt an administrator to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Find which files or logs are growing', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'A sudden rise in disk use should prompt an administrator to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Find which files or logs are growing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete /etc immediately', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'A sudden rise in disk use should prompt an administrator to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete /etc immediately'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable all logging', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'A sudden rise in disk use should prompt an administrator to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable all logging'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A sudden rise in disk use should prompt an administrator to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxsysmonitoring'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A sudden rise in disk use should prompt an administrator to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Find which files or logs are growing', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'A sudden rise in disk use should prompt an administrator to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Find which files or logs are growing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete /etc immediately', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'A sudden rise in disk use should prompt an administrator to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete /etc immediately'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable all logging', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxsysmonitoring'
  AND q.question_title = 'A sudden rise in disk use should prompt an administrator to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable all logging'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A kernel module is what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxkernelmodules'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A kernel module is what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Code that can be loaded into the running kernel', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'A kernel module is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Code that can be loaded into the running kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user password file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'A kernel module is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user password file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shell alias', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'A kernel module is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shell alias'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A kernel module is what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxkernelmodules'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A kernel module is what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Code that can be loaded into the running kernel', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'A kernel module is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Code that can be loaded into the running kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user password file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'A kernel module is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user password file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shell alias', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'A kernel module is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shell alias'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why load a module instead of building every driver into the kernel?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxkernelmodules'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why load a module instead of building every driver into the kernel?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hardware support can be added when needed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why load a module instead of building every driver into the kernel?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hardware support can be added when needed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Modules replace the kernel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why load a module instead of building every driver into the kernel?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Modules replace the kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux cannot use drivers otherwise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why load a module instead of building every driver into the kernel?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux cannot use drivers otherwise'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why load a module instead of building every driver into the kernel?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxkernelmodules'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why load a module instead of building every driver into the kernel?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hardware support can be added when needed', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why load a module instead of building every driver into the kernel?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hardware support can be added when needed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Modules replace the kernel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why load a module instead of building every driver into the kernel?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Modules replace the kernel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux cannot use drivers otherwise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why load a module instead of building every driver into the kernel?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux cannot use drivers otherwise'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'lsmod lists what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxkernelmodules'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'lsmod lists what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Currently loaded kernel modules', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'lsmod lists what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Currently loaded kernel modules'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only user accounts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'lsmod lists what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only user accounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only mounted ISO names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'lsmod lists what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only mounted ISO names'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'lsmod lists what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxkernelmodules'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'lsmod lists what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Currently loaded kernel modules', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'lsmod lists what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Currently loaded kernel modules'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only user accounts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'lsmod lists what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only user accounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only mounted ISO names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'lsmod lists what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only mounted ISO names'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check module dependencies before unloading one?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxkernelmodules'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check module dependencies before unloading one?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Another loaded module may still need it', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why check module dependencies before unloading one?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Another loaded module may still need it'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Modules cannot depend on each other', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why check module dependencies before unloading one?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Modules cannot depend on each other'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unloading always reboots the machine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why check module dependencies before unloading one?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unloading always reboots the machine'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check module dependencies before unloading one?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxkernelmodules'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check module dependencies before unloading one?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Another loaded module may still need it', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why check module dependencies before unloading one?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Another loaded module may still need it'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Modules cannot depend on each other', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why check module dependencies before unloading one?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Modules cannot depend on each other'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unloading always reboots the machine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'Why check module dependencies before unloading one?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unloading always reboots the machine'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'modprobe is commonly used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxkernelmodules'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'modprobe is commonly used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Load a module and its dependencies', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'modprobe is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Load a module and its dependencies'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit a crontab', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'modprobe is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit a crontab'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create a home directory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'modprobe is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create a home directory'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'modprobe is commonly used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxkernelmodules'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'modprobe is commonly used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Load a module and its dependencies', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'modprobe is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Load a module and its dependencies'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit a crontab', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'modprobe is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit a crontab'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create a home directory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxkernelmodules'
  AND q.question_title = 'modprobe is commonly used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create a home directory'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Swap space is used for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxswapmemory'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Swap space is used for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Holding memory pages when RAM is under pressure', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Swap space is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Holding memory pages when RAM is under pressure'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Storing the hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Swap space is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Storing the hostname'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replacing the package manager', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Swap space is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replacing the package manager'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Swap space is used for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxswapmemory'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Swap space is used for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Holding memory pages when RAM is under pressure', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Swap space is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Holding memory pages when RAM is under pressure'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Storing the hostname', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Swap space is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Storing the hostname'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Replacing the package manager', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Swap space is used for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Replacing the package manager'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why can heavy swap use slow a system?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxswapmemory'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why can heavy swap use slow a system?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk access is slower than RAM', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why can heavy swap use slow a system?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk access is slower than RAM'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Swap increases CPU clock speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why can heavy swap use slow a system?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Swap increases CPU clock speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Swap disables all processes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why can heavy swap use slow a system?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Swap disables all processes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why can heavy swap use slow a system?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxswapmemory'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why can heavy swap use slow a system?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk access is slower than RAM', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why can heavy swap use slow a system?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk access is slower than RAM'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Swap increases CPU clock speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why can heavy swap use slow a system?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Swap increases CPU clock speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Swap disables all processes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why can heavy swap use slow a system?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Swap disables all processes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'free -h reports what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxswapmemory'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'free -h reports what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Memory and swap usage in readable units', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'free -h reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Memory and swap usage in readable units'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only open files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'free -h reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only open files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only cron schedules', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'free -h reports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only cron schedules'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'free -h reports what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxswapmemory'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'free -h reports what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Memory and swap usage in readable units', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'free -h reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Memory and swap usage in readable units'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only open files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'free -h reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only open files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only cron schedules', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'free -h reports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only cron schedules'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why size swap with the workload in mind?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxswapmemory'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why size swap with the workload in mind?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Too little swap can lead to out-of-memory kills', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why size swap with the workload in mind?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Too little swap can lead to out-of-memory kills'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Swap size never matters', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why size swap with the workload in mind?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Swap size never matters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux cannot use swap', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why size swap with the workload in mind?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux cannot use swap'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why size swap with the workload in mind?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxswapmemory'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why size swap with the workload in mind?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Too little swap can lead to out-of-memory kills', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why size swap with the workload in mind?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Too little swap can lead to out-of-memory kills'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Swap size never matters', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why size swap with the workload in mind?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Swap size never matters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux cannot use swap', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'Why size swap with the workload in mind?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux cannot use swap'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The OOM killer may act when what happens?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxswapmemory'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The OOM killer may act when what happens?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The system cannot satisfy a memory allocation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'The OOM killer may act when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The system cannot satisfy a memory allocation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user lists a directory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'The OOM killer may act when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user lists a directory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A package index is refreshed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'The OOM killer may act when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A package index is refreshed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The OOM killer may act when what happens?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxswapmemory'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The OOM killer may act when what happens?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The system cannot satisfy a memory allocation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'The OOM killer may act when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The system cannot satisfy a memory allocation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user lists a directory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'The OOM killer may act when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user lists a directory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A package index is refreshed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxswapmemory'
  AND q.question_title = 'The OOM killer may act when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A package index is refreshed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The hostname identifies what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxhostnametime'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The hostname identifies what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The system on a network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'The hostname identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The system on a network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single file permission', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'The hostname identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single file permission'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A cron schedule', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'The hostname identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A cron schedule'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The hostname identifies what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxhostnametime'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The hostname identifies what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The system on a network', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'The hostname identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The system on a network'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single file permission', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'The hostname identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single file permission'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A cron schedule', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'The hostname identifies what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A cron schedule'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep system time accurate?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxhostnametime'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep system time accurate?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Logs, certificates, and scheduled jobs depend on the clock', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why keep system time accurate?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Logs, certificates, and scheduled jobs depend on the clock'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Time only affects the desktop wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why keep system time accurate?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Time only affects the desktop wallpaper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux ignores the clock', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why keep system time accurate?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux ignores the clock'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep system time accurate?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxhostnametime'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep system time accurate?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Logs, certificates, and scheduled jobs depend on the clock', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why keep system time accurate?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Logs, certificates, and scheduled jobs depend on the clock'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Time only affects the desktop wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why keep system time accurate?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Time only affects the desktop wallpaper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux ignores the clock', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why keep system time accurate?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux ignores the clock'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'timedatectl can show what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxhostnametime'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'timedatectl can show what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Local time, time zone, and clock synchronization status', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'timedatectl can show what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Local time, time zone, and clock synchronization status'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only disk partitions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'timedatectl can show what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only disk partitions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only package versions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'timedatectl can show what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only package versions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'timedatectl can show what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxhostnametime'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'timedatectl can show what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Local time, time zone, and clock synchronization status', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'timedatectl can show what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Local time, time zone, and clock synchronization status'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only disk partitions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'timedatectl can show what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only disk partitions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only package versions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'timedatectl can show what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only package versions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why set the correct time zone?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxhostnametime'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why set the correct time zone?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Displayed local time and some schedules depend on it', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why set the correct time zone?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Displayed local time and some schedules depend on it'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Time zones change file ownership', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why set the correct time zone?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Time zones change file ownership'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux has no time zone setting', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why set the correct time zone?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux has no time zone setting'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why set the correct time zone?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxhostnametime'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why set the correct time zone?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Displayed local time and some schedules depend on it', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why set the correct time zone?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Displayed local time and some schedules depend on it'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Time zones change file ownership', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why set the correct time zone?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Time zones change file ownership'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Linux has no time zone setting', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'Why set the correct time zone?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Linux has no time zone setting'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'hostnamectl is used to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxhostnametime'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'hostnamectl is used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'View or change the system hostname', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'hostnamectl is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'View or change the system hostname'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compress archives', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'hostnamectl is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compress archives'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'List kernel modules', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'hostnamectl is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'List kernel modules'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'hostnamectl is used to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxhostnametime'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'hostnamectl is used to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'View or change the system hostname', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'hostnamectl is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'View or change the system hostname'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compress archives', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'hostnamectl is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compress archives'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'List kernel modules', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxhostnametime'
  AND q.question_title = 'hostnamectl is used to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'List kernel modules'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Linux troubleshooting starts by doing what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtroubleshoot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Linux troubleshooting starts by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Confirming the symptom and gathering facts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Linux troubleshooting starts by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Confirming the symptom and gathering facts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reinstalling the operating system immediately', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Linux troubleshooting starts by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reinstalling the operating system immediately'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting all logs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Linux troubleshooting starts by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting all logs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Linux troubleshooting starts by doing what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtroubleshoot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Linux troubleshooting starts by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Confirming the symptom and gathering facts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Linux troubleshooting starts by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Confirming the symptom and gathering facts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reinstalling the operating system immediately', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Linux troubleshooting starts by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reinstalling the operating system immediately'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting all logs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Linux troubleshooting starts by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting all logs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check disk space when a service will not write files?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtroubleshoot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check disk space when a service will not write files?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A full file system can cause write failures', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why check disk space when a service will not write files?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A full file system can cause write failures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk space never affects services', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why check disk space when a service will not write files?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk space never affects services'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Services cannot write files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why check disk space when a service will not write files?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Services cannot write files'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why check disk space when a service will not write files?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtroubleshoot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why check disk space when a service will not write files?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A full file system can cause write failures', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why check disk space when a service will not write files?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A full file system can cause write failures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk space never affects services', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why check disk space when a service will not write files?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk space never affects services'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Services cannot write files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why check disk space when a service will not write files?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Services cannot write files'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What should be compared after a configuration change?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtroubleshoot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What should be compared after a configuration change?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The new behavior against the previous known-good state', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'What should be compared after a configuration change?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The new behavior against the previous known-good state'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the desktop theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'What should be compared after a configuration change?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the desktop theme'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the hostname length', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'What should be compared after a configuration change?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the hostname length'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What should be compared after a configuration change?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtroubleshoot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What should be compared after a configuration change?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The new behavior against the previous known-good state', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'What should be compared after a configuration change?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The new behavior against the previous known-good state'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the desktop theme', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'What should be compared after a configuration change?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the desktop theme'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the hostname length', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'What should be compared after a configuration change?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the hostname length'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why reproduce a problem with one change at a time?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtroubleshoot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why reproduce a problem with one change at a time?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The failing step is easier to identify', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why reproduce a problem with one change at a time?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The failing step is easier to identify'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Multiple changes always fix the issue faster', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why reproduce a problem with one change at a time?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Multiple changes always fix the issue faster'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reproduction is unused on Linux', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why reproduce a problem with one change at a time?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reproduction is unused on Linux'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why reproduce a problem with one change at a time?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtroubleshoot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why reproduce a problem with one change at a time?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The failing step is easier to identify', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why reproduce a problem with one change at a time?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The failing step is easier to identify'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Multiple changes always fix the issue faster', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why reproduce a problem with one change at a time?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Multiple changes always fix the issue faster'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reproduction is unused on Linux', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'Why reproduce a problem with one change at a time?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reproduction is unused on Linux'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A useful troubleshooting note records what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtroubleshoot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A useful troubleshooting note records what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The symptom, checks performed, and the result', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'A useful troubleshooting note records what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The symptom, checks performed, and the result'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only unrelated passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'A useful troubleshooting note records what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only unrelated passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the office address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'A useful troubleshooting note records what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the office address'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A useful troubleshooting note records what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'linux'
WHERE co.course_name = 'linuxtroubleshoot'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A useful troubleshooting note records what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The symptom, checks performed, and the result', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'A useful troubleshooting note records what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The symptom, checks performed, and the result'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only unrelated passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'A useful troubleshooting note records what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only unrelated passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the office address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'linuxtroubleshoot'
  AND q.question_title = 'A useful troubleshooting note records what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the office address'
);

UPDATE course
SET trending = 1
WHERE course_name IN ('linuxadmin', 'shellscripting', 'linuxfilesystem', 'linuxpermissions', 'linuxprocesses');

