-- Non-destructive: add practice (real_or_test = 0) questions when only graded rows exist.
-- Safe to run multiple times.

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, status)
SELECT q.question_title, q.course_id, q.category_id, q.level, 0, q.status
FROM questions q
WHERE q.status = 1
  AND q.real_or_test = 1
  AND NOT EXISTS (
    SELECT 1 FROM questions p
    WHERE p.course_id = q.course_id
      AND p.level = q.level
      AND p.question_title = q.question_title
      AND p.real_or_test = 0
      AND p.status = 1
  );

-- Copy options for newly inserted practice questions from their graded twin.
INSERT INTO options (option_title, question_id, is_answer, status)
SELECT o.option_title, p.id, o.is_answer, o.status
FROM questions g
INNER JOIN questions p
  ON p.course_id = g.course_id
  AND p.level = g.level
  AND p.question_title = g.question_title
  AND p.real_or_test = 0
  AND g.real_or_test = 1
INNER JOIN options o ON o.question_id = g.id AND o.status = 1
WHERE p.status = 1
  AND NOT EXISTS (
    SELECT 1 FROM options o2 WHERE o2.question_id = p.id LIMIT 1
  );