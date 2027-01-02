-- Add Artificial Intelligence catalog courses, quiz rows, and trending flags.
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
SELECT 'Neural Network Basics', 'neuralnetworkbasics', c.id, 'assets/img/course/neuralnetworkbasics_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'neuralnetworkbasics');

UPDATE course
SET image_link = 'assets/img/course/neuralnetworkbasics_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'neuralnetworkbasics'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/neuralnetworkbasics_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Deep Learning Fundamentals', 'deeplearningfundamentals', c.id, 'assets/img/course/deeplearningfundamentals_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'deeplearningfundamentals');

UPDATE course
SET image_link = 'assets/img/course/deeplearningfundamentals_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'deeplearningfundamentals'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/deeplearningfundamentals_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Generative AI Intro', 'generativeaiintro', c.id, 'assets/img/course/generativeaiintro_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'generativeaiintro');

UPDATE course
SET image_link = 'assets/img/course/generativeaiintro_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'generativeaiintro'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/generativeaiintro_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Prompt Engineering', 'promptengineering', c.id, 'assets/img/course/promptengineering_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'promptengineering');

UPDATE course
SET image_link = 'assets/img/course/promptengineering_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'promptengineering'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/promptengineering_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Computer Vision Basics', 'computervisionbasics', c.id, 'assets/img/course/computervisionbasics_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'computervisionbasics');

UPDATE course
SET image_link = 'assets/img/course/computervisionbasics_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'computervisionbasics'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/computervisionbasics_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Natural Language Processing', 'nlpbasics', c.id, 'assets/img/course/nlpbasics_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'nlpbasics');

UPDATE course
SET image_link = 'assets/img/course/nlpbasics_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'nlpbasics'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/nlpbasics_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Supervised Learning Methods', 'supervisedlearning', c.id, 'assets/img/course/supervisedlearning_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'supervisedlearning');

UPDATE course
SET image_link = 'assets/img/course/supervisedlearning_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'supervisedlearning'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/supervisedlearning_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Unsupervised Learning Methods', 'unsupervisedlearning', c.id, 'assets/img/course/unsupervisedlearning_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'unsupervisedlearning');

UPDATE course
SET image_link = 'assets/img/course/unsupervisedlearning_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'unsupervisedlearning'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/unsupervisedlearning_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Reinforcement Learning', 'reinforcementlearning', c.id, 'assets/img/course/reinforcementlearning_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'reinforcementlearning');

UPDATE course
SET image_link = 'assets/img/course/reinforcementlearning_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'reinforcementlearning'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/reinforcementlearning_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Model Evaluation Metrics', 'modelevaluation', c.id, 'assets/img/course/modelevaluation_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'modelevaluation');

UPDATE course
SET image_link = 'assets/img/course/modelevaluation_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'modelevaluation'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/modelevaluation_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Feature Engineering', 'featureengineering', c.id, 'assets/img/course/featureengineering_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'featureengineering');

UPDATE course
SET image_link = 'assets/img/course/featureengineering_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'featureengineering'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/featureengineering_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Decision Trees and Forests', 'decisiontrees', c.id, 'assets/img/course/decisiontrees_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'decisiontrees');

UPDATE course
SET image_link = 'assets/img/course/decisiontrees_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'decisiontrees'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/decisiontrees_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Recommendation Systems', 'recommendationsystems', c.id, 'assets/img/course/recommendationsystems_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'recommendationsystems');

UPDATE course
SET image_link = 'assets/img/course/recommendationsystems_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'recommendationsystems'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/recommendationsystems_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Speech Recognition Basics', 'speechrecognition', c.id, 'assets/img/course/speechrecognition_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'speechrecognition');

UPDATE course
SET image_link = 'assets/img/course/speechrecognition_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'speechrecognition'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/speechrecognition_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'AI Ethics and Bias', 'aiethicsbias', c.id, 'assets/img/course/aiethicsbias_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'aiethicsbias');

UPDATE course
SET image_link = 'assets/img/course/aiethicsbias_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'aiethicsbias'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/aiethicsbias_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Large Language Models', 'largelanguagemodels', c.id, 'assets/img/course/largelanguagemodels_thumb.png', '01-01-2026', '01-01-2026', 1, 1
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'largelanguagemodels');

UPDATE course
SET image_link = 'assets/img/course/largelanguagemodels_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'largelanguagemodels'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/largelanguagemodels_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Retrieval Augmented Generation', 'ragfundamentals', c.id, 'assets/img/course/ragfundamentals_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'ragfundamentals');

UPDATE course
SET image_link = 'assets/img/course/ragfundamentals_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'ragfundamentals'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/ragfundamentals_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'MLOps Basics', 'mlopsbasics', c.id, 'assets/img/course/mlopsbasics_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'mlopsbasics');

UPDATE course
SET image_link = 'assets/img/course/mlopsbasics_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'mlopsbasics'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/mlopsbasics_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Time Series Forecasting', 'timeseriesforecasting', c.id, 'assets/img/course/timeseriesforecasting_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'timeseriesforecasting');

UPDATE course
SET image_link = 'assets/img/course/timeseriesforecasting_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'timeseriesforecasting'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/timeseriesforecasting_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Clustering Methods', 'clusteringmethods', c.id, 'assets/img/course/clusteringmethods_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'clusteringmethods');

UPDATE course
SET image_link = 'assets/img/course/clusteringmethods_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'clusteringmethods'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/clusteringmethods_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Dimensionality Reduction', 'dimensionalityreduction', c.id, 'assets/img/course/dimensionalityreduction_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'dimensionalityreduction');

UPDATE course
SET image_link = 'assets/img/course/dimensionalityreduction_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'dimensionalityreduction'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/dimensionalityreduction_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Transfer Learning', 'transferlearning', c.id, 'assets/img/course/transferlearning_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'transferlearning');

UPDATE course
SET image_link = 'assets/img/course/transferlearning_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'transferlearning'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/transferlearning_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'AI Chatbot Design', 'aichatbotdesign', c.id, 'assets/img/course/aichatbotdesign_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'aichatbotdesign');

UPDATE course
SET image_link = 'assets/img/course/aichatbotdesign_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'aichatbotdesign'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/aichatbotdesign_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Object Detection', 'objectdetection', c.id, 'assets/img/course/objectdetection_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'objectdetection');

UPDATE course
SET image_link = 'assets/img/course/objectdetection_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'objectdetection'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/objectdetection_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Embeddings and Vectors', 'embeddingsvectors', c.id, 'assets/img/course/embeddingsvectors_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'embeddingsvectors');

UPDATE course
SET image_link = 'assets/img/course/embeddingsvectors_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'embeddingsvectors'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/embeddingsvectors_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'AI Search Ranking', 'aisearchranking', c.id, 'assets/img/course/aisearchranking_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'aisearchranking');

UPDATE course
SET image_link = 'assets/img/course/aisearchranking_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'aisearchranking'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/aisearchranking_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Responsible AI Deployment', 'responsibleai', c.id, 'assets/img/course/responsibleai_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'responsibleai');

UPDATE course
SET image_link = 'assets/img/course/responsibleai_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'responsibleai'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/responsibleai_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'Fine-Tuning Models', 'finetuningmodels', c.id, 'assets/img/course/finetuningmodels_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'finetuningmodels');

UPDATE course
SET image_link = 'assets/img/course/finetuningmodels_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'finetuningmodels'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/finetuningmodels_thumb.png');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)
SELECT 'AI Agents and Tools', 'aiagentstools', c.id, 'assets/img/course/aiagentstools_thumb.png', '01-01-2026', '01-01-2026', 1, 0
FROM category c WHERE c.category_name = 'ai'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'aiagentstools');

