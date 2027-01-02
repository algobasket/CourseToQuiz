-- Add more Game Development courses without removing users, subscriptions, or quiz attempts.
USE course2quiz;

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Motion Graphics', 'motiongraphics', c.id, 'assets/img/course/motiongraphics_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'motiongraphics');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Computer Graphics', 'computergraphics', c.id, 'assets/img/course/computergraphics_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'computergraphics');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'C++ for Gaming', 'cppgaming', c.id, 'assets/img/course/cppgaming_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'cppgaming');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Three.js', 'threejs', c.id, 'assets/img/course/threejs_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'threejs');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Web Games', 'webgames', c.id, 'assets/img/course/webgames_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'webgames');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Mobile Games', 'mobilegames', c.id, 'assets/img/course/mobilegames_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'mobilegames');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Game Physics', 'gamephysics', c.id, 'assets/img/course/gamephysics_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'gamephysics');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Level Design', 'leveldesign', c.id, 'assets/img/course/leveldesign_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'leveldesign');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Pixel Art', 'pixelart', c.id, 'assets/img/course/pixelart_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'pixelart');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Blender for Games', 'blenderforgames', c.id, 'assets/img/course/blenderforgames_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'blenderforgames');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Game Shaders', 'gameshaders', c.id, 'assets/img/course/gameshaders_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'gameshaders');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Game Audio', 'gameaudio', c.id, 'assets/img/course/gameaudio_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'gameaudio');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Multiplayer Games', 'multiplayergames', c.id, 'assets/img/course/multiplayergames_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'multiplayergames');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Phaser', 'phaser', c.id, 'assets/img/course/phaser_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'phaser');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Character Animation', 'characteranimation', c.id, 'assets/img/course/characteranimation_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'characteranimation');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Narrative Design', 'narrativedesign', c.id, 'assets/img/course/narrativedesign_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'narrativedesign');

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a keyframe mark on a motion graphics timeline?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'motiongraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a keyframe mark on a motion graphics timeline?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A property value at a specific time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a keyframe mark on a motion graphics timeline?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A property value at a specific time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled shader binary', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a keyframe mark on a motion graphics timeline?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled shader binary'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D collision mesh', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a keyframe mark on a motion graphics timeline?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D collision mesh'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a keyframe mark on a motion graphics timeline?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'motiongraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a keyframe mark on a motion graphics timeline?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A property value at a specific time', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a keyframe mark on a motion graphics timeline?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A property value at a specific time'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled shader binary', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a keyframe mark on a motion graphics timeline?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled shader binary'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D collision mesh', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a keyframe mark on a motion graphics timeline?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D collision mesh'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which property is commonly animated to fade a title on screen?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'motiongraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which property is commonly animated to fade a title on screen?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Opacity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which property is commonly animated to fade a title on screen?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Opacity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Polygon count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which property is commonly animated to fade a title on screen?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Polygon count'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio sample rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which property is commonly animated to fade a title on screen?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio sample rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which property is commonly animated to fade a title on screen?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'motiongraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which property is commonly animated to fade a title on screen?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Opacity', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which property is commonly animated to fade a title on screen?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Opacity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Polygon count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which property is commonly animated to fade a title on screen?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Polygon count'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio sample rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which property is commonly animated to fade a title on screen?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio sample rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is easing used for in motion graphics?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'motiongraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is easing used for in motion graphics?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Controlling how an animation speeds up or slows down', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What is easing used for in motion graphics?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Controlling how an animation speeds up or slows down'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing video files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What is easing used for in motion graphics?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing video files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mixing two audio tracks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What is easing used for in motion graphics?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mixing two audio tracks'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is easing used for in motion graphics?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'motiongraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is easing used for in motion graphics?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Controlling how an animation speeds up or slows down', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What is easing used for in motion graphics?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Controlling how an animation speeds up or slows down'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing video files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What is easing used for in motion graphics?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing video files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mixing two audio tracks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What is easing used for in motion graphics?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mixing two audio tracks'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a motion path typically guide?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'motiongraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a motion path typically guide?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The route an animated object follows', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a motion path typically guide?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The route an animated object follows'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The bitrate of an exported clip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a motion path typically guide?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The bitrate of an exported clip'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The folder structure of a project', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a motion path typically guide?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The folder structure of a project'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a motion path typically guide?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'motiongraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a motion path typically guide?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The route an animated object follows', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a motion path typically guide?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The route an animated object follows'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The bitrate of an exported clip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a motion path typically guide?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The bitrate of an exported clip'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The folder structure of a project', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'What does a motion path typically guide?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The folder structure of a project'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which composition setting most directly affects how smooth on-screen motion looks?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'motiongraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which composition setting most directly affects how smooth on-screen motion looks?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Frame rate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which composition setting most directly affects how smooth on-screen motion looks?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Frame rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hard drive color profile', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which composition setting most directly affects how smooth on-screen motion looks?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hard drive color profile'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Font license type', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which composition setting most directly affects how smooth on-screen motion looks?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Font license type'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which composition setting most directly affects how smooth on-screen motion looks?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'motiongraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which composition setting most directly affects how smooth on-screen motion looks?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Frame rate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which composition setting most directly affects how smooth on-screen motion looks?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Frame rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hard drive color profile', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which composition setting most directly affects how smooth on-screen motion looks?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hard drive color profile'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Font license type', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'motiongraphics'
  AND q.question_title = 'Which composition setting most directly affects how smooth on-screen motion looks?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Font license type'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a pixel in computer graphics?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'computergraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a pixel in computer graphics?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The smallest addressable element of a raster image', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is a pixel in computer graphics?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The smallest addressable element of a raster image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D bone in a skeleton', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is a pixel in computer graphics?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D bone in a skeleton'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled game script', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is a pixel in computer graphics?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled game script'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a pixel in computer graphics?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'computergraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a pixel in computer graphics?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The smallest addressable element of a raster image', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is a pixel in computer graphics?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The smallest addressable element of a raster image'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D bone in a skeleton', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is a pixel in computer graphics?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D bone in a skeleton'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled game script', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is a pixel in computer graphics?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled game script'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a vertex store in a 3D mesh?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'computergraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a vertex store in a 3D mesh?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A point position in space', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a vertex store in a 3D mesh?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A point position in space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only an audio waveform', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a vertex store in a 3D mesh?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only an audio waveform'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A player high score', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a vertex store in a 3D mesh?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A player high score'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a vertex store in a 3D mesh?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'computergraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a vertex store in a 3D mesh?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A point position in space', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a vertex store in a 3D mesh?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A point position in space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only an audio waveform', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a vertex store in a 3D mesh?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only an audio waveform'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A player high score', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a vertex store in a 3D mesh?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A player high score'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is rasterization?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'computergraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is rasterization?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Converting geometry into pixels', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is rasterization?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Converting geometry into pixels'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypting texture files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is rasterization?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypting texture files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Recording microphone input', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is rasterization?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Recording microphone input'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is rasterization?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'computergraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is rasterization?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Converting geometry into pixels', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is rasterization?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Converting geometry into pixels'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypting texture files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is rasterization?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypting texture files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Recording microphone input', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What is rasterization?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Recording microphone input'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which color model is commonly used for on-screen graphics?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'computergraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which color model is commonly used for on-screen graphics?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'RGB', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'Which color model is commonly used for on-screen graphics?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'RGB'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MIDI', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'Which color model is commonly used for on-screen graphics?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MIDI'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SQL', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'Which color model is commonly used for on-screen graphics?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SQL'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which color model is commonly used for on-screen graphics?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'computergraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which color model is commonly used for on-screen graphics?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'RGB', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'Which color model is commonly used for on-screen graphics?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'RGB'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'MIDI', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'Which color model is commonly used for on-screen graphics?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'MIDI'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SQL', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'Which color model is commonly used for on-screen graphics?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SQL'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a transformation matrix typically apply to 3D points?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'computergraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a transformation matrix typically apply to 3D points?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Translation, rotation, or scale', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a transformation matrix typically apply to 3D points?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Translation, rotation, or scale'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'File compression', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a transformation matrix typically apply to 3D points?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'File compression'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network routing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a transformation matrix typically apply to 3D points?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network routing'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a transformation matrix typically apply to 3D points?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'computergraphics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a transformation matrix typically apply to 3D points?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Translation, rotation, or scale', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a transformation matrix typically apply to 3D points?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Translation, rotation, or scale'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'File compression', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a transformation matrix typically apply to 3D points?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'File compression'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network routing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'computergraphics'
  AND q.question_title = 'What does a transformation matrix typically apply to 3D points?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network routing'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which C++ feature lets a derived class reuse and extend a base class?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'cppgaming'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which C++ feature lets a derived class reuse and extend a base class?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Inheritance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which C++ feature lets a derived class reuse and extend a base class?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Inheritance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CSS cascading', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which C++ feature lets a derived class reuse and extend a base class?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CSS cascading'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lua tables', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which C++ feature lets a derived class reuse and extend a base class?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lua tables'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which C++ feature lets a derived class reuse and extend a base class?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'cppgaming'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which C++ feature lets a derived class reuse and extend a base class?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Inheritance', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which C++ feature lets a derived class reuse and extend a base class?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Inheritance'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'CSS cascading', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which C++ feature lets a derived class reuse and extend a base class?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'CSS cascading'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lua tables', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which C++ feature lets a derived class reuse and extend a base class?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lua tables'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a C++ pointer store?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'cppgaming'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a C++ pointer store?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A memory address', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What does a C++ pointer store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A memory address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A sprite sheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What does a C++ pointer store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A sprite sheet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An audio clip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What does a C++ pointer store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An audio clip'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a C++ pointer store?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'cppgaming'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a C++ pointer store?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A memory address', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What does a C++ pointer store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A memory address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A sprite sheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What does a C++ pointer store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A sprite sheet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An audio clip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What does a C++ pointer store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An audio clip'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do game loops often avoid frequent heap allocation?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'cppgaming'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do game loops often avoid frequent heap allocation?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Allocations can cause hitches and fragmentation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Why do game loops often avoid frequent heap allocation?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Allocations can cause hitches and fragmentation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'C++ cannot allocate memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Why do game loops often avoid frequent heap allocation?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'C++ cannot allocate memory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compilers reject new in games', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Why do game loops often avoid frequent heap allocation?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compilers reject new in games'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do game loops often avoid frequent heap allocation?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'cppgaming'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do game loops often avoid frequent heap allocation?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Allocations can cause hitches and fragmentation', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Why do game loops often avoid frequent heap allocation?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Allocations can cause hitches and fragmentation'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'C++ cannot allocate memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Why do game loops often avoid frequent heap allocation?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'C++ cannot allocate memory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compilers reject new in games', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Why do game loops often avoid frequent heap allocation?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compilers reject new in games'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which keyword defines a compile-time constant in modern C++?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'cppgaming'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which keyword defines a compile-time constant in modern C++?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'constexpr', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which keyword defines a compile-time constant in modern C++?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'constexpr'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'var', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which keyword defines a compile-time constant in modern C++?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'var'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'let', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which keyword defines a compile-time constant in modern C++?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'let'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which keyword defines a compile-time constant in modern C++?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'cppgaming'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which keyword defines a compile-time constant in modern C++?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'constexpr', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which keyword defines a compile-time constant in modern C++?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'constexpr'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'var', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which keyword defines a compile-time constant in modern C++?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'var'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'let', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'Which keyword defines a compile-time constant in modern C++?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'let'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a common role of a header file in a C++ game project?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'cppgaming'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a common role of a header file in a C++ game project?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Declaring classes and functions used by source files', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What is a common role of a header file in a C++ game project?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Declaring classes and functions used by source files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Storing cooked textures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What is a common role of a header file in a C++ game project?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Storing cooked textures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Saving player progress', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What is a common role of a header file in a C++ game project?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Saving player progress'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a common role of a header file in a C++ game project?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'cppgaming'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a common role of a header file in a C++ game project?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Declaring classes and functions used by source files', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What is a common role of a header file in a C++ game project?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Declaring classes and functions used by source files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Storing cooked textures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What is a common role of a header file in a C++ game project?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Storing cooked textures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Saving player progress', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'cppgaming'
  AND q.question_title = 'What is a common role of a header file in a C++ game project?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Saving player progress'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a Three.js Scene hold?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'threejs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a Three.js Scene hold?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The objects, lights, and cameras that will be rendered', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does a Three.js Scene hold?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The objects, lights, and cameras that will be rendered'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only HTML form fields', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does a Three.js Scene hold?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only HTML form fields'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled native binary', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does a Three.js Scene hold?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled native binary'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a Three.js Scene hold?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'threejs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a Three.js Scene hold?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The objects, lights, and cameras that will be rendered', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does a Three.js Scene hold?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The objects, lights, and cameras that will be rendered'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only HTML form fields', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does a Three.js Scene hold?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only HTML form fields'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled native binary', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does a Three.js Scene hold?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled native binary'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Three.js object draws the scene from a viewpoint?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'threejs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Three.js object draws the scene from a viewpoint?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Camera', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which Three.js object draws the scene from a viewpoint?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Camera'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mixer only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which Three.js object draws the scene from a viewpoint?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mixer only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'AudioListener alone', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which Three.js object draws the scene from a viewpoint?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'AudioListener alone'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Three.js object draws the scene from a viewpoint?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'threejs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Three.js object draws the scene from a viewpoint?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Camera', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which Three.js object draws the scene from a viewpoint?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Camera'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mixer only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which Three.js object draws the scene from a viewpoint?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mixer only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'AudioListener alone', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which Three.js object draws the scene from a viewpoint?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'AudioListener alone'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Mesh in Three.js made from?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'threejs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Mesh in Three.js made from?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A geometry plus a material', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What is a Mesh in Three.js made from?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A geometry plus a material'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A CSS stylesheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What is a Mesh in Three.js made from?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A CSS stylesheet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A WebSocket connection', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What is a Mesh in Three.js made from?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A WebSocket connection'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Mesh in Three.js made from?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'threejs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Mesh in Three.js made from?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A geometry plus a material', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What is a Mesh in Three.js made from?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A geometry plus a material'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A CSS stylesheet', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What is a Mesh in Three.js made from?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A CSS stylesheet'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A WebSocket connection', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What is a Mesh in Three.js made from?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A WebSocket connection'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which renderer is the usual choice for drawing Three.js scenes in the browser?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'threejs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which renderer is the usual choice for drawing Three.js scenes in the browser?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'WebGLRenderer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which renderer is the usual choice for drawing Three.js scenes in the browser?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'WebGLRenderer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Canvas 2D only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which renderer is the usual choice for drawing Three.js scenes in the browser?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Canvas 2D only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'PDFRenderer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which renderer is the usual choice for drawing Three.js scenes in the browser?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'PDFRenderer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which renderer is the usual choice for drawing Three.js scenes in the browser?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'threejs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which renderer is the usual choice for drawing Three.js scenes in the browser?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'WebGLRenderer', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which renderer is the usual choice for drawing Three.js scenes in the browser?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'WebGLRenderer'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Canvas 2D only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which renderer is the usual choice for drawing Three.js scenes in the browser?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Canvas 2D only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'PDFRenderer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'Which renderer is the usual choice for drawing Three.js scenes in the browser?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'PDFRenderer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does requestAnimationFrame typically drive in a Three.js app?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'threejs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does requestAnimationFrame typically drive in a Three.js app?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The render loop that updates and redraws the scene', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does requestAnimationFrame typically drive in a Three.js app?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The render loop that updates and redraws the scene'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Database migrations', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does requestAnimationFrame typically drive in a Three.js app?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Database migrations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Server-side routing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does requestAnimationFrame typically drive in a Three.js app?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Server-side routing'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does requestAnimationFrame typically drive in a Three.js app?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'threejs'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does requestAnimationFrame typically drive in a Three.js app?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The render loop that updates and redraws the scene', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does requestAnimationFrame typically drive in a Three.js app?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The render loop that updates and redraws the scene'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Database migrations', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does requestAnimationFrame typically drive in a Three.js app?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Database migrations'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Server-side routing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'threejs'
  AND q.question_title = 'What does requestAnimationFrame typically drive in a Three.js app?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Server-side routing'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which browser API is commonly used to draw 2D web games?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'webgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which browser API is commonly used to draw 2D web games?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Canvas', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which browser API is commonly used to draw 2D web games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Canvas'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SMTP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which browser API is commonly used to draw 2D web games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SMTP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'FTP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which browser API is commonly used to draw 2D web games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'FTP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which browser API is commonly used to draw 2D web games?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'webgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which browser API is commonly used to draw 2D web games?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Canvas', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which browser API is commonly used to draw 2D web games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Canvas'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'SMTP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which browser API is commonly used to draw 2D web games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'SMTP'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'FTP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which browser API is commonly used to draw 2D web games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'FTP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does requestAnimationFrame help a web game do?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'webgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does requestAnimationFrame help a web game do?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Schedule updates in sync with the display refresh', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What does requestAnimationFrame help a web game do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Schedule updates in sync with the display refresh'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compile C++ shaders', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What does requestAnimationFrame help a web game do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compile C++ shaders'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Host a database', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What does requestAnimationFrame help a web game do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Host a database'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does requestAnimationFrame help a web game do?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'webgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does requestAnimationFrame help a web game do?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Schedule updates in sync with the display refresh', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What does requestAnimationFrame help a web game do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Schedule updates in sync with the display refresh'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compile C++ shaders', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What does requestAnimationFrame help a web game do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compile C++ shaders'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Host a database', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What does requestAnimationFrame help a web game do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Host a database'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do many web games keep game state separate from DOM updates?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'webgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do many web games keep game state separate from DOM updates?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Frequent DOM writes can hurt frame rate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Why do many web games keep game state separate from DOM updates?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Frequent DOM writes can hurt frame rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The DOM cannot display text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Why do many web games keep game state separate from DOM updates?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The DOM cannot display text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Browsers forbid JavaScript objects', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Why do many web games keep game state separate from DOM updates?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Browsers forbid JavaScript objects'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do many web games keep game state separate from DOM updates?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'webgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do many web games keep game state separate from DOM updates?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Frequent DOM writes can hurt frame rate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Why do many web games keep game state separate from DOM updates?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Frequent DOM writes can hurt frame rate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The DOM cannot display text', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Why do many web games keep game state separate from DOM updates?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The DOM cannot display text'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Browsers forbid JavaScript objects', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Why do many web games keep game state separate from DOM updates?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Browsers forbid JavaScript objects'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which input events are typical for browser games?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'webgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which input events are typical for browser games?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keyboard, pointer, and touch events', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which input events are typical for browser games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keyboard, pointer, and touch events'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only printer events', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which input events are typical for browser games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only printer events'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk format events', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which input events are typical for browser games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk format events'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which input events are typical for browser games?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'webgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which input events are typical for browser games?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Keyboard, pointer, and touch events', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which input events are typical for browser games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Keyboard, pointer, and touch events'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only printer events', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which input events are typical for browser games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only printer events'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Disk format events', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'Which input events are typical for browser games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Disk format events'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a common reason to load web game assets asynchronously?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'webgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a common reason to load web game assets asynchronously?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So the page stays responsive while images and sounds download', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What is a common reason to load web game assets asynchronously?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So the page stays responsive while images and sounds download'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Because JavaScript cannot read files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What is a common reason to load web game assets asynchronously?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Because JavaScript cannot read files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable the game loop', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What is a common reason to load web game assets asynchronously?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable the game loop'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a common reason to load web game assets asynchronously?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'webgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a common reason to load web game assets asynchronously?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So the page stays responsive while images and sounds download', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What is a common reason to load web game assets asynchronously?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So the page stays responsive while images and sounds download'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Because JavaScript cannot read files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What is a common reason to load web game assets asynchronously?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Because JavaScript cannot read files'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable the game loop', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'webgames'
  AND q.question_title = 'What is a common reason to load web game assets asynchronously?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable the game loop'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which input is most common on phones and tablets?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'mobilegames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which input is most common on phones and tablets?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Touch gestures', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which input is most common on phones and tablets?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Touch gestures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A physical punch card', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which input is most common on phones and tablets?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A physical punch card'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A tractor feed printer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which input is most common on phones and tablets?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A tractor feed printer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which input is most common on phones and tablets?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'mobilegames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which input is most common on phones and tablets?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Touch gestures', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which input is most common on phones and tablets?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Touch gestures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A physical punch card', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which input is most common on phones and tablets?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A physical punch card'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A tractor feed printer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which input is most common on phones and tablets?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A tractor feed printer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do mobile games often cap texture sizes?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'mobilegames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do mobile games often cap texture sizes?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Phone GPUs and memory budgets are tighter than many desktops', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why do mobile games often cap texture sizes?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Phone GPUs and memory budgets are tighter than many desktops'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mobile screens cannot show images', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why do mobile games often cap texture sizes?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mobile screens cannot show images'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Touch input requires uncompressed textures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why do mobile games often cap texture sizes?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Touch input requires uncompressed textures'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do mobile games often cap texture sizes?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'mobilegames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do mobile games often cap texture sizes?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Phone GPUs and memory budgets are tighter than many desktops', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why do mobile games often cap texture sizes?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Phone GPUs and memory budgets are tighter than many desktops'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mobile screens cannot show images', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why do mobile games often cap texture sizes?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mobile screens cannot show images'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Touch input requires uncompressed textures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why do mobile games often cap texture sizes?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Touch input requires uncompressed textures'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a safe area inset help a mobile game UI avoid?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'mobilegames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a safe area inset help a mobile game UI avoid?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Notches, rounded corners, and system bars', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'What does a safe area inset help a mobile game UI avoid?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Notches, rounded corners, and system bars'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shader compile errors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'What does a safe area inset help a mobile game UI avoid?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shader compile errors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Database deadlocks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'What does a safe area inset help a mobile game UI avoid?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Database deadlocks'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a safe area inset help a mobile game UI avoid?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'mobilegames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a safe area inset help a mobile game UI avoid?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Notches, rounded corners, and system bars', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'What does a safe area inset help a mobile game UI avoid?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Notches, rounded corners, and system bars'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Shader compile errors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'What does a safe area inset help a mobile game UI avoid?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Shader compile errors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Database deadlocks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'What does a safe area inset help a mobile game UI avoid?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Database deadlocks'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is battery and thermal load a mobile game concern?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'mobilegames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is battery and thermal load a mobile game concern?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Heavy CPU or GPU work can heat the device and drain the battery', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why is battery and thermal load a mobile game concern?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Heavy CPU or GPU work can heat the device and drain the battery'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mobile games cannot play audio', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why is battery and thermal load a mobile game concern?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mobile games cannot play audio'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Touch screens ignore frame rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why is battery and thermal load a mobile game concern?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Touch screens ignore frame rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why is battery and thermal load a mobile game concern?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'mobilegames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why is battery and thermal load a mobile game concern?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Heavy CPU or GPU work can heat the device and drain the battery', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why is battery and thermal load a mobile game concern?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Heavy CPU or GPU work can heat the device and drain the battery'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mobile games cannot play audio', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why is battery and thermal load a mobile game concern?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mobile games cannot play audio'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Touch screens ignore frame rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Why is battery and thermal load a mobile game concern?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Touch screens ignore frame rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which store concept is common for shipping mobile games?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'mobilegames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which store concept is common for shipping mobile games?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'App store builds and device permissions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which store concept is common for shipping mobile games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'App store builds and device permissions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Kernel modules', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which store concept is common for shipping mobile games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Kernel modules'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'RAID arrays', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which store concept is common for shipping mobile games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'RAID arrays'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which store concept is common for shipping mobile games?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'mobilegames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which store concept is common for shipping mobile games?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'App store builds and device permissions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which store concept is common for shipping mobile games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'App store builds and device permissions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Kernel modules', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which store concept is common for shipping mobile games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Kernel modules'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'RAID arrays', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'mobilegames'
  AND q.question_title = 'Which store concept is common for shipping mobile games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'RAID arrays'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a rigid body simulate in a game?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamephysics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a rigid body simulate in a game?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An object that moves under forces without deforming', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a rigid body simulate in a game?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An object that moves under forces without deforming'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A UI button', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a rigid body simulate in a game?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A UI button'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A save-game slot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a rigid body simulate in a game?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A save-game slot'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a rigid body simulate in a game?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamephysics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a rigid body simulate in a game?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An object that moves under forces without deforming', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a rigid body simulate in a game?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An object that moves under forces without deforming'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A UI button', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a rigid body simulate in a game?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A UI button'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A save-game slot', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a rigid body simulate in a game?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A save-game slot'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a collider define?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamephysics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a collider define?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The shape used to detect contact', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a collider define?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The shape used to detect contact'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The soundtrack mix', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a collider define?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The soundtrack mix'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The menu font', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a collider define?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The menu font'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a collider define?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamephysics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a collider define?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The shape used to detect contact', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a collider define?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The shape used to detect contact'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The soundtrack mix', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a collider define?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The soundtrack mix'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The menu font', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does a collider define?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The menu font'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a physics timestep?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamephysics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a physics timestep?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The fixed interval at which the simulation advances', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What is a physics timestep?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The fixed interval at which the simulation advances'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What is a physics timestep?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor serial number'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The texture file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What is a physics timestep?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The texture file extension'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a physics timestep?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamephysics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a physics timestep?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The fixed interval at which the simulation advances', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What is a physics timestep?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The fixed interval at which the simulation advances'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor serial number', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What is a physics timestep?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor serial number'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The texture file extension', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What is a physics timestep?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The texture file extension'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does gravity typically apply to dynamic bodies?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamephysics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does gravity typically apply to dynamic bodies?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A downward acceleration', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does gravity typically apply to dynamic bodies?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A downward acceleration'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A texture blur', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does gravity typically apply to dynamic bodies?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A texture blur'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An inventory sort', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does gravity typically apply to dynamic bodies?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An inventory sort'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does gravity typically apply to dynamic bodies?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamephysics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does gravity typically apply to dynamic bodies?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A downward acceleration', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does gravity typically apply to dynamic bodies?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A downward acceleration'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A texture blur', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does gravity typically apply to dynamic bodies?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A texture blur'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An inventory sort', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'What does gravity typically apply to dynamic bodies?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An inventory sort'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How does a trigger differ from a solid collider?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamephysics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How does a trigger differ from a solid collider?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A trigger reports overlap without blocking movement', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'How does a trigger differ from a solid collider?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A trigger reports overlap without blocking movement'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A trigger always deletes the other object', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'How does a trigger differ from a solid collider?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A trigger always deletes the other object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A solid collider ignores all contacts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'How does a trigger differ from a solid collider?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A solid collider ignores all contacts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How does a trigger differ from a solid collider?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamephysics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How does a trigger differ from a solid collider?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A trigger reports overlap without blocking movement', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'How does a trigger differ from a solid collider?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A trigger reports overlap without blocking movement'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A trigger always deletes the other object', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'How does a trigger differ from a solid collider?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A trigger always deletes the other object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A solid collider ignores all contacts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamephysics'
  AND q.question_title = 'How does a trigger differ from a solid collider?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A solid collider ignores all contacts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a spawn point in a level?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'leveldesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a spawn point in a level?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Where a player or enemy enters the level', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is a spawn point in a level?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Where a player or enemy enters the level'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A texture compression format', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is a spawn point in a level?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A texture compression format'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A payment gateway', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is a spawn point in a level?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A payment gateway'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a spawn point in a level?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'leveldesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a spawn point in a level?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Where a player or enemy enters the level', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is a spawn point in a level?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Where a player or enemy enters the level'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A texture compression format', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is a spawn point in a level?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A texture compression format'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A payment gateway', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is a spawn point in a level?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A payment gateway'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a critical path describe in a level?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'leveldesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a critical path describe in a level?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The main route a player is expected to take', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does a critical path describe in a level?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The main route a player is expected to take'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU driver version', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does a critical path describe in a level?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU driver version'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The audio bitrate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does a critical path describe in a level?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The audio bitrate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a critical path describe in a level?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'leveldesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a critical path describe in a level?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The main route a player is expected to take', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does a critical path describe in a level?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The main route a player is expected to take'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The GPU driver version', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does a critical path describe in a level?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The GPU driver version'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The audio bitrate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does a critical path describe in a level?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The audio bitrate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is gating in level design?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'leveldesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is gating in level design?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Blocking progress until the player meets a condition', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is gating in level design?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Blocking progress until the player meets a condition'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reducing polygon count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is gating in level design?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reducing polygon count'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Muting background music', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is gating in level design?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Muting background music'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is gating in level design?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'leveldesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is gating in level design?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Blocking progress until the player meets a condition', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is gating in level design?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Blocking progress until the player meets a condition'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Reducing polygon count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is gating in level design?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Reducing polygon count'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Muting background music', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What is gating in level design?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Muting background music'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does environmental storytelling use?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'leveldesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does environmental storytelling use?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Objects and layout in the world to imply story', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does environmental storytelling use?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Objects and layout in the world to imply story'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only cutscene dialogue', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does environmental storytelling use?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only cutscene dialogue'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Spreadsheet formulas', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does environmental storytelling use?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Spreadsheet formulas'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does environmental storytelling use?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'leveldesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does environmental storytelling use?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Objects and layout in the world to imply story', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does environmental storytelling use?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Objects and layout in the world to imply story'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only cutscene dialogue', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does environmental storytelling use?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only cutscene dialogue'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Spreadsheet formulas', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'What does environmental storytelling use?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Spreadsheet formulas'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do designers place landmarks in a level?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'leveldesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do designers place landmarks in a level?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To help players orient and navigate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'Why do designers place landmarks in a level?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To help players orient and navigate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To compile shaders faster', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'Why do designers place landmarks in a level?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To compile shaders faster'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To encrypt save files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'Why do designers place landmarks in a level?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To encrypt save files'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do designers place landmarks in a level?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'leveldesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do designers place landmarks in a level?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To help players orient and navigate', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'Why do designers place landmarks in a level?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To help players orient and navigate'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To compile shaders faster', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'Why do designers place landmarks in a level?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To compile shaders faster'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To encrypt save files', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'leveldesign'
  AND q.question_title = 'Why do designers place landmarks in a level?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To encrypt save files'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a sprite sheet in pixel art?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'pixelart'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a sprite sheet in pixel art?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An image that packs many sprite frames together', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a sprite sheet in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An image that packs many sprite frames together'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D bone hierarchy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a sprite sheet in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D bone hierarchy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An audio mixer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a sprite sheet in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An audio mixer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a sprite sheet in pixel art?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'pixelart'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a sprite sheet in pixel art?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An image that packs many sprite frames together', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a sprite sheet in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An image that packs many sprite frames together'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D bone hierarchy', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a sprite sheet in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D bone hierarchy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An audio mixer', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a sprite sheet in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An audio mixer'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do pixel artists often scale art up with nearest-neighbor?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'pixelart'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do pixel artists often scale art up with nearest-neighbor?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To keep pixels crisp instead of blurry', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'Why do pixel artists often scale art up with nearest-neighbor?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To keep pixels crisp instead of blurry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To add motion blur', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'Why do pixel artists often scale art up with nearest-neighbor?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To add motion blur'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To compress audio', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'Why do pixel artists often scale art up with nearest-neighbor?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To compress audio'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do pixel artists often scale art up with nearest-neighbor?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'pixelart'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do pixel artists often scale art up with nearest-neighbor?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To keep pixels crisp instead of blurry', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'Why do pixel artists often scale art up with nearest-neighbor?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To keep pixels crisp instead of blurry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To add motion blur', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'Why do pixel artists often scale art up with nearest-neighbor?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To add motion blur'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To compress audio', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'Why do pixel artists often scale art up with nearest-neighbor?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To compress audio'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a limited palette?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'pixelart'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a limited palette?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A small set of colors used across the artwork', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a limited palette?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A small set of colors used across the artwork'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An unlimited RGB range', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a limited palette?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An unlimited RGB range'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D lighting probe', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a limited palette?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D lighting probe'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a limited palette?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'pixelart'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a limited palette?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A small set of colors used across the artwork', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a limited palette?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A small set of colors used across the artwork'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An unlimited RGB range', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a limited palette?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An unlimited RGB range'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D lighting probe', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is a limited palette?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D lighting probe'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does dithering do in pixel art?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'pixelart'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does dithering do in pixel art?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mixes pixels of different colors to suggest shades', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What does dithering do in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mixes pixels of different colors to suggest shades'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Records voice lines', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What does dithering do in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Records voice lines'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiles shaders', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What does dithering do in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiles shaders'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does dithering do in pixel art?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'pixelart'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does dithering do in pixel art?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mixes pixels of different colors to suggest shades', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What does dithering do in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mixes pixels of different colors to suggest shades'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Records voice lines', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What does dithering do in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Records voice lines'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiles shaders', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What does dithering do in pixel art?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiles shaders'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is pixel-perfect placement?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'pixelart'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is pixel-perfect placement?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Aligning art to the pixel grid so it stays sharp', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is pixel-perfect placement?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Aligning art to the pixel grid so it stays sharp'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rendering only with ray tracing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is pixel-perfect placement?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rendering only with ray tracing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Using vector fonts exclusively', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is pixel-perfect placement?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Using vector fonts exclusively'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is pixel-perfect placement?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'pixelart'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is pixel-perfect placement?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Aligning art to the pixel grid so it stays sharp', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is pixel-perfect placement?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Aligning art to the pixel grid so it stays sharp'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rendering only with ray tracing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is pixel-perfect placement?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rendering only with ray tracing'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Using vector fonts exclusively', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'pixelart'
  AND q.question_title = 'What is pixel-perfect placement?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Using vector fonts exclusively'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a mesh in Blender?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'blenderforgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a mesh in Blender?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Geometry made of vertices, edges, and faces', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What is a mesh in Blender?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Geometry made of vertices, edges, and faces'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A sound clip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What is a mesh in Blender?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A sound clip'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A game save file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What is a mesh in Blender?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A game save file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a mesh in Blender?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'blenderforgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a mesh in Blender?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Geometry made of vertices, edges, and faces', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What is a mesh in Blender?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Geometry made of vertices, edges, and faces'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A sound clip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What is a mesh in Blender?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A sound clip'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A game save file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What is a mesh in Blender?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A game save file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does UV unwrapping prepare a model for?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'blenderforgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does UV unwrapping prepare a model for?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Applying 2D textures onto 3D surfaces', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does UV unwrapping prepare a model for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Applying 2D textures onto 3D surfaces'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mixing audio tracks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does UV unwrapping prepare a model for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mixing audio tracks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Writing SQL queries', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does UV unwrapping prepare a model for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Writing SQL queries'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does UV unwrapping prepare a model for?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'blenderforgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does UV unwrapping prepare a model for?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Applying 2D textures onto 3D surfaces', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does UV unwrapping prepare a model for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Applying 2D textures onto 3D surfaces'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mixing audio tracks', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does UV unwrapping prepare a model for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mixing audio tracks'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Writing SQL queries', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does UV unwrapping prepare a model for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Writing SQL queries'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do game artists often keep a lower-poly mesh for real-time use?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'blenderforgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do game artists often keep a lower-poly mesh for real-time use?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Real-time engines have a limited triangle budget', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Why do game artists often keep a lower-poly mesh for real-time use?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Real-time engines have a limited triangle budget'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Blender cannot export high-poly models', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Why do game artists often keep a lower-poly mesh for real-time use?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Blender cannot export high-poly models'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Textures require zero polygons', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Why do game artists often keep a lower-poly mesh for real-time use?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Textures require zero polygons'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do game artists often keep a lower-poly mesh for real-time use?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'blenderforgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do game artists often keep a lower-poly mesh for real-time use?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Real-time engines have a limited triangle budget', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Why do game artists often keep a lower-poly mesh for real-time use?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Real-time engines have a limited triangle budget'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Blender cannot export high-poly models', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Why do game artists often keep a lower-poly mesh for real-time use?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Blender cannot export high-poly models'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Textures require zero polygons', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Why do game artists often keep a lower-poly mesh for real-time use?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Textures require zero polygons'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Blender mode is used to edit individual vertices?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'blenderforgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Blender mode is used to edit individual vertices?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit Mode', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Which Blender mode is used to edit individual vertices?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit Mode'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Video Sequence Editor only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Which Blender mode is used to edit individual vertices?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Video Sequence Editor only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Spreadsheet View', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Which Blender mode is used to edit individual vertices?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Spreadsheet View'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Blender mode is used to edit individual vertices?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'blenderforgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Blender mode is used to edit individual vertices?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Edit Mode', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Which Blender mode is used to edit individual vertices?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Edit Mode'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Video Sequence Editor only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Which Blender mode is used to edit individual vertices?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Video Sequence Editor only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Spreadsheet View', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'Which Blender mode is used to edit individual vertices?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Spreadsheet View'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does applying transforms before export help avoid?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'blenderforgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does applying transforms before export help avoid?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unexpected scale or rotation in the game engine', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does applying transforms before export help avoid?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unexpected scale or rotation in the game engine'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Missing audio codecs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does applying transforms before export help avoid?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Missing audio codecs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Broken keyboard layouts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does applying transforms before export help avoid?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Broken keyboard layouts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does applying transforms before export help avoid?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'blenderforgames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does applying transforms before export help avoid?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unexpected scale or rotation in the game engine', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does applying transforms before export help avoid?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unexpected scale or rotation in the game engine'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Missing audio codecs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does applying transforms before export help avoid?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Missing audio codecs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Broken keyboard layouts', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'blenderforgames'
  AND q.question_title = 'What does applying transforms before export help avoid?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Broken keyboard layouts'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a vertex shader typically transform?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameshaders'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a vertex shader typically transform?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Vertex positions into clip space', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a vertex shader typically transform?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Vertex positions into clip space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio samples into MIDI', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a vertex shader typically transform?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio samples into MIDI'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Save files into JSON', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a vertex shader typically transform?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Save files into JSON'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a vertex shader typically transform?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameshaders'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a vertex shader typically transform?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Vertex positions into clip space', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a vertex shader typically transform?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Vertex positions into clip space'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio samples into MIDI', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a vertex shader typically transform?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio samples into MIDI'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Save files into JSON', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a vertex shader typically transform?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Save files into JSON'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a fragment shader usually compute?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameshaders'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a fragment shader usually compute?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The color of a pixel', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a fragment shader usually compute?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The color of a pixel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The network packet order', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a fragment shader usually compute?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The network packet order'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The save-file checksum', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a fragment shader usually compute?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The save-file checksum'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a fragment shader usually compute?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameshaders'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a fragment shader usually compute?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The color of a pixel', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a fragment shader usually compute?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The color of a pixel'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The network packet order', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a fragment shader usually compute?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The network packet order'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The save-file checksum', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a fragment shader usually compute?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The save-file checksum'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a uniform in a shader?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameshaders'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a uniform in a shader?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A value set by the CPU that stays constant for a draw', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What is a uniform in a shader?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A value set by the CPU that stays constant for a draw'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A per-vertex bone weight only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What is a uniform in a shader?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A per-vertex bone weight only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A keyboard shortcut', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What is a uniform in a shader?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A keyboard shortcut'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a uniform in a shader?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameshaders'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a uniform in a shader?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A value set by the CPU that stays constant for a draw', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What is a uniform in a shader?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A value set by the CPU that stays constant for a draw'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A per-vertex bone weight only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What is a uniform in a shader?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A per-vertex bone weight only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A keyboard shortcut', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What is a uniform in a shader?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A keyboard shortcut'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a normal map store?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameshaders'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a normal map store?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Surface direction detail used for lighting', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a normal map store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Surface direction detail used for lighting'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Player inventory items', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a normal map store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Player inventory items'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Level music cues', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a normal map store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Level music cues'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a normal map store?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameshaders'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a normal map store?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Surface direction detail used for lighting', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a normal map store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Surface direction detail used for lighting'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Player inventory items', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a normal map store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Player inventory items'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Level music cues', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'What does a normal map store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Level music cues'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why might a game use a shader instead of a prebaked texture for an effect?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameshaders'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why might a game use a shader instead of a prebaked texture for an effect?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To compute lighting or animation per frame on the GPU', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'Why might a game use a shader instead of a prebaked texture for an effect?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To compute lighting or animation per frame on the GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Because shaders cannot sample textures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'Why might a game use a shader instead of a prebaked texture for an effect?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Because shaders cannot sample textures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To replace the game loop', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'Why might a game use a shader instead of a prebaked texture for an effect?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To replace the game loop'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why might a game use a shader instead of a prebaked texture for an effect?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameshaders'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why might a game use a shader instead of a prebaked texture for an effect?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To compute lighting or animation per frame on the GPU', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'Why might a game use a shader instead of a prebaked texture for an effect?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To compute lighting or animation per frame on the GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Because shaders cannot sample textures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'Why might a game use a shader instead of a prebaked texture for an effect?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Because shaders cannot sample textures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To replace the game loop', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameshaders'
  AND q.question_title = 'Why might a game use a shader instead of a prebaked texture for an effect?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To replace the game loop'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a sound effect in a game?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameaudio'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a sound effect in a game?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A short audio cue tied to an action or event', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is a sound effect in a game?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A short audio cue tied to an action or event'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D mesh', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is a sound effect in a game?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D mesh'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shader uniform', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is a sound effect in a game?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shader uniform'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a sound effect in a game?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameaudio'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a sound effect in a game?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A short audio cue tied to an action or event', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is a sound effect in a game?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A short audio cue tied to an action or event'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D mesh', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is a sound effect in a game?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D mesh'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A shader uniform', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is a sound effect in a game?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A shader uniform'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does looping mean for background music?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameaudio'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does looping mean for background music?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The track restarts so it can play continuously', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does looping mean for background music?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The track restarts so it can play continuously'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The file is deleted after one play', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does looping mean for background music?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The file is deleted after one play'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The audio is converted to a texture', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does looping mean for background music?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The audio is converted to a texture'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does looping mean for background music?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameaudio'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does looping mean for background music?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The track restarts so it can play continuously', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does looping mean for background music?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The track restarts so it can play continuously'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The file is deleted after one play', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does looping mean for background music?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The file is deleted after one play'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The audio is converted to a texture', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does looping mean for background music?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The audio is converted to a texture'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is audio ducking?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameaudio'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is audio ducking?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lowering one sound so another can be heard more clearly', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is audio ducking?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lowering one sound so another can be heard more clearly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Raising polygon count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is audio ducking?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Raising polygon count'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing a mesh', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is audio ducking?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing a mesh'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is audio ducking?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameaudio'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is audio ducking?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lowering one sound so another can be heard more clearly', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is audio ducking?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lowering one sound so another can be heard more clearly'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Raising polygon count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is audio ducking?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Raising polygon count'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing a mesh', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What is audio ducking?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing a mesh'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does spatial audio use?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameaudio'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does spatial audio use?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Position and distance to place a sound in the world', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does spatial audio use?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Position and distance to place a sound in the world'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the file name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does spatial audio use?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the file name'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor refresh rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does spatial audio use?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor refresh rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does spatial audio use?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameaudio'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does spatial audio use?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Position and distance to place a sound in the world', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does spatial audio use?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Position and distance to place a sound in the world'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only the file name', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does spatial audio use?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only the file name'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The monitor refresh rate', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'What does spatial audio use?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The monitor refresh rate'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do games often use compressed audio formats?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameaudio'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do games often use compressed audio formats?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To reduce download size and memory use', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'Why do games often use compressed audio formats?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To reduce download size and memory use'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Because uncompressed audio cannot play', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'Why do games often use compressed audio formats?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Because uncompressed audio cannot play'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To replace the physics engine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'Why do games often use compressed audio formats?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To replace the physics engine'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do games often use compressed audio formats?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gameaudio'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do games often use compressed audio formats?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To reduce download size and memory use', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'Why do games often use compressed audio formats?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To reduce download size and memory use'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Because uncompressed audio cannot play', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'Why do games often use compressed audio formats?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Because uncompressed audio cannot play'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To replace the physics engine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gameaudio'
  AND q.question_title = 'Why do games often use compressed audio formats?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To replace the physics engine'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a game server''s usual role in multiplayer?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'multiplayergames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a game server''s usual role in multiplayer?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authoritative simulation and sharing state with clients', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is a game server''s usual role in multiplayer?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authoritative simulation and sharing state with clients'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Drawing every pixel on the player GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is a game server''s usual role in multiplayer?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Drawing every pixel on the player GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiling shaders locally', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is a game server''s usual role in multiplayer?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiling shaders locally'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a game server''s usual role in multiplayer?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'multiplayergames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a game server''s usual role in multiplayer?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authoritative simulation and sharing state with clients', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is a game server''s usual role in multiplayer?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authoritative simulation and sharing state with clients'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Drawing every pixel on the player GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is a game server''s usual role in multiplayer?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Drawing every pixel on the player GPU'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiling shaders locally', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is a game server''s usual role in multiplayer?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiling shaders locally'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does latency measure?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'multiplayergames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does latency measure?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delay between sending and receiving data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does latency measure?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delay between sending and receiving data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Texture resolution', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does latency measure?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Texture resolution'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Polygon count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does latency measure?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Polygon count'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does latency measure?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'multiplayergames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does latency measure?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Delay between sending and receiving data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does latency measure?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Delay between sending and receiving data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Texture resolution', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does latency measure?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Texture resolution'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Polygon count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does latency measure?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Polygon count'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is client-side prediction used for?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'multiplayergames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is client-side prediction used for?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Showing local movement immediately while waiting for the server', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is client-side prediction used for?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Showing local movement immediately while waiting for the server'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Baking lighting', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is client-side prediction used for?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Baking lighting'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing audio', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is client-side prediction used for?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing audio'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is client-side prediction used for?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'multiplayergames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is client-side prediction used for?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Showing local movement immediately while waiting for the server', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is client-side prediction used for?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Showing local movement immediately while waiting for the server'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Baking lighting', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is client-side prediction used for?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Baking lighting'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing audio', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What is client-side prediction used for?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing audio'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does matchmaking do?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'multiplayergames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does matchmaking do?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Groups players into a session', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does matchmaking do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Groups players into a session'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unwraps UVs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does matchmaking do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unwraps UVs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Exports sprite sheets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does matchmaking do?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Exports sprite sheets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does matchmaking do?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'multiplayergames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does matchmaking do?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Groups players into a session', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does matchmaking do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Groups players into a session'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Unwraps UVs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does matchmaking do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Unwraps UVs'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Exports sprite sheets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'What does matchmaking do?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Exports sprite sheets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do many multiplayer games validate actions on the server?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'multiplayergames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do many multiplayer games validate actions on the server?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To reduce cheating and keep a shared source of truth', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'Why do many multiplayer games validate actions on the server?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To reduce cheating and keep a shared source of truth'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Because clients cannot read input', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'Why do many multiplayer games validate actions on the server?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Because clients cannot read input'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable networking', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'Why do many multiplayer games validate actions on the server?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable networking'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do many multiplayer games validate actions on the server?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'multiplayergames'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do many multiplayer games validate actions on the server?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To reduce cheating and keep a shared source of truth', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'Why do many multiplayer games validate actions on the server?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To reduce cheating and keep a shared source of truth'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Because clients cannot read input', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'Why do many multiplayer games validate actions on the server?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Because clients cannot read input'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To disable networking', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'multiplayergames'
  AND q.question_title = 'Why do many multiplayer games validate actions on the server?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To disable networking'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is Phaser?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'phaser'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is Phaser?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A JavaScript framework for making 2D games in the browser', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is Phaser?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A JavaScript framework for making 2D games in the browser'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D modeling suite', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is Phaser?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D modeling suite'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A database engine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is Phaser?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A database engine'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is Phaser?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'phaser'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is Phaser?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A JavaScript framework for making 2D games in the browser', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is Phaser?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A JavaScript framework for making 2D games in the browser'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D modeling suite', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is Phaser?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D modeling suite'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A database engine', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is Phaser?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A database engine'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Phaser Scene?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'phaser'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Phaser Scene?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A self-contained game state such as a menu or level', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is a Phaser Scene?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A self-contained game state such as a menu or level'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A SQL table', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is a Phaser Scene?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A SQL table'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A Blender modifier', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is a Phaser Scene?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A Blender modifier'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Phaser Scene?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'phaser'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Phaser Scene?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A self-contained game state such as a menu or level', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is a Phaser Scene?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A self-contained game state such as a menu or level'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A SQL table', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is a Phaser Scene?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A SQL table'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A Blender modifier', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What is a Phaser Scene?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A Blender modifier'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does Phaser preload typically do?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'phaser'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does Phaser preload typically do?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Load assets before the playable scene starts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does Phaser preload typically do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Load assets before the playable scene starts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compile C++ code', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does Phaser preload typically do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compile C++ code'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create a database', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does Phaser preload typically do?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create a database'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does Phaser preload typically do?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'phaser'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does Phaser preload typically do?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Load assets before the playable scene starts', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does Phaser preload typically do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Load assets before the playable scene starts'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compile C++ code', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does Phaser preload typically do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compile C++ code'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Create a database', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does Phaser preload typically do?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Create a database'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Phaser object commonly displays a 2D image in the game world?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'phaser'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Phaser object commonly displays a 2D image in the game world?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sprite', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'Which Phaser object commonly displays a 2D image in the game world?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sprite'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rigidbody 3D only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'Which Phaser object commonly displays a 2D image in the game world?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rigidbody 3D only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'AudioListener', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'Which Phaser object commonly displays a 2D image in the game world?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'AudioListener'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Phaser object commonly displays a 2D image in the game world?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'phaser'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Phaser object commonly displays a 2D image in the game world?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sprite', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'Which Phaser object commonly displays a 2D image in the game world?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sprite'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rigidbody 3D only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'Which Phaser object commonly displays a 2D image in the game world?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rigidbody 3D only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'AudioListener', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'Which Phaser object commonly displays a 2D image in the game world?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'AudioListener'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the Phaser update loop run?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'phaser'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the Phaser update loop run?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Per-frame game logic while the scene is active', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does the Phaser update loop run?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Per-frame game logic while the scene is active'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only once at page load', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does the Phaser update loop run?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only once at page load'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Database migrations', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does the Phaser update loop run?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Database migrations'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the Phaser update loop run?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'phaser'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the Phaser update loop run?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Per-frame game logic while the scene is active', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does the Phaser update loop run?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Per-frame game logic while the scene is active'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only once at page load', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does the Phaser update loop run?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only once at page load'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Database migrations', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'phaser'
  AND q.question_title = 'What does the Phaser update loop run?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Database migrations'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a skeletal rig?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'characteranimation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a skeletal rig?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A hierarchy of bones that deform a character mesh', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is a skeletal rig?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A hierarchy of bones that deform a character mesh'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A tilemap', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is a skeletal rig?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A tilemap'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An audio bus', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is a skeletal rig?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An audio bus'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a skeletal rig?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'characteranimation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a skeletal rig?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A hierarchy of bones that deform a character mesh', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is a skeletal rig?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A hierarchy of bones that deform a character mesh'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A tilemap', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is a skeletal rig?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A tilemap'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An audio bus', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is a skeletal rig?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An audio bus'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does an animation clip store?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'characteranimation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does an animation clip store?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Timed motion for a character or object', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What does an animation clip store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Timed motion for a character or object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network port', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What does an animation clip store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network port'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A SQL index', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What does an animation clip store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A SQL index'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does an animation clip store?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'characteranimation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does an animation clip store?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Timed motion for a character or object', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What does an animation clip store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Timed motion for a character or object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A network port', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What does an animation clip store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A network port'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A SQL index', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What does an animation clip store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A SQL index'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is blending used for in character animation?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'characteranimation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is blending used for in character animation?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mixing two animations, such as walk and run', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is blending used for in character animation?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mixing two animations, such as walk and run'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing textures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is blending used for in character animation?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing textures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Matching players into a lobby', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is blending used for in character animation?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Matching players into a lobby'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is blending used for in character animation?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'characteranimation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is blending used for in character animation?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Mixing two animations, such as walk and run', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is blending used for in character animation?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Mixing two animations, such as walk and run'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing textures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is blending used for in character animation?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing textures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Matching players into a lobby', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is blending used for in character animation?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Matching players into a lobby'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an idle animation?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'characteranimation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an idle animation?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Motion played when the character is standing still', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is an idle animation?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Motion played when the character is standing still'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A loading screen shader', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is an idle animation?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A loading screen shader'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A save-game thumbnail', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is an idle animation?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A save-game thumbnail'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an idle animation?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'characteranimation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an idle animation?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Motion played when the character is standing still', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is an idle animation?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Motion played when the character is standing still'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A loading screen shader', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is an idle animation?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A loading screen shader'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A save-game thumbnail', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'What is an idle animation?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A save-game thumbnail'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do games use animation state machines?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'characteranimation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do games use animation state machines?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To switch clips based on gameplay conditions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'Why do games use animation state machines?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To switch clips based on gameplay conditions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To allocate heap memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'Why do games use animation state machines?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To allocate heap memory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To unwrap UVs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'Why do games use animation state machines?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To unwrap UVs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do games use animation state machines?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'characteranimation'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do games use animation state machines?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To switch clips based on gameplay conditions', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'Why do games use animation state machines?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To switch clips based on gameplay conditions'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To allocate heap memory', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'Why do games use animation state machines?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To allocate heap memory'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To unwrap UVs', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'characteranimation'
  AND q.question_title = 'Why do games use animation state machines?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To unwrap UVs'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is narrative design in games?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'narrativedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is narrative design in games?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Crafting story, characters, and how the player experiences them', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is narrative design in games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Crafting story, characters, and how the player experiences them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only optimizing draw calls', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is narrative design in games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only optimizing draw calls'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only mixing audio', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is narrative design in games?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only mixing audio'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is narrative design in games?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'narrativedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is narrative design in games?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Crafting story, characters, and how the player experiences them', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is narrative design in games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Crafting story, characters, and how the player experiences them'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only optimizing draw calls', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is narrative design in games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only optimizing draw calls'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only mixing audio', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is narrative design in games?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only mixing audio'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a branching dialogue choice?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'narrativedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a branching dialogue choice?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A player decision that can change later story or responses', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a branching dialogue choice?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A player decision that can change later story or responses'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A physics collider', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a branching dialogue choice?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A physics collider'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A UV seam', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a branching dialogue choice?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A UV seam'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a branching dialogue choice?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'narrativedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a branching dialogue choice?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A player decision that can change later story or responses', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a branching dialogue choice?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A player decision that can change later story or responses'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A physics collider', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a branching dialogue choice?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A physics collider'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A UV seam', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a branching dialogue choice?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A UV seam'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does environmental storytelling contribute?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'narrativedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does environmental storytelling contribute?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Story clues in the world without a cutscene', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What does environmental storytelling contribute?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Story clues in the world without a cutscene'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Faster shader compiles', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What does environmental storytelling contribute?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Faster shader compiles'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lower network latency', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What does environmental storytelling contribute?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lower network latency'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does environmental storytelling contribute?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'narrativedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does environmental storytelling contribute?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Story clues in the world without a cutscene', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What does environmental storytelling contribute?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Story clues in the world without a cutscene'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Faster shader compiles', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What does environmental storytelling contribute?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Faster shader compiles'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lower network latency', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What does environmental storytelling contribute?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lower network latency'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a quest objective?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'narrativedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a quest objective?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A goal the player is asked to complete', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a quest objective?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A goal the player is asked to complete'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A texture format', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a quest objective?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A texture format'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPU driver', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a quest objective?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPU driver'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a quest objective?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'narrativedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a quest objective?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A goal the player is asked to complete', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a quest objective?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A goal the player is asked to complete'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A texture format', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a quest objective?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A texture format'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A GPU driver', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'What is a quest objective?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A GPU driver'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do narrative designers track player knowledge?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'narrativedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do narrative designers track player knowledge?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So later scenes match what the player has already learned', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'Why do narrative designers track player knowledge?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So later scenes match what the player has already learned'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To reduce polygon count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'Why do narrative designers track player knowledge?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To reduce polygon count'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To set the physics timestep', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'Why do narrative designers track player knowledge?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To set the physics timestep'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Why do narrative designers track player knowledge?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'narrativedesign'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Why do narrative designers track player knowledge?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'So later scenes match what the player has already learned', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'Why do narrative designers track player knowledge?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'So later scenes match what the player has already learned'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To reduce polygon count', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'Why do narrative designers track player knowledge?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To reduce polygon count'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'To set the physics timestep', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'narrativedesign'
  AND q.question_title = 'Why do narrative designers track player knowledge?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'To set the physics timestep'
);

UPDATE questions q
INNER JOIN course c ON c.id = q.course_id
INNER JOIN category cat ON cat.id = c.category_id AND cat.category_name = 'gamedev'
SET q.category_id = cat.id
WHERE q.category_id <> cat.id;
