CREATE DATABASE IF NOT EXISTS course2quiz;
USE course2quiz;

CREATE TABLE IF NOT EXISTS status (
  id INT PRIMARY KEY,
  status_name VARCHAR(50) NOT NULL
);

INSERT IGNORE INTO status (id, status_name) VALUES
(1, 'Active'), (2, 'Pending'), (3, 'Blocked'), (4, 'Published'),
(5, 'Pending Payment'), (6, 'Failed');

CREATE TABLE IF NOT EXISTS user (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100),
  email VARCHAR(100),
  password VARCHAR(255),
  rolename VARCHAR(50),
  resetCode VARCHAR(255) NULL,
  facebookOAuth TEXT NULL,
  googleOAuth TEXT NULL,
  is_online TINYINT DEFAULT 0,
  created VARCHAR(50),
  updated VARCHAR(50),
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS userDetail (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  phone_number VARCHAR(50) NULL,
  setting TEXT NULL
);

CREATE TABLE IF NOT EXISTS category (
  id INT AUTO_INCREMENT PRIMARY KEY,
  category_title VARCHAR(255),
  category_name VARCHAR(255),
  parent_id INT DEFAULT 0,
  created VARCHAR(50),
  updated VARCHAR(50) NULL,
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS course (
  id INT AUTO_INCREMENT PRIMARY KEY,
  course_title VARCHAR(255),
  course_name VARCHAR(255),
  category_id INT,
  image_link TEXT NULL,
  is_google_autoload TINYINT DEFAULT 0,
  created VARCHAR(50),
  updated VARCHAR(50) NULL,
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS questions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  question_title TEXT,
  course_id INT,
  category_id INT,
  level VARCHAR(50),
  real_or_test TINYINT DEFAULT 1,
  created VARCHAR(50) NULL,
  updated VARCHAR(50) NULL,
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS options (
  id INT AUTO_INCREMENT PRIMARY KEY,
  option_title TEXT,
  question_id INT,
  is_answer TINYINT DEFAULT 0,
  created VARCHAR(50) NULL,
  updated VARCHAR(50) NULL,
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS quiz (
  id INT AUTO_INCREMENT PRIMARY KEY,
  quiz_session_id VARCHAR(255),
  quiz_title VARCHAR(255),
  quiz_name VARCHAR(255),
  user_id INT,
  course_id INT,
  jsonData TEXT,
  no_of_questions_attempted INT NULL,
  time_started VARCHAR(50) NULL,
  time_ended VARCHAR(50) NULL,
  created VARCHAR(50),
  updated VARCHAR(50),
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS user_answers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  quiz_session_id VARCHAR(255),
  user_id INT,
  question_id INT,
  option_id INT,
  is_correct TINYINT,
  question_json TEXT,
  answer_json TEXT,
  created VARCHAR(50),
  updated VARCHAR(50),
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS user_course (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  course_id INT,
  created VARCHAR(50),
  updated VARCHAR(50),
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS subscription_plans (
  id INT AUTO_INCREMENT PRIMARY KEY,
  plan_title VARCHAR(255),
  plan_price DECIMAL(10,2),
  json TEXT NULL,
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS subscription (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  plan_id INT,
  valid_upto DATE,
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS payment (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  amount DECIMAL(10,2),
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS setting (
  id INT AUTO_INCREMENT PRIMARY KEY,
  setting_type VARCHAR(100),
  setting_name VARCHAR(100),
  json_data TEXT
);

CREATE TABLE IF NOT EXISTS course_chapters (
  id INT AUTO_INCREMENT PRIMARY KEY,
  course_id INT,
  chapter_title VARCHAR(255),
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS course_videos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  course_id INT,
  video_title VARCHAR(255),
  status INT DEFAULT 1
);

CREATE TABLE IF NOT EXISTS feedback_rating (
  id INT AUTO_INCREMENT PRIMARY KEY,
  course_id INT,
  user_id INT,
  rating INT,
  comment TEXT
);

INSERT IGNORE INTO user (id, username, email, password, rolename, created, updated, status) VALUES
(1, 'demo@example.com', 'demo@example.com', MD5('password123'), 'customer', '01-01-2026', '01-01-2026', 1),
(2, 'admin@example.com', 'admin@example.com', MD5('admin123'), 'admin', '01-01-2026', '01-01-2026', 1);

INSERT INTO userDetail (user_id, first_name, last_name, setting) VALUES
(1, 'Demo', 'User', '{"notification":0,"mobNotification":0,"userQuizPublic":0,"deactivateAccount":0}'),
(2, 'Admin', 'User', '{"notification":0,"mobNotification":0,"userQuizPublic":0,"deactivateAccount":0}');

INSERT INTO category (category_title, category_name, parent_id, created, status) VALUES
('Linux Administration', 'linux', 0, '01-01-2026', 1);

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status) VALUES
('Linux Admin Basics', 'linuxadmin', 1, 'assets/img/course/linuxadmin_thumb.png', '01-01-2026', '01-01-2026', 1);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status) VALUES
('What command lists directory contents?', 1, 1, 'easy', 0, '01-01-2026', '01-01-2026', 1),
('Which user is the superuser on Linux?', 1, 1, 'easy', 0, '01-01-2026', '01-01-2026', 1),
('What command lists directory contents?', 1, 1, 'easy', 1, '01-01-2026', '01-01-2026', 1),
('Which user is the superuser on Linux?', 1, 1, 'easy', 1, '01-01-2026', '01-01-2026', 1);

INSERT INTO options (option_title, question_id, is_answer, status) VALUES
('ls', 1, 1, 1), ('dir', 1, 0, 1), ('list', 1, 0, 1),
('root', 2, 1, 1), ('admin', 2, 0, 1), ('guest', 2, 0, 1),
('ls', 3, 1, 1), ('dir', 3, 0, 1), ('list', 3, 0, 1),
('root', 4, 1, 1), ('admin', 4, 0, 1), ('guest', 4, 0, 1);

INSERT INTO setting (setting_type, setting_name, json_data) VALUES
('quiz_time', 'default', '{"quiz_time":"10:00","totalInSeconds":600}');

INSERT INTO subscription_plans (plan_title, plan_price, json, status) VALUES
('Basic Plan', 9.99, '{"monthly":"9.99","currency":"USD","features":["10 Real Quiz","Unlimited Test Quiz","Preparation Notes","Video Notes"]}', 1);