UPDATE course
SET image_link = 'assets/img/course/aiagentstools_thumb.png', status = 1, updated = '01-01-2026'
WHERE course_name = 'aiagentstools'
  AND (image_link IS NULL OR image_link = '' OR image_link <> 'assets/img/course/aiagentstools_thumb.png');

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a neural network layer transform?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'neuralnetworkbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a neural network layer transform?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Input values into new activations', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does a neural network layer transform?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Input values into new activations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A SQL table into a spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does a neural network layer transform?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A SQL table into a spreadsheet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A password into a username', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does a neural network layer transform?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A password into a username'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a neural network layer transform?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'neuralnetworkbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a neural network layer transform?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Input values into new activations', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does a neural network layer transform?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Input values into new activations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A SQL table into a spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does a neural network layer transform?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A SQL table into a spreadsheet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A password into a username', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does a neural network layer transform?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A password into a username'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a weight in a neural network?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'neuralnetworkbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a weight in a neural network?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A learned number that scales an input', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What is a weight in a neural network?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A learned number that scales an input'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The physical size of a GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What is a weight in a neural network?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The physical size of a GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A file compression ratio', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What is a weight in a neural network?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A file compression ratio'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a weight in a neural network?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'neuralnetworkbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a weight in a neural network?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A learned number that scales an input', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What is a weight in a neural network?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A learned number that scales an input'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The physical size of a GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What is a weight in a neural network?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The physical size of a GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A file compression ratio', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What is a weight in a neural network?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A file compression ratio'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does an activation function add?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'neuralnetworkbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does an activation function add?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Non-linearity so the network can learn complex patterns', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does an activation function add?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Non-linearity so the network can learn complex patterns'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A database index', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does an activation function add?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A database index'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does an activation function add?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network cable'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does an activation function add?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'neuralnetworkbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does an activation function add?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Non-linearity so the network can learn complex patterns', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does an activation function add?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Non-linearity so the network can learn complex patterns'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A database index', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does an activation function add?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A database index'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'What does an activation function add?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network cable'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Backpropagation is used to do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'neuralnetworkbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Backpropagation is used to do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Update weights from the prediction error', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'Backpropagation is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Update weights from the prediction error'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete the training set', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'Backpropagation is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete the training set'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Print the model as a poster', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'Backpropagation is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Print the model as a poster'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Backpropagation is used to do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'neuralnetworkbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Backpropagation is used to do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Update weights from the prediction error', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'Backpropagation is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Update weights from the prediction error'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete the training set', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'Backpropagation is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete the training set'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Print the model as a poster', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'Backpropagation is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Print the model as a poster'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A hidden layer sits between which two parts?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'neuralnetworkbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A hidden layer sits between which two parts?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The input and output layers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'A hidden layer sits between which two parts?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The input and output layers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Two hard drives', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'A hidden layer sits between which two parts?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Two hard drives'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Two web browsers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'A hidden layer sits between which two parts?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Two web browsers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A hidden layer sits between which two parts?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'neuralnetworkbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A hidden layer sits between which two parts?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The input and output layers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'A hidden layer sits between which two parts?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The input and output layers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Two hard drives', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'A hidden layer sits between which two parts?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Two hard drives'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Two web browsers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'neuralnetworkbasics'
  AND q.question_title = 'A hidden layer sits between which two parts?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Two web browsers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Deep learning models usually have what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'deeplearningfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Deep learning models usually have what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Many stacked neural layers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Deep learning models usually have what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Many stacked neural layers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only one handwritten rule', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Deep learning models usually have what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only one handwritten rule'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'No numeric parameters', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Deep learning models usually have what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'No numeric parameters'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Deep learning models usually have what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'deeplearningfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Deep learning models usually have what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Many stacked neural layers', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Deep learning models usually have what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Many stacked neural layers'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only one handwritten rule', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Deep learning models usually have what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only one handwritten rule'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'No numeric parameters', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Deep learning models usually have what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'No numeric parameters'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do deep models often need large datasets?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'deeplearningfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do deep models often need large datasets?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They have many parameters to fit', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Why do deep models often need large datasets?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They have many parameters to fit'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They cannot read small files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Why do deep models often need large datasets?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They cannot read small files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They only run on paper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Why do deep models often need large datasets?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They only run on paper'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do deep models often need large datasets?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'deeplearningfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do deep models often need large datasets?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They have many parameters to fit', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Why do deep models often need large datasets?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They have many parameters to fit'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They cannot read small files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Why do deep models often need large datasets?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They cannot read small files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They only run on paper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Why do deep models often need large datasets?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They only run on paper'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A GPU helps deep learning mainly by doing what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'deeplearningfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A GPU helps deep learning mainly by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Speeding up large matrix operations', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'A GPU helps deep learning mainly by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Speeding up large matrix operations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Writing documentation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'A GPU helps deep learning mainly by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Writing documentation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cooling the monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'A GPU helps deep learning mainly by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cooling the monitor'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A GPU helps deep learning mainly by doing what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'deeplearningfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A GPU helps deep learning mainly by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Speeding up large matrix operations', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'A GPU helps deep learning mainly by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Speeding up large matrix operations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Writing documentation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'A GPU helps deep learning mainly by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Writing documentation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cooling the monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'A GPU helps deep learning mainly by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cooling the monitor'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an epoch in training?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'deeplearningfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an epoch in training?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'One full pass through the training set', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'What is an epoch in training?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'One full pass through the training set'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single pixel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'What is an epoch in training?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single pixel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A database backup', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'What is an epoch in training?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A database backup'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an epoch in training?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'deeplearningfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an epoch in training?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'One full pass through the training set', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'What is an epoch in training?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'One full pass through the training set'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single pixel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'What is an epoch in training?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single pixel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A database backup', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'What is an epoch in training?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A database backup'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Dropout is used during training to do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'deeplearningfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Dropout is used during training to do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reduce overfitting by randomly ignoring units', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Dropout is used during training to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reduce overfitting by randomly ignoring units'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase the screen brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Dropout is used during training to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase the screen brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete the optimizer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Dropout is used during training to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete the optimizer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Dropout is used during training to do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'deeplearningfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Dropout is used during training to do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reduce overfitting by randomly ignoring units', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Dropout is used during training to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reduce overfitting by randomly ignoring units'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase the screen brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Dropout is used during training to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase the screen brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete the optimizer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'deeplearningfundamentals'
  AND q.question_title = 'Dropout is used during training to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete the optimizer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Generative AI is designed to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'generativeaiintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Generative AI is designed to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create new content such as text or images', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative AI is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create new content such as text or images'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only sort a spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative AI is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only sort a spreadsheet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only compress a ZIP file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative AI is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only compress a ZIP file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Generative AI is designed to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'generativeaiintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Generative AI is designed to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create new content such as text or images', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative AI is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create new content such as text or images'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only sort a spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative AI is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only sort a spreadsheet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only compress a ZIP file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative AI is designed to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only compress a ZIP file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A text-to-image model takes what as input?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'generativeaiintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A text-to-image model takes what as input?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A written prompt', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'A text-to-image model takes what as input?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A written prompt'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A hardware serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'A text-to-image model takes what as input?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A hardware serial number'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A DNS record', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'A text-to-image model takes what as input?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A DNS record'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A text-to-image model takes what as input?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'generativeaiintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A text-to-image model takes what as input?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A written prompt', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'A text-to-image model takes what as input?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A written prompt'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A hardware serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'A text-to-image model takes what as input?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A hardware serial number'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A DNS record', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'A text-to-image model takes what as input?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A DNS record'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why review generative output before publishing?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'generativeaiintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why review generative output before publishing?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It can be wrong, biased, or invented', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Why review generative output before publishing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It can be wrong, biased, or invented'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It always includes a legal signature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Why review generative output before publishing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It always includes a legal signature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It cannot contain text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Why review generative output before publishing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It cannot contain text'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why review generative output before publishing?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'generativeaiintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why review generative output before publishing?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It can be wrong, biased, or invented', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Why review generative output before publishing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It can be wrong, biased, or invented'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It always includes a legal signature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Why review generative output before publishing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It always includes a legal signature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It cannot contain text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Why review generative output before publishing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It cannot contain text'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Temperature in a generative model often controls what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'generativeaiintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Temperature in a generative model often controls what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How varied or random the output is', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Temperature in a generative model often controls what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How varied or random the output is'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU fan speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Temperature in a generative model often controls what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU fan speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor refresh rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Temperature in a generative model often controls what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor refresh rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Temperature in a generative model often controls what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'generativeaiintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Temperature in a generative model often controls what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How varied or random the output is', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Temperature in a generative model often controls what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How varied or random the output is'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU fan speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Temperature in a generative model often controls what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU fan speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor refresh rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Temperature in a generative model often controls what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor refresh rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Generative models learn from what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'generativeaiintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Generative models learn from what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Patterns in training examples', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative models learn from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Patterns in training examples'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Empty folders only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative models learn from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Empty folders only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated keyboard layouts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative models learn from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated keyboard layouts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Generative models learn from what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'generativeaiintro'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Generative models learn from what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Patterns in training examples', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative models learn from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Patterns in training examples'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Empty folders only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative models learn from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Empty folders only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated keyboard layouts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'generativeaiintro'
  AND q.question_title = 'Generative models learn from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated keyboard layouts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A prompt is what in a language model workflow?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'promptengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A prompt is what in a language model workflow?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The instruction or question given to the model', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A prompt is what in a language model workflow?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The instruction or question given to the model'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPU driver update', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A prompt is what in a language model workflow?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPU driver update'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A database password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A prompt is what in a language model workflow?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A database password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A prompt is what in a language model workflow?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'promptengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A prompt is what in a language model workflow?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The instruction or question given to the model', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A prompt is what in a language model workflow?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The instruction or question given to the model'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPU driver update', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A prompt is what in a language model workflow?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPU driver update'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A database password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A prompt is what in a language model workflow?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A database password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why include an example in a prompt?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'promptengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why include an example in a prompt?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To show the model the desired answer style', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Why include an example in a prompt?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To show the model the desired answer style'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To erase the model weights', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Why include an example in a prompt?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To erase the model weights'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable the keyboard', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Why include an example in a prompt?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable the keyboard'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why include an example in a prompt?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'promptengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why include an example in a prompt?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To show the model the desired answer style', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Why include an example in a prompt?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To show the model the desired answer style'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To erase the model weights', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Why include an example in a prompt?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To erase the model weights'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable the keyboard', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Why include an example in a prompt?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable the keyboard'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A system prompt is typically used to do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'promptengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A system prompt is typically used to do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Set role, tone, or constraints for the model', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A system prompt is typically used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Set role, tone, or constraints for the model'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Format a hard drive', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A system prompt is typically used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Format a hard drive'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Change the Wi-Fi password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A system prompt is typically used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Change the Wi-Fi password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A system prompt is typically used to do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'promptengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A system prompt is typically used to do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Set role, tone, or constraints for the model', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A system prompt is typically used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Set role, tone, or constraints for the model'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Format a hard drive', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A system prompt is typically used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Format a hard drive'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Change the Wi-Fi password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'A system prompt is typically used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Change the Wi-Fi password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does asking the model to cite sources help with?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'promptengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does asking the model to cite sources help with?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Checking whether an answer is grounded', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'What does asking the model to cite sources help with?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Checking whether an answer is grounded'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increasing fan noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'What does asking the model to cite sources help with?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increasing fan noise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shortening a filename', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'What does asking the model to cite sources help with?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shortening a filename'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does asking the model to cite sources help with?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'promptengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does asking the model to cite sources help with?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Checking whether an answer is grounded', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'What does asking the model to cite sources help with?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Checking whether an answer is grounded'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increasing fan noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'What does asking the model to cite sources help with?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increasing fan noise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shortening a filename', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'What does asking the model to cite sources help with?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shortening a filename'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Iterating on a prompt means doing what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'promptengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Iterating on a prompt means doing what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Revising the instruction after seeing the output', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Iterating on a prompt means doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Revising the instruction after seeing the output'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting the model', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Iterating on a prompt means doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting the model'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unplugging the server', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Iterating on a prompt means doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unplugging the server'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Iterating on a prompt means doing what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'promptengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Iterating on a prompt means doing what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Revising the instruction after seeing the output', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Iterating on a prompt means doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Revising the instruction after seeing the output'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting the model', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Iterating on a prompt means doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting the model'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unplugging the server', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'promptengineering'
  AND q.question_title = 'Iterating on a prompt means doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unplugging the server'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Computer vision systems work mainly with what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'computervisionbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Computer vision systems work mainly with what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Images and video', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Computer vision systems work mainly with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Images and video'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only audio waveforms', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Computer vision systems work mainly with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only audio waveforms'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only SQL dumps', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Computer vision systems work mainly with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only SQL dumps'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Computer vision systems work mainly with what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'computervisionbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Computer vision systems work mainly with what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Images and video', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Computer vision systems work mainly with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Images and video'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only audio waveforms', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Computer vision systems work mainly with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only audio waveforms'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only SQL dumps', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Computer vision systems work mainly with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only SQL dumps'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A pixel is what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'computervisionbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A pixel is what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A small unit of an image', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'A pixel is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A small unit of an image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A type of database key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'A pixel is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A type of database key'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'A pixel is what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network cable'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A pixel is what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'computervisionbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A pixel is what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A small unit of an image', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'A pixel is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A small unit of an image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A type of database key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'A pixel is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A type of database key'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'A pixel is what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network cable'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Image classification assigns what to a picture?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'computervisionbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Image classification assigns what to a picture?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A label or category', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Image classification assigns what to a picture?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A label or category'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new MAC address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Image classification assigns what to a picture?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new MAC address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shipping invoice', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Image classification assigns what to a picture?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shipping invoice'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Image classification assigns what to a picture?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'computervisionbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Image classification assigns what to a picture?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A label or category', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Image classification assigns what to a picture?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A label or category'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new MAC address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Image classification assigns what to a picture?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new MAC address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shipping invoice', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Image classification assigns what to a picture?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shipping invoice'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why resize or normalize images before training?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'computervisionbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why resize or normalize images before training?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To give the model consistent input', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Why resize or normalize images before training?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To give the model consistent input'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the photo copyright', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Why resize or normalize images before training?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the photo copyright'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To delete color channels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Why resize or normalize images before training?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To delete color channels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why resize or normalize images before training?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'computervisionbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why resize or normalize images before training?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To give the model consistent input', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Why resize or normalize images before training?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To give the model consistent input'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the photo copyright', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Why resize or normalize images before training?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the photo copyright'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To delete color channels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Why resize or normalize images before training?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To delete color channels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Data augmentation for images can include what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'computervisionbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Data augmentation for images can include what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Flips, crops, or brightness changes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Data augmentation for images can include what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Flips, crops, or brightness changes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Renaming the GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Data augmentation for images can include what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Renaming the GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disabling the camera', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Data augmentation for images can include what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disabling the camera'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Data augmentation for images can include what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'computervisionbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Data augmentation for images can include what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Flips, crops, or brightness changes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Data augmentation for images can include what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Flips, crops, or brightness changes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Renaming the GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Data augmentation for images can include what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Renaming the GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disabling the camera', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computervisionbasics'
  AND q.question_title = 'Data augmentation for images can include what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disabling the camera'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'NLP stands for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'nlpbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'NLP stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Natural language processing', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'NLP stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Natural language processing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network link protocol', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'NLP stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network link protocol'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Numeric list parser', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'NLP stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Numeric list parser'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'NLP stands for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'nlpbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'NLP stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Natural language processing', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'NLP stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Natural language processing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network link protocol', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'NLP stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network link protocol'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Numeric list parser', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'NLP stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Numeric list parser'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Tokenization splits text into what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'nlpbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Tokenization splits text into what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Smaller units such as words or subwords', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Tokenization splits text into what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Smaller units such as words or subwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPU cores', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Tokenization splits text into what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPU cores'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Folder permissions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Tokenization splits text into what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Folder permissions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Tokenization splits text into what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'nlpbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Tokenization splits text into what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Smaller units such as words or subwords', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Tokenization splits text into what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Smaller units such as words or subwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPU cores', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Tokenization splits text into what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPU cores'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Folder permissions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Tokenization splits text into what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Folder permissions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Stop words are often removed because they are what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'nlpbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Stop words are often removed because they are what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Very common and less informative', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Stop words are often removed because they are what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Very common and less informative'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always misspelled', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Stop words are often removed because they are what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always misspelled'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Illegal to store', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Stop words are often removed because they are what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Illegal to store'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Stop words are often removed because they are what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'nlpbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Stop words are often removed because they are what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Very common and less informative', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Stop words are often removed because they are what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Very common and less informative'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always misspelled', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Stop words are often removed because they are what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always misspelled'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Illegal to store', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Stop words are often removed because they are what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Illegal to store'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Sentiment analysis tries to detect what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'nlpbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Sentiment analysis tries to detect what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The emotional tone of text', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Sentiment analysis tries to detect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The emotional tone of text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The CPU temperature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Sentiment analysis tries to detect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The CPU temperature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The cable length', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Sentiment analysis tries to detect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The cable length'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Sentiment analysis tries to detect what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'nlpbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Sentiment analysis tries to detect what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The emotional tone of text', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Sentiment analysis tries to detect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The emotional tone of text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The CPU temperature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Sentiment analysis tries to detect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The CPU temperature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The cable length', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Sentiment analysis tries to detect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The cable length'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Named entity recognition finds what in text?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'nlpbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Named entity recognition finds what in text?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'People, places, or organizations', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Named entity recognition finds what in text?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'People, places, or organizations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only punctuation marks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Named entity recognition finds what in text?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only punctuation marks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only file extensions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Named entity recognition finds what in text?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only file extensions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Named entity recognition finds what in text?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'nlpbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Named entity recognition finds what in text?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'People, places, or organizations', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Named entity recognition finds what in text?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'People, places, or organizations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only punctuation marks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Named entity recognition finds what in text?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only punctuation marks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only file extensions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'nlpbasics'
  AND q.question_title = 'Named entity recognition finds what in text?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only file extensions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Supervised learning needs which kind of target?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'supervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Supervised learning needs which kind of target?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Known labels or values for examples', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'Supervised learning needs which kind of target?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Known labels or values for examples'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'No data at all', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'Supervised learning needs which kind of target?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'No data at all'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only random noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'Supervised learning needs which kind of target?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only random noise'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Supervised learning needs which kind of target?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'supervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Supervised learning needs which kind of target?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Known labels or values for examples', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'Supervised learning needs which kind of target?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Known labels or values for examples'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'No data at all', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'Supervised learning needs which kind of target?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'No data at all'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only random noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'Supervised learning needs which kind of target?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only random noise'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A classification model predicts what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'supervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A classification model predicts what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A category', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A classification model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A category'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A screen resolution', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A classification model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A screen resolution'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A folder name only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A classification model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A folder name only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A classification model predicts what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'supervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A classification model predicts what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A category', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A classification model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A category'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A screen resolution', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A classification model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A screen resolution'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A folder name only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A classification model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A folder name only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A regression model predicts what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'supervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A regression model predicts what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A numeric value', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A regression model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A numeric value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A random password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A regression model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A random password'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A cable type', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A regression model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A cable type'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A regression model predicts what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'supervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A regression model predicts what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A numeric value', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A regression model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A numeric value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A random password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A regression model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A random password'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A cable type', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A regression model predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A cable type'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The training set is used to do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'supervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The training set is used to do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fit the model parameters', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'The training set is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fit the model parameters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Host the production website', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'The training set is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Host the production website'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Print invoices', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'The training set is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Print invoices'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The training set is used to do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'supervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The training set is used to do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fit the model parameters', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'The training set is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fit the model parameters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Host the production website', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'The training set is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Host the production website'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Print invoices', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'The training set is used to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Print invoices'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A holdout test set is kept aside to do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'supervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A holdout test set is kept aside to do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Estimate performance on unseen data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A holdout test set is kept aside to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Estimate performance on unseen data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Store user passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A holdout test set is kept aside to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Store user passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Render CSS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A holdout test set is kept aside to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Render CSS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A holdout test set is kept aside to do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'supervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A holdout test set is kept aside to do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Estimate performance on unseen data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A holdout test set is kept aside to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Estimate performance on unseen data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Store user passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A holdout test set is kept aside to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Store user passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Render CSS', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'supervisedlearning'
  AND q.question_title = 'A holdout test set is kept aside to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Render CSS'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Unsupervised learning works without what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'unsupervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Unsupervised learning works without what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Labeled targets', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Unsupervised learning works without what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Labeled targets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Any input data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Unsupervised learning works without what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Any input data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A computer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Unsupervised learning works without what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A computer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Unsupervised learning works without what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'unsupervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Unsupervised learning works without what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Labeled targets', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Unsupervised learning works without what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Labeled targets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Any input data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Unsupervised learning works without what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Any input data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A computer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Unsupervised learning works without what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A computer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Clustering groups examples by what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'unsupervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Clustering groups examples by what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Similarity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Clustering groups examples by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Similarity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Alphabetical filename only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Clustering groups examples by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Alphabetical filename only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Screen size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Clustering groups examples by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Screen size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Clustering groups examples by what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'unsupervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Clustering groups examples by what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Similarity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Clustering groups examples by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Similarity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Alphabetical filename only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Clustering groups examples by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Alphabetical filename only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Screen size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Clustering groups examples by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Screen size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Anomaly detection looks for what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'unsupervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Anomaly detection looks for what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unusual points compared with the rest', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Anomaly detection looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unusual points compared with the rest'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The longest filename', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Anomaly detection looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The longest filename'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The brightest pixel only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Anomaly detection looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The brightest pixel only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Anomaly detection looks for what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'unsupervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Anomaly detection looks for what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unusual points compared with the rest', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Anomaly detection looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unusual points compared with the rest'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The longest filename', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Anomaly detection looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The longest filename'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The brightest pixel only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Anomaly detection looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The brightest pixel only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why scale features before some unsupervised methods?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'unsupervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why scale features before some unsupervised methods?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Large numeric ranges can dominate distance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Why scale features before some unsupervised methods?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Large numeric ranges can dominate distance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It changes the monitor color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Why scale features before some unsupervised methods?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It changes the monitor color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It deletes missing values automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Why scale features before some unsupervised methods?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It deletes missing values automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why scale features before some unsupervised methods?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'unsupervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why scale features before some unsupervised methods?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Large numeric ranges can dominate distance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Why scale features before some unsupervised methods?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Large numeric ranges can dominate distance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It changes the monitor color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Why scale features before some unsupervised methods?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It changes the monitor color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'It deletes missing values automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'Why scale features before some unsupervised methods?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'It deletes missing values automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A common unsupervised goal is to discover what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'unsupervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A common unsupervised goal is to discover what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hidden structure in data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'A common unsupervised goal is to discover what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hidden structure in data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new keyboard layout', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'A common unsupervised goal is to discover what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new keyboard layout'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shipping route for paper mail', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'A common unsupervised goal is to discover what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shipping route for paper mail'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A common unsupervised goal is to discover what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'unsupervisedlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A common unsupervised goal is to discover what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hidden structure in data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'A common unsupervised goal is to discover what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hidden structure in data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new keyboard layout', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'A common unsupervised goal is to discover what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new keyboard layout'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shipping route for paper mail', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unsupervisedlearning'
  AND q.question_title = 'A common unsupervised goal is to discover what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shipping route for paper mail'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Reinforcement learning trains an agent using what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'reinforcementlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Reinforcement learning trains an agent using what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rewards and penalties from actions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Reinforcement learning trains an agent using what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rewards and penalties from actions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only labeled cat photos', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Reinforcement learning trains an agent using what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only labeled cat photos'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only spreadsheet formulas', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Reinforcement learning trains an agent using what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only spreadsheet formulas'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Reinforcement learning trains an agent using what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'reinforcementlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Reinforcement learning trains an agent using what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rewards and penalties from actions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Reinforcement learning trains an agent using what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rewards and penalties from actions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only labeled cat photos', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Reinforcement learning trains an agent using what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only labeled cat photos'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only spreadsheet formulas', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Reinforcement learning trains an agent using what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only spreadsheet formulas'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A policy in reinforcement learning decides what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'reinforcementlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A policy in reinforcement learning decides what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Which action to take in a state', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'A policy in reinforcement learning decides what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Which action to take in a state'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office seating chart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'A policy in reinforcement learning decides what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office seating chart'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The font of a report', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'A policy in reinforcement learning decides what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The font of a report'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A policy in reinforcement learning decides what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'reinforcementlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A policy in reinforcement learning decides what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Which action to take in a state', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'A policy in reinforcement learning decides what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Which action to take in a state'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office seating chart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'A policy in reinforcement learning decides what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office seating chart'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The font of a report', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'A policy in reinforcement learning decides what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The font of a report'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Exploration means the agent does what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'reinforcementlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Exploration means the agent does what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tries actions to learn their outcomes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Exploration means the agent does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tries actions to learn their outcomes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the reward signal', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Exploration means the agent does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the reward signal'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stops interacting forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Exploration means the agent does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stops interacting forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Exploration means the agent does what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'reinforcementlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Exploration means the agent does what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Tries actions to learn their outcomes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Exploration means the agent does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Tries actions to learn their outcomes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the reward signal', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Exploration means the agent does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the reward signal'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stops interacting forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'Exploration means the agent does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stops interacting forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An episode ends when what happens?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'reinforcementlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An episode ends when what happens?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The task reaches a terminal state', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'An episode ends when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The task reaches a terminal state'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor turns off', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'An episode ends when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor turns off'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A CSV file is renamed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'An episode ends when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A CSV file is renamed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An episode ends when what happens?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'reinforcementlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An episode ends when what happens?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The task reaches a terminal state', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'An episode ends when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The task reaches a terminal state'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor turns off', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'An episode ends when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor turns off'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A CSV file is renamed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'An episode ends when what happens?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A CSV file is renamed'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The reward signal tells the agent what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'reinforcementlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The reward signal tells the agent what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How good or bad an outcome was', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'The reward signal tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How good or bad an outcome was'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user''s home address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'The reward signal tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user''s home address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'The reward signal tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU serial number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'The reward signal tells the agent what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'reinforcementlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'The reward signal tells the agent what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How good or bad an outcome was', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'The reward signal tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How good or bad an outcome was'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user''s home address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'The reward signal tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user''s home address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'reinforcementlearning'
  AND q.question_title = 'The reward signal tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU serial number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Accuracy measures what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'modelevaluation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Accuracy measures what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The share of correct predictions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Accuracy measures what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The share of correct predictions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The model file size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Accuracy measures what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The model file size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The training computer''s age', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Accuracy measures what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The training computer''s age'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Accuracy measures what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'modelevaluation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Accuracy measures what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The share of correct predictions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Accuracy measures what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The share of correct predictions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The model file size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Accuracy measures what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The model file size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The training computer''s age', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Accuracy measures what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The training computer''s age'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Precision asks what about positive predictions?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'modelevaluation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Precision asks what about positive predictions?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many were actually positive', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Precision asks what about positive predictions?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many were actually positive'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How large the GPU is', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Precision asks what about positive predictions?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How large the GPU is'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How long training took', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Precision asks what about positive predictions?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How long training took'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Precision asks what about positive predictions?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'modelevaluation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Precision asks what about positive predictions?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many were actually positive', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Precision asks what about positive predictions?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many were actually positive'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How large the GPU is', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Precision asks what about positive predictions?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How large the GPU is'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How long training took', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Precision asks what about positive predictions?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How long training took'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Recall asks what about actual positives?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'modelevaluation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Recall asks what about actual positives?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many the model found', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Recall asks what about actual positives?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many the model found'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many screens are connected', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Recall asks what about actual positives?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many screens are connected'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many folders exist', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Recall asks what about actual positives?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many folders exist'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Recall asks what about actual positives?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'modelevaluation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Recall asks what about actual positives?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many the model found', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Recall asks what about actual positives?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many the model found'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many screens are connected', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Recall asks what about actual positives?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many screens are connected'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many folders exist', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Recall asks what about actual positives?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many folders exist'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A confusion matrix shows what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'modelevaluation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A confusion matrix shows what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Counts of predicted versus true classes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'A confusion matrix shows what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Counts of predicted versus true classes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the learning rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'A confusion matrix shows what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the learning rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the batch size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'A confusion matrix shows what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the batch size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A confusion matrix shows what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'modelevaluation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A confusion matrix shows what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Counts of predicted versus true classes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'A confusion matrix shows what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Counts of predicted versus true classes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the learning rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'A confusion matrix shows what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the learning rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the batch size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'A confusion matrix shows what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the batch size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why compare against a simple baseline?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'modelevaluation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why compare against a simple baseline?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To see whether the model is actually useful', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Why compare against a simple baseline?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To see whether the model is actually useful'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase monitor brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Why compare against a simple baseline?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase monitor brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To rename the dataset', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Why compare against a simple baseline?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To rename the dataset'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why compare against a simple baseline?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'modelevaluation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why compare against a simple baseline?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To see whether the model is actually useful', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Why compare against a simple baseline?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To see whether the model is actually useful'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase monitor brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Why compare against a simple baseline?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase monitor brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To rename the dataset', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'modelevaluation'
  AND q.question_title = 'Why compare against a simple baseline?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To rename the dataset'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A feature is what in a machine learning table?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'featureengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A feature is what in a machine learning table?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An input column used by the model', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A feature is what in a machine learning table?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An input column used by the model'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A finished prediction only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A feature is what in a machine learning table?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A finished prediction only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPU driver', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A feature is what in a machine learning table?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPU driver'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A feature is what in a machine learning table?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'featureengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A feature is what in a machine learning table?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An input column used by the model', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A feature is what in a machine learning table?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An input column used by the model'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A finished prediction only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A feature is what in a machine learning table?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A finished prediction only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPU driver', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A feature is what in a machine learning table?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPU driver'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'One-hot encoding turns a category into what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'featureengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'One-hot encoding turns a category into what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Binary indicator columns', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'One-hot encoding turns a category into what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Binary indicator columns'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single image file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'One-hot encoding turns a category into what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single image file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'One-hot encoding turns a category into what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'One-hot encoding turns a category into what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'featureengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'One-hot encoding turns a category into what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Binary indicator columns', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'One-hot encoding turns a category into what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Binary indicator columns'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single image file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'One-hot encoding turns a category into what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single image file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'One-hot encoding turns a category into what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why handle missing values before training?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'featureengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why handle missing values before training?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Many models cannot use blank inputs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Why handle missing values before training?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Many models cannot use blank inputs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Missing values increase screen size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Why handle missing values before training?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Missing values increase screen size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They always improve accuracy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Why handle missing values before training?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They always improve accuracy'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why handle missing values before training?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'featureengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why handle missing values before training?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Many models cannot use blank inputs', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Why handle missing values before training?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Many models cannot use blank inputs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Missing values increase screen size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Why handle missing values before training?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Missing values increase screen size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They always improve accuracy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Why handle missing values before training?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They always improve accuracy'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Scaling numeric features helps when values have what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'featureengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Scaling numeric features helps when values have what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Very different ranges', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Scaling numeric features helps when values have what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Very different ranges'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The same file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Scaling numeric features helps when values have what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The same file extension'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Identical column names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Scaling numeric features helps when values have what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Identical column names'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Scaling numeric features helps when values have what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'featureengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Scaling numeric features helps when values have what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Very different ranges', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Scaling numeric features helps when values have what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Very different ranges'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The same file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Scaling numeric features helps when values have what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The same file extension'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Identical column names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'Scaling numeric features helps when values have what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Identical column names'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A derived feature is created by doing what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'featureengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A derived feature is created by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Combining or transforming existing fields', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A derived feature is created by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Combining or transforming existing fields'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting the target column', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A derived feature is created by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting the target column'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unplugging the database', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A derived feature is created by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unplugging the database'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A derived feature is created by doing what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'featureengineering'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A derived feature is created by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Combining or transforming existing fields', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A derived feature is created by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Combining or transforming existing fields'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deleting the target column', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A derived feature is created by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deleting the target column'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unplugging the database', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'featureengineering'
  AND q.question_title = 'A derived feature is created by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unplugging the database'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A decision tree makes predictions by doing what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'decisiontrees'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A decision tree makes predictions by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Splitting data with a series of questions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A decision tree makes predictions by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Splitting data with a series of questions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hashing every row', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A decision tree makes predictions by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hashing every row'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sorting files by date only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A decision tree makes predictions by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sorting files by date only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A decision tree makes predictions by doing what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'decisiontrees'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A decision tree makes predictions by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Splitting data with a series of questions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A decision tree makes predictions by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Splitting data with a series of questions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hashing every row', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A decision tree makes predictions by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hashing every row'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sorting files by date only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A decision tree makes predictions by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sorting files by date only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A leaf node in a tree holds what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'decisiontrees'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A leaf node in a tree holds what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A predicted class or value', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A leaf node in a tree holds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A predicted class or value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A leaf node in a tree holds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network cable'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A leaf node in a tree holds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A leaf node in a tree holds what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'decisiontrees'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A leaf node in a tree holds what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A predicted class or value', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A leaf node in a tree holds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A predicted class or value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A leaf node in a tree holds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network cable'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A leaf node in a tree holds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A random forest combines what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'decisiontrees'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A random forest combines what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Many decision trees', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A random forest combines what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Many decision trees'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only one linear equation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A random forest combines what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only one linear equation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only image pixels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A random forest combines what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only image pixels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A random forest combines what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'decisiontrees'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A random forest combines what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Many decision trees', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A random forest combines what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Many decision trees'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only one linear equation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A random forest combines what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only one linear equation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only image pixels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'A random forest combines what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only image pixels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why limit tree depth?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'decisiontrees'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why limit tree depth?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deep trees can overfit the training data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Why limit tree depth?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deep trees can overfit the training data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Depth changes the monitor size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Why limit tree depth?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Depth changes the monitor size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shallow trees cannot be saved', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Why limit tree depth?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shallow trees cannot be saved'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why limit tree depth?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'decisiontrees'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why limit tree depth?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deep trees can overfit the training data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Why limit tree depth?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deep trees can overfit the training data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Depth changes the monitor size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Why limit tree depth?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Depth changes the monitor size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shallow trees cannot be saved', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Why limit tree depth?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shallow trees cannot be saved'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Feature importance from a forest estimates what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'decisiontrees'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Feature importance from a forest estimates what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Which inputs most influenced predictions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Feature importance from a forest estimates what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Which inputs most influenced predictions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The electricity bill', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Feature importance from a forest estimates what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The electricity bill'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office temperature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Feature importance from a forest estimates what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office temperature'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Feature importance from a forest estimates what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'decisiontrees'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Feature importance from a forest estimates what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Which inputs most influenced predictions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Feature importance from a forest estimates what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Which inputs most influenced predictions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The electricity bill', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Feature importance from a forest estimates what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The electricity bill'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office temperature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'decisiontrees'
  AND q.question_title = 'Feature importance from a forest estimates what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office temperature'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A recommender system suggests what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'recommendationsystems'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A recommender system suggests what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Items a user may like', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'A recommender system suggests what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Items a user may like'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new operating system', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'A recommender system suggests what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new operating system'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A random password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'A recommender system suggests what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A random password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A recommender system suggests what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'recommendationsystems'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A recommender system suggests what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Items a user may like', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'A recommender system suggests what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Items a user may like'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new operating system', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'A recommender system suggests what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new operating system'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A random password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'A recommender system suggests what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A random password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Collaborative filtering uses what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'recommendationsystems'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Collaborative filtering uses what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Patterns from many users'' behavior', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Collaborative filtering uses what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Patterns from many users'' behavior'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the current weather', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Collaborative filtering uses what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the current weather'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only file permissions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Collaborative filtering uses what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only file permissions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Collaborative filtering uses what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'recommendationsystems'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Collaborative filtering uses what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Patterns from many users'' behavior', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Collaborative filtering uses what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Patterns from many users'' behavior'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the current weather', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Collaborative filtering uses what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the current weather'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only file permissions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Collaborative filtering uses what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only file permissions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Content-based recommendation looks at what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'recommendationsystems'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Content-based recommendation looks at what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Attributes of the items themselves', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Content-based recommendation looks at what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Attributes of the items themselves'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user''s monitor brand', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Content-based recommendation looks at what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user''s monitor brand'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office floor plan', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Content-based recommendation looks at what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office floor plan'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Content-based recommendation looks at what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'recommendationsystems'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Content-based recommendation looks at what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Attributes of the items themselves', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Content-based recommendation looks at what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Attributes of the items themselves'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user''s monitor brand', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Content-based recommendation looks at what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user''s monitor brand'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office floor plan', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Content-based recommendation looks at what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office floor plan'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Cold start is a problem when what is missing?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'recommendationsystems'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Cold start is a problem when what is missing?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'History for a new user or item', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Cold start is a problem when what is missing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'History for a new user or item'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A power cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Cold start is a problem when what is missing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A power cable'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A folder icon', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Cold start is a problem when what is missing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A folder icon'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Cold start is a problem when what is missing?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'recommendationsystems'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Cold start is a problem when what is missing?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'History for a new user or item', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Cold start is a problem when what is missing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'History for a new user or item'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A power cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Cold start is a problem when what is missing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A power cable'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A folder icon', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Cold start is a problem when what is missing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A folder icon'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why evaluate recommenders with held-out interactions?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'recommendationsystems'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why evaluate recommenders with held-out interactions?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To check whether suggested items match later behavior', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Why evaluate recommenders with held-out interactions?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To check whether suggested items match later behavior'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase disk speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Why evaluate recommenders with held-out interactions?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase disk speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the site logo', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Why evaluate recommenders with held-out interactions?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the site logo'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why evaluate recommenders with held-out interactions?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'recommendationsystems'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why evaluate recommenders with held-out interactions?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To check whether suggested items match later behavior', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Why evaluate recommenders with held-out interactions?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To check whether suggested items match later behavior'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase disk speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Why evaluate recommenders with held-out interactions?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase disk speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the site logo', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'recommendationsystems'
  AND q.question_title = 'Why evaluate recommenders with held-out interactions?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the site logo'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Speech recognition converts audio into what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'speechrecognition'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Speech recognition converts audio into what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Text', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Speech recognition converts audio into what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D model', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Speech recognition converts audio into what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D model'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A SQL schema', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Speech recognition converts audio into what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A SQL schema'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Speech recognition converts audio into what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'speechrecognition'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Speech recognition converts audio into what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Text', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Speech recognition converts audio into what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D model', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Speech recognition converts audio into what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D model'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A SQL schema', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Speech recognition converts audio into what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A SQL schema'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A spectrogram shows what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'speechrecognition'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A spectrogram shows what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How sound frequencies change over time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'A spectrogram shows what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How sound frequencies change over time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A website layout', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'A spectrogram shows what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A website layout'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A database index', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'A spectrogram shows what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A database index'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A spectrogram shows what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'speechrecognition'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A spectrogram shows what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How sound frequencies change over time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'A spectrogram shows what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How sound frequencies change over time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A website layout', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'A spectrogram shows what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A website layout'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A database index', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'A spectrogram shows what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A database index'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Background noise can do what to recognition?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'speechrecognition'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Background noise can do what to recognition?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lower accuracy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Background noise can do what to recognition?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lower accuracy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase the sample rate automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Background noise can do what to recognition?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase the sample rate automatically'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Translate the audio into images', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Background noise can do what to recognition?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Translate the audio into images'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Background noise can do what to recognition?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'speechrecognition'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Background noise can do what to recognition?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lower accuracy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Background noise can do what to recognition?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lower accuracy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase the sample rate automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Background noise can do what to recognition?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase the sample rate automatically'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Translate the audio into images', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Background noise can do what to recognition?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Translate the audio into images'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Word error rate measures what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'speechrecognition'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Word error rate measures what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many words were wrong versus the reference', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Word error rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many words were wrong versus the reference'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The microphone price', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Word error rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The microphone price'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The length of a cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Word error rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The length of a cable'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Word error rate measures what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'speechrecognition'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Word error rate measures what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How many words were wrong versus the reference', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Word error rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How many words were wrong versus the reference'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The microphone price', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Word error rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The microphone price'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The length of a cable', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Word error rate measures what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The length of a cable'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why collect speech from many speakers?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'speechrecognition'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why collect speech from many speakers?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Accents and voices vary', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Why collect speech from many speakers?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Accents and voices vary'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Microphones only record one person ever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Why collect speech from many speakers?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Microphones only record one person ever'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio files cannot be labeled', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Why collect speech from many speakers?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio files cannot be labeled'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why collect speech from many speakers?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'speechrecognition'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why collect speech from many speakers?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Accents and voices vary', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Why collect speech from many speakers?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Accents and voices vary'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Microphones only record one person ever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Why collect speech from many speakers?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Microphones only record one person ever'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio files cannot be labeled', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'speechrecognition'
  AND q.question_title = 'Why collect speech from many speakers?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio files cannot be labeled'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Bias in an AI system can come from what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiethicsbias'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Bias in an AI system can come from what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrepresentative or unfair training data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Bias in an AI system can come from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrepresentative or unfair training data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A larger monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Bias in an AI system can come from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A larger monitor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A faster fan', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Bias in an AI system can come from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A faster fan'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Bias in an AI system can come from what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiethicsbias'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Bias in an AI system can come from what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrepresentative or unfair training data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Bias in an AI system can come from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrepresentative or unfair training data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A larger monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Bias in an AI system can come from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A larger monitor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A faster fan', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Bias in an AI system can come from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A faster fan'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why inspect model errors by group?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiethicsbias'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why inspect model errors by group?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To see whether some groups are harmed more', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Why inspect model errors by group?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To see whether some groups are harmed more'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Why inspect model errors by group?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the wallpaper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To rename columns randomly', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Why inspect model errors by group?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To rename columns randomly'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why inspect model errors by group?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiethicsbias'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why inspect model errors by group?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To see whether some groups are harmed more', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Why inspect model errors by group?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To see whether some groups are harmed more'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Why inspect model errors by group?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the wallpaper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To rename columns randomly', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Why inspect model errors by group?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To rename columns randomly'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Transparency in AI means users can do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiethicsbias'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Transparency in AI means users can do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Understand how a decision was reached', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Transparency in AI means users can do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Understand how a decision was reached'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit the GPU firmware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Transparency in AI means users can do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit the GPU firmware'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable all logging', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Transparency in AI means users can do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable all logging'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Transparency in AI means users can do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiethicsbias'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Transparency in AI means users can do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Understand how a decision was reached', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Transparency in AI means users can do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Understand how a decision was reached'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit the GPU firmware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Transparency in AI means users can do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit the GPU firmware'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable all logging', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Transparency in AI means users can do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable all logging'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Human review is useful when a model decision is what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiethicsbias'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Human review is useful when a model decision is what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'High impact or uncertain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Human review is useful when a model decision is what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'High impact or uncertain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always perfect', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Human review is useful when a model decision is what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always perfect'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated to people', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Human review is useful when a model decision is what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated to people'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Human review is useful when a model decision is what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiethicsbias'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Human review is useful when a model decision is what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'High impact or uncertain', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Human review is useful when a model decision is what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'High impact or uncertain'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always perfect', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Human review is useful when a model decision is what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always perfect'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated to people', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Human review is useful when a model decision is what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated to people'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Collecting only the data you need supports what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiethicsbias'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Collecting only the data you need supports what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Privacy and responsible use', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Collecting only the data you need supports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Privacy and responsible use'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unlimited data resale', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Collecting only the data you need supports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unlimited data resale'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hiding model errors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Collecting only the data you need supports what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hiding model errors'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Collecting only the data you need supports what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiethicsbias'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Collecting only the data you need supports what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Privacy and responsible use', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Collecting only the data you need supports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Privacy and responsible use'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unlimited data resale', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Collecting only the data you need supports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unlimited data resale'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hiding model errors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiethicsbias'
  AND q.question_title = 'Collecting only the data you need supports what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hiding model errors'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A large language model is trained mainly to do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'largelanguagemodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A large language model is trained mainly to do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Predict and generate text', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'A large language model is trained mainly to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Predict and generate text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Solder circuit boards', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'A large language model is trained mainly to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Solder circuit boards'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Route network packets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'A large language model is trained mainly to do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Route network packets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A large language model is trained mainly to do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'largelanguagemodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A large language model is trained mainly to do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Predict and generate text', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'A large language model is trained mainly to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Predict and generate text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Solder circuit boards', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'A large language model is trained mainly to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Solder circuit boards'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Route network packets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'A large language model is trained mainly to do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Route network packets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Context window size limits what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'largelanguagemodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Context window size limits what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How much text the model can consider at once', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Context window size limits what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How much text the model can consider at once'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The hard-drive capacity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Context window size limits what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The hard-drive capacity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of USB ports', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Context window size limits what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of USB ports'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Context window size limits what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'largelanguagemodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Context window size limits what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How much text the model can consider at once', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Context window size limits what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How much text the model can consider at once'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The hard-drive capacity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Context window size limits what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The hard-drive capacity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of USB ports', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Context window size limits what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of USB ports'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Hallucination in a language model means what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'largelanguagemodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Hallucination in a language model means what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The model states false information confidently', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Hallucination in a language model means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The model states false information confidently'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The screen shows static', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Hallucination in a language model means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The screen shows static'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The keyboard repeats a key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Hallucination in a language model means what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The keyboard repeats a key'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Hallucination in a language model means what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'largelanguagemodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Hallucination in a language model means what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The model states false information confidently', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Hallucination in a language model means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The model states false information confidently'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The screen shows static', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Hallucination in a language model means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The screen shows static'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The keyboard repeats a key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Hallucination in a language model means what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The keyboard repeats a key'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Tokens are used by language models as what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'largelanguagemodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Tokens are used by language models as what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The pieces of text they process', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Tokens are used by language models as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The pieces of text they process'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Physical security keys', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Tokens are used by language models as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Physical security keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPU serial numbers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Tokens are used by language models as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPU serial numbers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Tokens are used by language models as what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'largelanguagemodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Tokens are used by language models as what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The pieces of text they process', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Tokens are used by language models as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The pieces of text they process'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Physical security keys', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Tokens are used by language models as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Physical security keys'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GPU serial numbers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Tokens are used by language models as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GPU serial numbers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why set a maximum output length?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'largelanguagemodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why set a maximum output length?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To keep responses bounded', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Why set a maximum output length?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To keep responses bounded'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To erase the training data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Why set a maximum output length?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To erase the training data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable punctuation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Why set a maximum output length?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable punctuation'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why set a maximum output length?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'largelanguagemodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why set a maximum output length?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To keep responses bounded', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Why set a maximum output length?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To keep responses bounded'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To erase the training data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Why set a maximum output length?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To erase the training data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable punctuation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'largelanguagemodels'
  AND q.question_title = 'Why set a maximum output length?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable punctuation'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'RAG stands for what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'ragfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'RAG stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Retrieval augmented generation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'RAG stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Retrieval augmented generation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Random array generator', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'RAG stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Random array generator'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Remote access gateway', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'RAG stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Remote access gateway'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'RAG stands for what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'ragfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'RAG stands for what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Retrieval augmented generation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'RAG stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Retrieval augmented generation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Random array generator', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'RAG stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Random array generator'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Remote access gateway', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'RAG stands for what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Remote access gateway'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A RAG system first does what with a question?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'ragfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A RAG system first does what with a question?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Retrieves relevant documents', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A RAG system first does what with a question?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Retrieves relevant documents'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the knowledge base', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A RAG system first does what with a question?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the knowledge base'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formats the disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A RAG system first does what with a question?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formats the disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A RAG system first does what with a question?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'ragfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A RAG system first does what with a question?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Retrieves relevant documents', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A RAG system first does what with a question?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Retrieves relevant documents'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the knowledge base', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A RAG system first does what with a question?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the knowledge base'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Formats the disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A RAG system first does what with a question?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Formats the disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why pass retrieved passages into the model?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'ragfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why pass retrieved passages into the model?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To ground the answer in source text', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Why pass retrieved passages into the model?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To ground the answer in source text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase fan speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Why pass retrieved passages into the model?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase fan speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To hide the question', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Why pass retrieved passages into the model?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To hide the question'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why pass retrieved passages into the model?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'ragfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why pass retrieved passages into the model?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To ground the answer in source text', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Why pass retrieved passages into the model?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To ground the answer in source text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase fan speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Why pass retrieved passages into the model?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase fan speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To hide the question', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Why pass retrieved passages into the model?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To hide the question'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Chunking documents helps retrieval by doing what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'ragfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Chunking documents helps retrieval by doing what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Splitting long text into searchable pieces', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Chunking documents helps retrieval by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Splitting long text into searchable pieces'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypting the monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Chunking documents helps retrieval by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypting the monitor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Renaming every file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Chunking documents helps retrieval by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Renaming every file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Chunking documents helps retrieval by doing what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'ragfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Chunking documents helps retrieval by doing what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Splitting long text into searchable pieces', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Chunking documents helps retrieval by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Splitting long text into searchable pieces'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypting the monitor', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Chunking documents helps retrieval by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypting the monitor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Renaming every file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'Chunking documents helps retrieval by doing what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Renaming every file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A vector store in RAG holds what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'ragfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A vector store in RAG holds what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Embeddings of document chunks', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A vector store in RAG holds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Embeddings of document chunks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only user passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A vector store in RAG holds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only user passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only CSS files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A vector store in RAG holds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only CSS files'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A vector store in RAG holds what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'ragfundamentals'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A vector store in RAG holds what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Embeddings of document chunks', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A vector store in RAG holds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Embeddings of document chunks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only user passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A vector store in RAG holds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only user passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only CSS files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'ragfundamentals'
  AND q.question_title = 'A vector store in RAG holds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only CSS files'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'MLOps focuses on what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'mlopsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'MLOps focuses on what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deploying and operating machine learning systems', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'MLOps focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deploying and operating machine learning systems'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Designing office furniture', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'MLOps focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Designing office furniture'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Writing only marketing copy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'MLOps focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Writing only marketing copy'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'MLOps focuses on what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'mlopsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'MLOps focuses on what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deploying and operating machine learning systems', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'MLOps focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deploying and operating machine learning systems'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Designing office furniture', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'MLOps focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Designing office furniture'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Writing only marketing copy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'MLOps focuses on what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Writing only marketing copy'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Model versioning helps teams do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'mlopsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Model versioning helps teams do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Track which model is in production', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Model versioning helps teams do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Track which model is in production'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase monitor brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Model versioning helps teams do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase monitor brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete old datasets automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Model versioning helps teams do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete old datasets automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Model versioning helps teams do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'mlopsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Model versioning helps teams do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Track which model is in production', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Model versioning helps teams do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Track which model is in production'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase monitor brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Model versioning helps teams do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase monitor brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete old datasets automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Model versioning helps teams do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete old datasets automatically'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A training pipeline automates what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'mlopsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A training pipeline automates what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Data prep, training, and evaluation steps', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'A training pipeline automates what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Data prep, training, and evaluation steps'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only email delivery', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'A training pipeline automates what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only email delivery'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only printer queues', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'A training pipeline automates what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only printer queues'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A training pipeline automates what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'mlopsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A training pipeline automates what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Data prep, training, and evaluation steps', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'A training pipeline automates what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Data prep, training, and evaluation steps'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only email delivery', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'A training pipeline automates what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only email delivery'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only printer queues', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'A training pipeline automates what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only printer queues'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Monitoring a live model looks for what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'mlopsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Monitoring a live model looks for what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Drift, errors, and latency', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Monitoring a live model looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Drift, errors, and latency'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office plant watering schedule', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Monitoring a live model looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office plant watering schedule'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The keyboard layout only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Monitoring a live model looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The keyboard layout only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Monitoring a live model looks for what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'mlopsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Monitoring a live model looks for what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Drift, errors, and latency', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Monitoring a live model looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Drift, errors, and latency'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office plant watering schedule', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Monitoring a live model looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office plant watering schedule'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The keyboard layout only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Monitoring a live model looks for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The keyboard layout only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep a rollback plan for a model release?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'mlopsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep a rollback plan for a model release?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new model can perform worse', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Why keep a rollback plan for a model release?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new model can perform worse'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Models cannot be replaced', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Why keep a rollback plan for a model release?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Models cannot be replaced'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Servers cannot restart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Why keep a rollback plan for a model release?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Servers cannot restart'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep a rollback plan for a model release?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'mlopsbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep a rollback plan for a model release?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A new model can perform worse', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Why keep a rollback plan for a model release?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A new model can perform worse'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Models cannot be replaced', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Why keep a rollback plan for a model release?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Models cannot be replaced'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Servers cannot restart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mlopsbasics'
  AND q.question_title = 'Why keep a rollback plan for a model release?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Servers cannot restart'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A time series is data ordered by what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'timeseriesforecasting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A time series is data ordered by what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A time series is data ordered by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'File color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A time series is data ordered by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'File color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Alphabetical labels only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A time series is data ordered by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Alphabetical labels only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A time series is data ordered by what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'timeseriesforecasting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A time series is data ordered by what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A time series is data ordered by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'File color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A time series is data ordered by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'File color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Alphabetical labels only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A time series is data ordered by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Alphabetical labels only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Forecasting predicts what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'timeseriesforecasting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Forecasting predicts what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Future values', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Forecasting predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Future values'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Past passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Forecasting predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Past passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Screen resolutions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Forecasting predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Screen resolutions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Forecasting predicts what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'timeseriesforecasting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Forecasting predicts what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Future values', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Forecasting predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Future values'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Past passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Forecasting predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Past passwords'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Screen resolutions', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Forecasting predicts what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Screen resolutions'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Seasonality means a pattern does what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'timeseriesforecasting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Seasonality means a pattern does what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Repeats on a regular cycle', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Seasonality means a pattern does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Repeats on a regular cycle'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Never appears twice', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Seasonality means a pattern does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Never appears twice'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Depends only on filename', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Seasonality means a pattern does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Depends only on filename'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Seasonality means a pattern does what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'timeseriesforecasting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Seasonality means a pattern does what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Repeats on a regular cycle', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Seasonality means a pattern does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Repeats on a regular cycle'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Never appears twice', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Seasonality means a pattern does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Never appears twice'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Depends only on filename', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Seasonality means a pattern does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Depends only on filename'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why avoid shuffling time series rows at random for testing?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'timeseriesforecasting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why avoid shuffling time series rows at random for testing?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Future data must not leak into training', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Why avoid shuffling time series rows at random for testing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Future data must not leak into training'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shuffling deletes timestamps', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Why avoid shuffling time series rows at random for testing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shuffling deletes timestamps'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Models cannot read dates', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Why avoid shuffling time series rows at random for testing?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Models cannot read dates'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why avoid shuffling time series rows at random for testing?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'timeseriesforecasting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why avoid shuffling time series rows at random for testing?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Future data must not leak into training', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Why avoid shuffling time series rows at random for testing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Future data must not leak into training'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shuffling deletes timestamps', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Why avoid shuffling time series rows at random for testing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shuffling deletes timestamps'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Models cannot read dates', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'Why avoid shuffling time series rows at random for testing?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Models cannot read dates'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A lag feature uses what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'timeseriesforecasting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A lag feature uses what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Earlier values of the series', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A lag feature uses what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Earlier values of the series'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated image pixels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A lag feature uses what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated image pixels'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A random password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A lag feature uses what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A random password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A lag feature uses what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'timeseriesforecasting'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A lag feature uses what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Earlier values of the series', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A lag feature uses what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Earlier values of the series'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unrelated image pixels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A lag feature uses what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unrelated image pixels'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A random password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'timeseriesforecasting'
  AND q.question_title = 'A lag feature uses what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A random password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'K-means clustering requires choosing what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'clusteringmethods'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'K-means clustering requires choosing what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of clusters', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'K-means clustering requires choosing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of clusters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'K-means clustering requires choosing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'K-means clustering requires choosing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The file extension'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'K-means clustering requires choosing what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'clusteringmethods'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'K-means clustering requires choosing what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of clusters', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'K-means clustering requires choosing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of clusters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'K-means clustering requires choosing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'K-means clustering requires choosing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The file extension'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A centroid represents what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'clusteringmethods'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A centroid represents what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The center of a cluster', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'A centroid represents what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The center of a cluster'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A missing value', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'A centroid represents what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A missing value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'A centroid represents what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A centroid represents what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'clusteringmethods'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A centroid represents what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The center of a cluster', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'A centroid represents what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The center of a cluster'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A missing value', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'A centroid represents what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A missing value'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'A centroid represents what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Hierarchical clustering builds what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'clusteringmethods'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Hierarchical clustering builds what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A tree of nested groups', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Hierarchical clustering builds what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A tree of nested groups'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single linear score', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Hierarchical clustering builds what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single linear score'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network cable map', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Hierarchical clustering builds what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network cable map'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Hierarchical clustering builds what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'clusteringmethods'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Hierarchical clustering builds what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A tree of nested groups', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Hierarchical clustering builds what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A tree of nested groups'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A single linear score', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Hierarchical clustering builds what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A single linear score'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network cable map', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Hierarchical clustering builds what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network cable map'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why run clustering more than once with different seeds?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'clusteringmethods'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why run clustering more than once with different seeds?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Results can depend on initialization', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Why run clustering more than once with different seeds?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Results can depend on initialization'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Clusters cannot be saved', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Why run clustering more than once with different seeds?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Clusters cannot be saved'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The algorithm ignores data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Why run clustering more than once with different seeds?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The algorithm ignores data'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why run clustering more than once with different seeds?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'clusteringmethods'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why run clustering more than once with different seeds?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Results can depend on initialization', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Why run clustering more than once with different seeds?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Results can depend on initialization'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Clusters cannot be saved', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Why run clustering more than once with different seeds?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Clusters cannot be saved'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The algorithm ignores data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Why run clustering more than once with different seeds?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The algorithm ignores data'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Silhouette score helps judge what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'clusteringmethods'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Silhouette score helps judge what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How well points fit their clusters', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Silhouette score helps judge what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How well points fit their clusters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU temperature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Silhouette score helps judge what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU temperature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The length of a filename', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Silhouette score helps judge what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The length of a filename'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Silhouette score helps judge what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'clusteringmethods'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Silhouette score helps judge what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How well points fit their clusters', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Silhouette score helps judge what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How well points fit their clusters'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU temperature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Silhouette score helps judge what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU temperature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The length of a filename', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'clusteringmethods'
  AND q.question_title = 'Silhouette score helps judge what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The length of a filename'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Dimensionality reduction does what to features?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'dimensionalityreduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Dimensionality reduction does what to features?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reduces how many input dimensions are used', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Dimensionality reduction does what to features?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reduces how many input dimensions are used'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Adds unlimited new labels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Dimensionality reduction does what to features?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Adds unlimited new labels'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the target always', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Dimensionality reduction does what to features?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the target always'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Dimensionality reduction does what to features?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'dimensionalityreduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Dimensionality reduction does what to features?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reduces how many input dimensions are used', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Dimensionality reduction does what to features?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reduces how many input dimensions are used'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Adds unlimited new labels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Dimensionality reduction does what to features?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Adds unlimited new labels'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Deletes the target always', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Dimensionality reduction does what to features?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Deletes the target always'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'PCA finds what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'dimensionalityreduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'PCA finds what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Directions of greatest variance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'PCA finds what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Directions of greatest variance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The longest filename', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'PCA finds what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The longest filename'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The brightest pixel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'PCA finds what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The brightest pixel'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'PCA finds what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'dimensionalityreduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'PCA finds what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Directions of greatest variance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'PCA finds what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Directions of greatest variance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The longest filename', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'PCA finds what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The longest filename'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The brightest pixel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'PCA finds what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The brightest pixel'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why visualize high-dimensional data in 2D?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'dimensionalityreduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why visualize high-dimensional data in 2D?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To inspect structure that is hard to see otherwise', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Why visualize high-dimensional data in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To inspect structure that is hard to see otherwise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase disk speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Why visualize high-dimensional data in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase disk speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the keyboard layout', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Why visualize high-dimensional data in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the keyboard layout'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why visualize high-dimensional data in 2D?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'dimensionalityreduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why visualize high-dimensional data in 2D?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To inspect structure that is hard to see otherwise', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Why visualize high-dimensional data in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To inspect structure that is hard to see otherwise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase disk speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Why visualize high-dimensional data in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase disk speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the keyboard layout', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Why visualize high-dimensional data in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the keyboard layout'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Too much reduction can do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'dimensionalityreduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Too much reduction can do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lose useful information', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Too much reduction can do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lose useful information'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create infinite accuracy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Too much reduction can do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create infinite accuracy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Remove the need for data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Too much reduction can do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Remove the need for data'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Too much reduction can do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'dimensionalityreduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Too much reduction can do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lose useful information', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Too much reduction can do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lose useful information'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create infinite accuracy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Too much reduction can do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create infinite accuracy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Remove the need for data', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Too much reduction can do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Remove the need for data'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Embeddings are a form of what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'dimensionalityreduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Embeddings are a form of what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Learned lower-dimensional representations', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Embeddings are a form of what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Learned lower-dimensional representations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Physical shipping labels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Embeddings are a form of what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Physical shipping labels'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Printer drivers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Embeddings are a form of what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Printer drivers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Embeddings are a form of what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'dimensionalityreduction'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Embeddings are a form of what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Learned lower-dimensional representations', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Embeddings are a form of what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Learned lower-dimensional representations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Physical shipping labels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Embeddings are a form of what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Physical shipping labels'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Printer drivers', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'dimensionalityreduction'
  AND q.question_title = 'Embeddings are a form of what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Printer drivers'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Transfer learning starts from what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'transferlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Transfer learning starts from what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A model already trained on another task', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Transfer learning starts from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A model already trained on another task'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An empty text file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Transfer learning starts from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An empty text file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A blank spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Transfer learning starts from what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A blank spreadsheet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Transfer learning starts from what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'transferlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Transfer learning starts from what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A model already trained on another task', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Transfer learning starts from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A model already trained on another task'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An empty text file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Transfer learning starts from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An empty text file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A blank spreadsheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Transfer learning starts from what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A blank spreadsheet'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why freeze early layers during fine-tuning?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'transferlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why freeze early layers during fine-tuning?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They already capture general features', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Why freeze early layers during fine-tuning?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They already capture general features'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Frozen layers use no memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Why freeze early layers during fine-tuning?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Frozen layers use no memory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They contain user passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Why freeze early layers during fine-tuning?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They contain user passwords'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why freeze early layers during fine-tuning?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'transferlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why freeze early layers during fine-tuning?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They already capture general features', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Why freeze early layers during fine-tuning?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They already capture general features'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Frozen layers use no memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Why freeze early layers during fine-tuning?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Frozen layers use no memory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'They contain user passwords', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Why freeze early layers during fine-tuning?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'They contain user passwords'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A small labeled dataset can still work if what is true?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'transferlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A small labeled dataset can still work if what is true?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The pretrained model is relevant to the task', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'A small labeled dataset can still work if what is true?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The pretrained model is relevant to the task'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The labels are random', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'A small labeled dataset can still work if what is true?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The labels are random'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The images are blank', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'A small labeled dataset can still work if what is true?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The images are blank'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A small labeled dataset can still work if what is true?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'transferlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A small labeled dataset can still work if what is true?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The pretrained model is relevant to the task', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'A small labeled dataset can still work if what is true?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The pretrained model is relevant to the task'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The labels are random', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'A small labeled dataset can still work if what is true?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The labels are random'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The images are blank', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'A small labeled dataset can still work if what is true?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The images are blank'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Fine-tuning updates what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'transferlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Fine-tuning updates what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Some or all model weights on new data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Fine-tuning updates what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Some or all model weights on new data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the monitor firmware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Fine-tuning updates what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the monitor firmware'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the folder icon', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Fine-tuning updates what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the folder icon'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Fine-tuning updates what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'transferlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Fine-tuning updates what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Some or all model weights on new data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Fine-tuning updates what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Some or all model weights on new data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the monitor firmware', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Fine-tuning updates what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the monitor firmware'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the folder icon', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Fine-tuning updates what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the folder icon'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Domain shift is a risk when the new data is what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'transferlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Domain shift is a risk when the new data is what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Different from the original training data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Domain shift is a risk when the new data is what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Different from the original training data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stored on a faster disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Domain shift is a risk when the new data is what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stored on a faster disk'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Named with capital letters', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Domain shift is a risk when the new data is what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Named with capital letters'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Domain shift is a risk when the new data is what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'transferlearning'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Domain shift is a risk when the new data is what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Different from the original training data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Domain shift is a risk when the new data is what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Different from the original training data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stored on a faster disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Domain shift is a risk when the new data is what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stored on a faster disk'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Named with capital letters', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'transferlearning'
  AND q.question_title = 'Domain shift is a risk when the new data is what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Named with capital letters'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A chatbot turn includes what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aichatbotdesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A chatbot turn includes what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user message and a system reply', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'A chatbot turn includes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user message and a system reply'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPU firmware flash', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'A chatbot turn includes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPU firmware flash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A disk format', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'A chatbot turn includes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A disk format'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A chatbot turn includes what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aichatbotdesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A chatbot turn includes what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A user message and a system reply', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'A chatbot turn includes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A user message and a system reply'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPU firmware flash', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'A chatbot turn includes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPU firmware flash'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A disk format', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'A chatbot turn includes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A disk format'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Conversation history helps the bot do what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aichatbotdesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Conversation history helps the bot do what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keep context across messages', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Conversation history helps the bot do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keep context across messages'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase screen brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Conversation history helps the bot do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase screen brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Change the Wi-Fi channel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Conversation history helps the bot do what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Change the Wi-Fi channel'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Conversation history helps the bot do what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aichatbotdesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Conversation history helps the bot do what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keep context across messages', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Conversation history helps the bot do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keep context across messages'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase screen brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Conversation history helps the bot do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase screen brightness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Change the Wi-Fi channel', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Conversation history helps the bot do what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Change the Wi-Fi channel'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why add a fallback reply?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aichatbotdesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why add a fallback reply?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Some requests will be unclear or unsupported', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Why add a fallback reply?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Some requests will be unclear or unsupported'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fallbacks delete user accounts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Why add a fallback reply?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fallbacks delete user accounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Bots cannot send text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Why add a fallback reply?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Bots cannot send text'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why add a fallback reply?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aichatbotdesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why add a fallback reply?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Some requests will be unclear or unsupported', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Why add a fallback reply?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Some requests will be unclear or unsupported'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Fallbacks delete user accounts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Why add a fallback reply?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Fallbacks delete user accounts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Bots cannot send text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Why add a fallback reply?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Bots cannot send text'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Intent detection tries to identify what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aichatbotdesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Intent detection tries to identify what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'What the user wants to do', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Intent detection tries to identify what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'What the user wants to do'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user''s shoe size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Intent detection tries to identify what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user''s shoe size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The server rack number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Intent detection tries to identify what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The server rack number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Intent detection tries to identify what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aichatbotdesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Intent detection tries to identify what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'What the user wants to do', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Intent detection tries to identify what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'What the user wants to do'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user''s shoe size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Intent detection tries to identify what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user''s shoe size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The server rack number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Intent detection tries to identify what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The server rack number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Escalating to a human is useful when what happens?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aichatbotdesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Escalating to a human is useful when what happens?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The bot is unsure or the issue is sensitive', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Escalating to a human is useful when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The bot is unsure or the issue is sensitive'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The chat window is resized', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Escalating to a human is useful when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The chat window is resized'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A log file is rotated', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Escalating to a human is useful when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A log file is rotated'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Escalating to a human is useful when what happens?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aichatbotdesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Escalating to a human is useful when what happens?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The bot is unsure or the issue is sensitive', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Escalating to a human is useful when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The bot is unsure or the issue is sensitive'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The chat window is resized', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Escalating to a human is useful when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The chat window is resized'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A log file is rotated', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aichatbotdesign'
  AND q.question_title = 'Escalating to a human is useful when what happens?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A log file is rotated'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Object detection finds what in an image?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'objectdetection'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Object detection finds what in an image?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Objects and their locations', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Object detection finds what in an image?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Objects and their locations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the average color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Object detection finds what in an image?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the average color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the file size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Object detection finds what in an image?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the file size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Object detection finds what in an image?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'objectdetection'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Object detection finds what in an image?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Objects and their locations', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Object detection finds what in an image?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Objects and their locations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the average color', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Object detection finds what in an image?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the average color'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the file size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Object detection finds what in an image?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the file size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A bounding box describes what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'objectdetection'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A bounding box describes what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The rectangle around a detected object', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'A bounding box describes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The rectangle around a detected object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The camera serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'A bounding box describes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The camera serial number'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The image copyright owner', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'A bounding box describes what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The image copyright owner'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A bounding box describes what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'objectdetection'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A bounding box describes what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The rectangle around a detected object', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'A bounding box describes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The rectangle around a detected object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The camera serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'A bounding box describes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The camera serial number'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The image copyright owner', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'A bounding box describes what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The image copyright owner'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Intersection over union measures what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'objectdetection'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Intersection over union measures what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Overlap between predicted and true boxes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Intersection over union measures what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Overlap between predicted and true boxes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU clock speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Intersection over union measures what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU clock speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Intersection over union measures what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Intersection over union measures what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'objectdetection'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Intersection over union measures what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Overlap between predicted and true boxes', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Intersection over union measures what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Overlap between predicted and true boxes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU clock speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Intersection over union measures what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU clock speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Intersection over union measures what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor size'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Non-maximum suppression removes what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'objectdetection'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Non-maximum suppression removes what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Duplicate overlapping detections', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Non-maximum suppression removes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Duplicate overlapping detections'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All color channels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Non-maximum suppression removes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All color channels'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The training labels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Non-maximum suppression removes what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The training labels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Non-maximum suppression removes what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'objectdetection'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Non-maximum suppression removes what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Duplicate overlapping detections', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Non-maximum suppression removes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Duplicate overlapping detections'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'All color channels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Non-maximum suppression removes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'All color channels'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The training labels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Non-maximum suppression removes what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The training labels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why include background examples in detection training?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'objectdetection'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why include background examples in detection training?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So the model learns what is not an object', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Why include background examples in detection training?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So the model learns what is not an object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Backgrounds cannot be photographed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Why include background examples in detection training?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Backgrounds cannot be photographed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Labels are optional forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Why include background examples in detection training?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Labels are optional forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why include background examples in detection training?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'objectdetection'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why include background examples in detection training?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So the model learns what is not an object', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Why include background examples in detection training?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So the model learns what is not an object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Backgrounds cannot be photographed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Why include background examples in detection training?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Backgrounds cannot be photographed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Labels are optional forever', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'objectdetection'
  AND q.question_title = 'Why include background examples in detection training?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Labels are optional forever'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An embedding represents an item as what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'embeddingsvectors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An embedding represents an item as what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A numeric vector', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'An embedding represents an item as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A numeric vector'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A printed barcode only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'An embedding represents an item as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A printed barcode only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A folder name only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'An embedding represents an item as what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A folder name only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An embedding represents an item as what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'embeddingsvectors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An embedding represents an item as what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A numeric vector', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'An embedding represents an item as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A numeric vector'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A printed barcode only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'An embedding represents an item as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A printed barcode only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A folder name only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'An embedding represents an item as what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A folder name only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Similar items should have embeddings that are what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'embeddingsvectors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Similar items should have embeddings that are what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Close together in vector space', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Similar items should have embeddings that are what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Close together in vector space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always identical to zero', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Similar items should have embeddings that are what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always identical to zero'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stored as images', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Similar items should have embeddings that are what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stored as images'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Similar items should have embeddings that are what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'embeddingsvectors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Similar items should have embeddings that are what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Close together in vector space', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Similar items should have embeddings that are what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Close together in vector space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Always identical to zero', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Similar items should have embeddings that are what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Always identical to zero'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stored as images', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Similar items should have embeddings that are what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stored as images'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Cosine similarity compares vectors by what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'embeddingsvectors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Cosine similarity compares vectors by what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The angle between them', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Cosine similarity compares vectors by what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The angle between them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Their file size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Cosine similarity compares vectors by what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Their file size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Their creation date', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Cosine similarity compares vectors by what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Their creation date'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Cosine similarity compares vectors by what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'embeddingsvectors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Cosine similarity compares vectors by what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The angle between them', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Cosine similarity compares vectors by what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The angle between them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Their file size', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Cosine similarity compares vectors by what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Their file size'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Their creation date', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Cosine similarity compares vectors by what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Their creation date'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why normalize embedding vectors?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'embeddingsvectors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why normalize embedding vectors?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To make distance comparisons more consistent', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Why normalize embedding vectors?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To make distance comparisons more consistent'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the font', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Why normalize embedding vectors?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the font'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To delete dimensions at random', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Why normalize embedding vectors?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To delete dimensions at random'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why normalize embedding vectors?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'embeddingsvectors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why normalize embedding vectors?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To make distance comparisons more consistent', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Why normalize embedding vectors?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To make distance comparisons more consistent'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To change the font', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Why normalize embedding vectors?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To change the font'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To delete dimensions at random', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Why normalize embedding vectors?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To delete dimensions at random'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Nearest-neighbor search finds what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'embeddingsvectors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Nearest-neighbor search finds what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The closest stored vectors to a query', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Nearest-neighbor search finds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The closest stored vectors to a query'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The oldest log file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Nearest-neighbor search finds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The oldest log file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The longest password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Nearest-neighbor search finds what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The longest password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Nearest-neighbor search finds what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'embeddingsvectors'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Nearest-neighbor search finds what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The closest stored vectors to a query', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Nearest-neighbor search finds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The closest stored vectors to a query'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The oldest log file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Nearest-neighbor search finds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The oldest log file'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The longest password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'embeddingsvectors'
  AND q.question_title = 'Nearest-neighbor search finds what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The longest password'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Learning to rank orders results by what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aisearchranking'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Learning to rank orders results by what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Predicted relevance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Learning to rank orders results by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Predicted relevance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Random file names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Learning to rank orders results by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Random file names'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cable length', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Learning to rank orders results by what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cable length'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Learning to rank orders results by what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aisearchranking'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Learning to rank orders results by what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Predicted relevance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Learning to rank orders results by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Predicted relevance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Random file names', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Learning to rank orders results by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Random file names'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Cable length', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Learning to rank orders results by what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Cable length'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A relevance label tells the model what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aisearchranking'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A relevance label tells the model what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How useful a result is for a query', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'A relevance label tells the model what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How useful a result is for a query'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The server room temperature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'A relevance label tells the model what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The server room temperature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The font of the page', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'A relevance label tells the model what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The font of the page'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A relevance label tells the model what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aisearchranking'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A relevance label tells the model what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'How useful a result is for a query', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'A relevance label tells the model what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'How useful a result is for a query'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The server room temperature', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'A relevance label tells the model what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The server room temperature'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The font of the page', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'A relevance label tells the model what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The font of the page'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why log clicks carefully when training rankers?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aisearchranking'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why log clicks carefully when training rankers?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Clicks are a noisy signal of usefulness', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Why log clicks carefully when training rankers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Clicks are a noisy signal of usefulness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Clicks always mean a perfect result', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Why log clicks carefully when training rankers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Clicks always mean a perfect result'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Logs cannot be stored', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Why log clicks carefully when training rankers?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Logs cannot be stored'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why log clicks carefully when training rankers?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aisearchranking'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why log clicks carefully when training rankers?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Clicks are a noisy signal of usefulness', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Why log clicks carefully when training rankers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Clicks are a noisy signal of usefulness'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Clicks always mean a perfect result', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Why log clicks carefully when training rankers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Clicks always mean a perfect result'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Logs cannot be stored', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Why log clicks carefully when training rankers?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Logs cannot be stored'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'NDCG is a metric for what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aisearchranking'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'NDCG is a metric for what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ranking quality with graded relevance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'NDCG is a metric for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ranking quality with graded relevance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk fragmentation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'NDCG is a metric for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk fragmentation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Image brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'NDCG is a metric for what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Image brightness'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'NDCG is a metric for what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aisearchranking'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'NDCG is a metric for what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ranking quality with graded relevance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'NDCG is a metric for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ranking quality with graded relevance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk fragmentation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'NDCG is a metric for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk fragmentation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Image brightness', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'NDCG is a metric for what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Image brightness'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Query understanding tries to infer what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aisearchranking'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Query understanding tries to infer what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'What the searcher is looking for', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Query understanding tries to infer what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'What the searcher is looking for'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user''s home address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Query understanding tries to infer what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user''s home address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Query understanding tries to infer what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU serial number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Query understanding tries to infer what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aisearchranking'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Query understanding tries to infer what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'What the searcher is looking for', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Query understanding tries to infer what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'What the searcher is looking for'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The user''s home address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Query understanding tries to infer what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The user''s home address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aisearchranking'
  AND q.question_title = 'Query understanding tries to infer what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU serial number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A model card documents what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'responsibleai'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A model card documents what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Intended use, limits, and evaluation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'A model card documents what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Intended use, limits, and evaluation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office seating chart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'A model card documents what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office seating chart'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The printer toner level', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'A model card documents what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The printer toner level'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A model card documents what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'responsibleai'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A model card documents what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Intended use, limits, and evaluation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'A model card documents what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Intended use, limits, and evaluation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office seating chart', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'A model card documents what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office seating chart'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The printer toner level', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'A model card documents what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The printer toner level'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why restrict a model from high-stakes use without review?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'responsibleai'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why restrict a model from high-stakes use without review?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Errors can harm people', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Why restrict a model from high-stakes use without review?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Errors can harm people'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Models cannot make mistakes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Why restrict a model from high-stakes use without review?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Models cannot make mistakes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Review always slows fans', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Why restrict a model from high-stakes use without review?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Review always slows fans'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why restrict a model from high-stakes use without review?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'responsibleai'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why restrict a model from high-stakes use without review?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Errors can harm people', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Why restrict a model from high-stakes use without review?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Errors can harm people'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Models cannot make mistakes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Why restrict a model from high-stakes use without review?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Models cannot make mistakes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Review always slows fans', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Why restrict a model from high-stakes use without review?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Review always slows fans'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Access control around training data protects what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'responsibleai'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Access control around training data protects what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sensitive information', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Access control around training data protects what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sensitive information'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The desktop wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Access control around training data protects what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The desktop wallpaper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The keyboard backlight', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Access control around training data protects what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The keyboard backlight'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Access control around training data protects what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'responsibleai'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Access control around training data protects what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sensitive information', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Access control around training data protects what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sensitive information'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The desktop wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Access control around training data protects what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The desktop wallpaper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The keyboard backlight', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Access control around training data protects what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The keyboard backlight'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An incident process is needed when a deployed model does what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'responsibleai'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An incident process is needed when a deployed model does what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Causes unexpected harm or failure', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'An incident process is needed when a deployed model does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Causes unexpected harm or failure'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Finishes a batch job', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'An incident process is needed when a deployed model does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Finishes a batch job'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Saves a checkpoint', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'An incident process is needed when a deployed model does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Saves a checkpoint'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An incident process is needed when a deployed model does what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'responsibleai'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An incident process is needed when a deployed model does what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Causes unexpected harm or failure', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'An incident process is needed when a deployed model does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Causes unexpected harm or failure'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Finishes a batch job', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'An incident process is needed when a deployed model does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Finishes a batch job'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Saves a checkpoint', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'An incident process is needed when a deployed model does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Saves a checkpoint'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Human override matters when automated decisions affect what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'responsibleai'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Human override matters when automated decisions affect what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rights, safety, or access', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Human override matters when automated decisions affect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rights, safety, or access'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only icon colors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Human override matters when automated decisions affect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only icon colors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only log rotation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Human override matters when automated decisions affect what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only log rotation'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Human override matters when automated decisions affect what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'responsibleai'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Human override matters when automated decisions affect what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rights, safety, or access', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Human override matters when automated decisions affect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rights, safety, or access'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only icon colors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Human override matters when automated decisions affect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only icon colors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only log rotation', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'responsibleai'
  AND q.question_title = 'Human override matters when automated decisions affect what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only log rotation'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Fine-tuning adapts a pretrained model using what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'finetuningmodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Fine-tuning adapts a pretrained model using what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Additional task-specific examples', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Fine-tuning adapts a pretrained model using what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Additional task-specific examples'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only random noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Fine-tuning adapts a pretrained model using what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only random noise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only empty prompts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Fine-tuning adapts a pretrained model using what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only empty prompts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Fine-tuning adapts a pretrained model using what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'finetuningmodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Fine-tuning adapts a pretrained model using what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Additional task-specific examples', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Fine-tuning adapts a pretrained model using what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Additional task-specific examples'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only random noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Fine-tuning adapts a pretrained model using what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only random noise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only empty prompts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Fine-tuning adapts a pretrained model using what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only empty prompts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A lower learning rate is often used in fine-tuning to do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'finetuningmodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A lower learning rate is often used in fine-tuning to do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Avoid destroying useful pretrained weights', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'A lower learning rate is often used in fine-tuning to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Avoid destroying useful pretrained weights'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase the image resolution', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'A lower learning rate is often used in fine-tuning to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase the image resolution'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete the optimizer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'A lower learning rate is often used in fine-tuning to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete the optimizer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A lower learning rate is often used in fine-tuning to do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'finetuningmodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A lower learning rate is often used in fine-tuning to do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Avoid destroying useful pretrained weights', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'A lower learning rate is often used in fine-tuning to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Avoid destroying useful pretrained weights'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increase the image resolution', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'A lower learning rate is often used in fine-tuning to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increase the image resolution'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delete the optimizer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'A lower learning rate is often used in fine-tuning to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delete the optimizer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Instruction tuning teaches a model to do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'finetuningmodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Instruction tuning teaches a model to do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Follow written tasks more reliably', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Instruction tuning teaches a model to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Follow written tasks more reliably'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ignore all prompts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Instruction tuning teaches a model to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ignore all prompts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Format the disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Instruction tuning teaches a model to do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Format the disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Instruction tuning teaches a model to do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'finetuningmodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Instruction tuning teaches a model to do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Follow written tasks more reliably', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Instruction tuning teaches a model to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Follow written tasks more reliably'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ignore all prompts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Instruction tuning teaches a model to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ignore all prompts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Format the disk', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Instruction tuning teaches a model to do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Format the disk'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep a validation split during fine-tuning?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'finetuningmodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep a validation split during fine-tuning?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To watch for overfitting', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Why keep a validation split during fine-tuning?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To watch for overfitting'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase fan speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Why keep a validation split during fine-tuning?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase fan speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To rename checkpoints', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Why keep a validation split during fine-tuning?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To rename checkpoints'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why keep a validation split during fine-tuning?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'finetuningmodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why keep a validation split during fine-tuning?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To watch for overfitting', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Why keep a validation split during fine-tuning?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To watch for overfitting'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To increase fan speed', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Why keep a validation split during fine-tuning?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To increase fan speed'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To rename checkpoints', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Why keep a validation split during fine-tuning?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To rename checkpoints'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Catastrophic forgetting means the model does what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'finetuningmodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Catastrophic forgetting means the model does what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Loses earlier skills after new training', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Catastrophic forgetting means the model does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Loses earlier skills after new training'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Gains infinite accuracy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Catastrophic forgetting means the model does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Gains infinite accuracy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stops using memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Catastrophic forgetting means the model does what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stops using memory'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Catastrophic forgetting means the model does what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'finetuningmodels'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Catastrophic forgetting means the model does what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Loses earlier skills after new training', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Catastrophic forgetting means the model does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Loses earlier skills after new training'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Gains infinite accuracy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Catastrophic forgetting means the model does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Gains infinite accuracy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Stops using memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'finetuningmodels'
  AND q.question_title = 'Catastrophic forgetting means the model does what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Stops using memory'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An AI agent can do more than chat by doing what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiagentstools'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An AI agent can do more than chat by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Calling tools or taking actions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'An AI agent can do more than chat by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Calling tools or taking actions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only changing the wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'An AI agent can do more than chat by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only changing the wallpaper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only sorting a folder', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'An AI agent can do more than chat by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only sorting a folder'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'An AI agent can do more than chat by doing what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiagentstools'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'An AI agent can do more than chat by doing what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Calling tools or taking actions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'An AI agent can do more than chat by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Calling tools or taking actions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only changing the wallpaper', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'An AI agent can do more than chat by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only changing the wallpaper'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only sorting a folder', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'An AI agent can do more than chat by doing what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only sorting a folder'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A tool schema tells the agent what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiagentstools'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A tool schema tells the agent what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Which actions it can call and with which arguments', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A tool schema tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Which actions it can call and with which arguments'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office Wi-Fi password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A tool schema tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office Wi-Fi password'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A tool schema tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor serial number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A tool schema tells the agent what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiagentstools'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A tool schema tells the agent what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Which actions it can call and with which arguments', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A tool schema tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Which actions it can call and with which arguments'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The office Wi-Fi password', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A tool schema tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The office Wi-Fi password'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A tool schema tells the agent what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor serial number'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why confirm before an agent takes a destructive action?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiagentstools'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why confirm before an agent takes a destructive action?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mistakes can be hard to undo', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Why confirm before an agent takes a destructive action?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mistakes can be hard to undo'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Agents never make mistakes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Why confirm before an agent takes a destructive action?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Agents never make mistakes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Confirmations delete logs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Why confirm before an agent takes a destructive action?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Confirmations delete logs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why confirm before an agent takes a destructive action?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiagentstools'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why confirm before an agent takes a destructive action?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mistakes can be hard to undo', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Why confirm before an agent takes a destructive action?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mistakes can be hard to undo'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Agents never make mistakes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Why confirm before an agent takes a destructive action?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Agents never make mistakes'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Confirmations delete logs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Why confirm before an agent takes a destructive action?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Confirmations delete logs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A planner loop lets an agent do what?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiagentstools'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A planner loop lets an agent do what?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Break a goal into steps and check results', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A planner loop lets an agent do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Break a goal into steps and check results'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ignore the user''s request', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A planner loop lets an agent do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ignore the user''s request'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable all tools', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A planner loop lets an agent do what?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable all tools'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'A planner loop lets an agent do what?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiagentstools'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'A planner loop lets an agent do what?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Break a goal into steps and check results', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A planner loop lets an agent do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Break a goal into steps and check results'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ignore the user''s request', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A planner loop lets an agent do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ignore the user''s request'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disable all tools', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'A planner loop lets an agent do what?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disable all tools'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Logging agent actions helps with what?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiagentstools'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Logging agent actions helps with what?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Debugging and accountability', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Logging agent actions helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Debugging and accountability'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increasing fan noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Logging agent actions helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increasing fan noise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hiding failures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Logging agent actions helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hiding failures'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Logging agent actions helps with what?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'ai'
WHERE co.course_name = 'aiagentstools'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Logging agent actions helps with what?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Debugging and accountability', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Logging agent actions helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Debugging and accountability'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Increasing fan noise', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Logging agent actions helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Increasing fan noise'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hiding failures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'aiagentstools'
  AND q.question_title = 'Logging agent actions helps with what?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hiding failures'
);

UPDATE course
SET trending = 1
WHERE course_name IN ('aimlintro', 'deeplearningfundamentals', 'generativeaiintro', 'largelanguagemodels', 'computervisionbasics');

