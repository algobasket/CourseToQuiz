-- Add Game Development courses without removing users, subscriptions, or quiz attempts.
USE course2quiz;

INSERT INTO category (category_title, category_name, parent_id, created, status)
SELECT 'Game Development', 'gamedev', 0, '01-01-2026', 1
WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = 'gamedev');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Unity', 'unity', c.id, 'assets/img/course/unity_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'unity');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Unreal Engine', 'unrealengine', c.id, 'assets/img/course/unrealengine_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'unrealengine');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Lua', 'lua', c.id, 'assets/img/course/lua_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'lua');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Roblox', 'roblox', c.id, 'assets/img/course/roblox_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'roblox');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Game Design Basics', 'gamedesignbasics', c.id, 'assets/img/course/gamedesignbasics_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'gamedesignbasics');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'Godot Engine', 'godotengine', c.id, 'assets/img/course/godotengine_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'godotengine');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT 'C# for Game Development', 'csharpgamedev', c.id, 'assets/img/course/csharpgamedev_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'csharpgamedev');

INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status)
SELECT '2D Game Development', 'twodgamedev', c.id, 'assets/img/course/twodgamedev_thumb.png', '01-01-2026', '01-01-2026', 1
FROM category c WHERE c.category_name = 'gamedev'
AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = 'twodgamedev');

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which language is the primary scripting language in Unity?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which language is the primary scripting language in Unity?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'C#', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which language is the primary scripting language in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'C#'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lua', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which language is the primary scripting language in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lua'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GDScript', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which language is the primary scripting language in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GDScript'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which language is the primary scripting language in Unity?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which language is the primary scripting language in Unity?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'C#', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which language is the primary scripting language in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'C#'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lua', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which language is the primary scripting language in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lua'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GDScript', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which language is the primary scripting language in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GDScript'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a GameObject in Unity?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a GameObject in Unity?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An entity that can exist in a scene', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What is a GameObject in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An entity that can exist in a scene'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled shader only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What is a GameObject in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled shader only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A player save file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What is a GameObject in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A player save file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a GameObject in Unity?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a GameObject in Unity?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An entity that can exist in a scene', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What is a GameObject in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An entity that can exist in a scene'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled shader only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What is a GameObject in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled shader only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A player save file', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What is a GameObject in Unity?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A player save file'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Unity component lets a GameObject be moved by physics forces?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Unity component lets a GameObject be moved by physics forces?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rigidbody', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity component lets a GameObject be moved by physics forces?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rigidbody'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Animator', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity component lets a GameObject be moved by physics forces?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Animator'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio Listener', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity component lets a GameObject be moved by physics forces?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio Listener'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Unity component lets a GameObject be moved by physics forces?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Unity component lets a GameObject be moved by physics forces?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rigidbody', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity component lets a GameObject be moved by physics forces?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rigidbody'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Animator', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity component lets a GameObject be moved by physics forces?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Animator'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio Listener', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity component lets a GameObject be moved by physics forces?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio Listener'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a Unity Prefab store?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a Unity Prefab store?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A reusable GameObject template', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What does a Unity Prefab store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A reusable GameObject template'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only an audio clip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What does a Unity Prefab store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only an audio clip'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A lighting bake result', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What does a Unity Prefab store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A lighting bake result'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a Unity Prefab store?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a Unity Prefab store?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A reusable GameObject template', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What does a Unity Prefab store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A reusable GameObject template'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only an audio clip', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What does a Unity Prefab store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only an audio clip'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A lighting bake result', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'What does a Unity Prefab store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A lighting bake result'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Unity Editor window lists objects in the current scene?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Unity Editor window lists objects in the current scene?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hierarchy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity Editor window lists objects in the current scene?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hierarchy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Console', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity Editor window lists objects in the current scene?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Console'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Package Manager', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity Editor window lists objects in the current scene?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Package Manager'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Unity Editor window lists objects in the current scene?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unity'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Unity Editor window lists objects in the current scene?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Hierarchy', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity Editor window lists objects in the current scene?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Hierarchy'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Console', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity Editor window lists objects in the current scene?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Console'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Package Manager', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unity'
  AND q.question_title = 'Which Unity Editor window lists objects in the current scene?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Package Manager'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which visual scripting system is built into Unreal Engine?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unrealengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which visual scripting system is built into Unreal Engine?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Blueprint', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which visual scripting system is built into Unreal Engine?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Blueprint'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lua', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which visual scripting system is built into Unreal Engine?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lua'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GDScript', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which visual scripting system is built into Unreal Engine?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GDScript'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which visual scripting system is built into Unreal Engine?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unrealengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which visual scripting system is built into Unreal Engine?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Blueprint', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which visual scripting system is built into Unreal Engine?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Blueprint'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lua', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which visual scripting system is built into Unreal Engine?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lua'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GDScript', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which visual scripting system is built into Unreal Engine?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GDScript'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which language is commonly used for Unreal Engine gameplay code?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unrealengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which language is commonly used for Unreal Engine gameplay code?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'C++', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which language is commonly used for Unreal Engine gameplay code?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'C++'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ruby', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which language is commonly used for Unreal Engine gameplay code?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ruby'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'PHP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which language is commonly used for Unreal Engine gameplay code?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'PHP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which language is commonly used for Unreal Engine gameplay code?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unrealengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which language is commonly used for Unreal Engine gameplay code?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'C++', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which language is commonly used for Unreal Engine gameplay code?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'C++'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Ruby', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which language is commonly used for Unreal Engine gameplay code?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Ruby'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'PHP', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which language is commonly used for Unreal Engine gameplay code?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'PHP'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an Actor in Unreal Engine?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unrealengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an Actor in Unreal Engine?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An object that can be placed in a level', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What is an Actor in Unreal Engine?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An object that can be placed in a level'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A texture compression format', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What is an Actor in Unreal Engine?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A texture compression format'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A marketplace license key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What is an Actor in Unreal Engine?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A marketplace license key'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is an Actor in Unreal Engine?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unrealengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is an Actor in Unreal Engine?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An object that can be placed in a level', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What is an Actor in Unreal Engine?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An object that can be placed in a level'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A texture compression format', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What is an Actor in Unreal Engine?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A texture compression format'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A marketplace license key', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What is an Actor in Unreal Engine?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A marketplace license key'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Unreal tool is used to author materials?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unrealengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Unreal tool is used to author materials?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Material Editor', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which Unreal tool is used to author materials?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Material Editor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sequencer only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which Unreal tool is used to author materials?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sequencer only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Niagara only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which Unreal tool is used to author materials?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Niagara only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Unreal tool is used to author materials?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unrealengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Unreal tool is used to author materials?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Material Editor', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which Unreal tool is used to author materials?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Material Editor'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sequencer only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which Unreal tool is used to author materials?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sequencer only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Niagara only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'Which Unreal tool is used to author materials?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Niagara only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does Unreal Engine 5 Nanite primarily handle?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unrealengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does Unreal Engine 5 Nanite primarily handle?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rendering high-detail geometry', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What does Unreal Engine 5 Nanite primarily handle?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rendering high-detail geometry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network packet encryption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What does Unreal Engine 5 Nanite primarily handle?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network packet encryption'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio bus mixing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What does Unreal Engine 5 Nanite primarily handle?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio bus mixing'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does Unreal Engine 5 Nanite primarily handle?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'unrealengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does Unreal Engine 5 Nanite primarily handle?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Rendering high-detail geometry', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What does Unreal Engine 5 Nanite primarily handle?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Rendering high-detail geometry'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network packet encryption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What does Unreal Engine 5 Nanite primarily handle?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network packet encryption'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio bus mixing', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'unrealengine'
  AND q.question_title = 'What does Unreal Engine 5 Nanite primarily handle?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio bus mixing'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which keyword begins a function definition in Lua?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'lua'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which keyword begins a function definition in Lua?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'function', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which keyword begins a function definition in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'function'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'def', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which keyword begins a function definition in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'def'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'func', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which keyword begins a function definition in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'func'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which keyword begins a function definition in Lua?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'lua'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which keyword begins a function definition in Lua?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'function', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which keyword begins a function definition in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'function'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'def', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which keyword begins a function definition in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'def'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'func', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which keyword begins a function definition in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'func'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the only compound data structure built into standard Lua?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'lua'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the only compound data structure built into standard Lua?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'table', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What is the only compound data structure built into standard Lua?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'table'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'array', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What is the only compound data structure built into standard Lua?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'array'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'dictionary', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What is the only compound data structure built into standard Lua?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'dictionary'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is the only compound data structure built into standard Lua?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'lua'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is the only compound data structure built into standard Lua?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'table', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What is the only compound data structure built into standard Lua?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'table'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'array', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What is the only compound data structure built into standard Lua?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'array'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'dictionary', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What is the only compound data structure built into standard Lua?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'dictionary'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How does a Lua comment start?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'lua'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How does a Lua comment start?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '--', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'How does a Lua comment start?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '--'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '//', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'How does a Lua comment start?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '//'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '#', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'How does a Lua comment start?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '#'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'How does a Lua comment start?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'lua'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'How does a Lua comment start?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '--', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'How does a Lua comment start?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '--'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '//', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'How does a Lua comment start?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '//'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '#', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'How does a Lua comment start?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '#'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which operator concatenates strings in Lua?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'lua'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which operator concatenates strings in Lua?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '..', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which operator concatenates strings in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '..'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '+', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which operator concatenates strings in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '+'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '&', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which operator concatenates strings in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '&'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which operator concatenates strings in Lua?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'lua'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which operator concatenates strings in Lua?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '..', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which operator concatenates strings in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '..'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '+', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which operator concatenates strings in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '+'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '&', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'Which operator concatenates strings in Lua?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '&'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the Lua length operator # return for a sequence?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'lua'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the Lua length operator # return for a sequence?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of elements', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What does the Lua length operator # return for a sequence?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of elements'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The memory address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What does the Lua length operator # return for a sequence?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The memory address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The last character', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What does the Lua length operator # return for a sequence?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The last character'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does the Lua length operator # return for a sequence?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'lua'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does the Lua length operator # return for a sequence?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The number of elements', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What does the Lua length operator # return for a sequence?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The number of elements'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The memory address', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What does the Lua length operator # return for a sequence?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The memory address'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The last character', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'lua'
  AND q.question_title = 'What does the Lua length operator # return for a sequence?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The last character'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which language is used to script Roblox experiences?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'roblox'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which language is used to script Roblox experiences?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Luau', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which language is used to script Roblox experiences?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Luau'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'C#', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which language is used to script Roblox experiences?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'C#'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GDScript', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which language is used to script Roblox experiences?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GDScript'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which language is used to script Roblox experiences?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'roblox'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which language is used to script Roblox experiences?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Luau', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which language is used to script Roblox experiences?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Luau'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'C#', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which language is used to script Roblox experiences?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'C#'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GDScript', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which language is used to script Roblox experiences?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GDScript'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Roblox Part?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'roblox'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Roblox Part?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D building block in the workspace', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What is a Roblox Part?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D building block in the workspace'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A player account record', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What is a Roblox Part?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A player account record'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A marketplace payout', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What is a Roblox Part?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A marketplace payout'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Roblox Part?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'roblox'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Roblox Part?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D building block in the workspace', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What is a Roblox Part?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D building block in the workspace'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A player account record', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What is a Roblox Part?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A player account record'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A marketplace payout', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What is a Roblox Part?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A marketplace payout'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Roblox service is the usual home for server scripts?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'roblox'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Roblox service is the usual home for server scripts?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ServerScriptService', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox service is the usual home for server scripts?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ServerScriptService'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'StarterGui', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox service is the usual home for server scripts?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'StarterGui'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lighting', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox service is the usual home for server scripts?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lighting'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Roblox service is the usual home for server scripts?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'roblox'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Roblox service is the usual home for server scripts?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'ServerScriptService', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox service is the usual home for server scripts?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'ServerScriptService'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'StarterGui', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox service is the usual home for server scripts?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'StarterGui'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lighting', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox service is the usual home for server scripts?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lighting'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a RemoteEvent do in Roblox?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'roblox'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a RemoteEvent do in Roblox?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sends a signal between client and server', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What does a RemoteEvent do in Roblox?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sends a signal between client and server'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiles Luau to machine code', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What does a RemoteEvent do in Roblox?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiles Luau to machine code'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Renders terrain voxels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What does a RemoteEvent do in Roblox?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Renders terrain voxels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a RemoteEvent do in Roblox?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'roblox'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a RemoteEvent do in Roblox?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sends a signal between client and server', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What does a RemoteEvent do in Roblox?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sends a signal between client and server'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiles Luau to machine code', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What does a RemoteEvent do in Roblox?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiles Luau to machine code'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Renders terrain voxels', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'What does a RemoteEvent do in Roblox?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Renders terrain voxels'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Roblox object holds the 3D world the player sees?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'roblox'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Roblox object holds the 3D world the player sees?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Workspace', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox object holds the 3D world the player sees?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Workspace'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Chat', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox object holds the 3D world the player sees?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Chat'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Teams', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox object holds the 3D world the player sees?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Teams'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Roblox object holds the 3D world the player sees?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'roblox'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Roblox object holds the 3D world the player sees?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Workspace', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox object holds the 3D world the player sees?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Workspace'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Chat', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox object holds the 3D world the player sees?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Chat'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Teams', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'roblox'
  AND q.question_title = 'Which Roblox object holds the 3D world the player sees?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Teams'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a core game loop?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamedesignbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a core game loop?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The repeating cycle of player actions and feedback', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a core game loop?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The repeating cycle of player actions and feedback'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A one-time splash screen', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a core game loop?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A one-time splash screen'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A save-file checksum', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a core game loop?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A save-file checksum'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a core game loop?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamedesignbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a core game loop?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The repeating cycle of player actions and feedback', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a core game loop?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The repeating cycle of player actions and feedback'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A one-time splash screen', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a core game loop?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A one-time splash screen'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A save-file checksum', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a core game loop?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A save-file checksum'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does player agency mean in game design?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamedesignbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does player agency mean in game design?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The player can make meaningful choices', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does player agency mean in game design?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The player can make meaningful choices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Difficulty is locked automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does player agency mean in game design?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Difficulty is locked automatically'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Loading times stay hidden', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does player agency mean in game design?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Loading times stay hidden'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does player agency mean in game design?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamedesignbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does player agency mean in game design?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The player can make meaningful choices', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does player agency mean in game design?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The player can make meaningful choices'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Difficulty is locked automatically', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does player agency mean in game design?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Difficulty is locked automatically'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Loading times stay hidden', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does player agency mean in game design?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Loading times stay hidden'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a win condition?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamedesignbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a win condition?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The rule that defines how a player succeeds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a win condition?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The rule that defines how a player succeeds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The default camera field of view', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a win condition?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The default camera field of view'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The installer checksum', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a win condition?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The installer checksum'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a win condition?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamedesignbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a win condition?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The rule that defines how a player succeeds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a win condition?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The rule that defines how a player succeeds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The default camera field of view', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a win condition?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The default camera field of view'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'The installer checksum', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is a win condition?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'The installer checksum'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is playtesting used for?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamedesignbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is playtesting used for?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Watching real players to find design problems', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is playtesting used for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Watching real players to find design problems'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypting art assets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is playtesting used for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypting art assets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiling shaders', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is playtesting used for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiling shaders'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is playtesting used for?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamedesignbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is playtesting used for?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Watching real players to find design problems', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is playtesting used for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Watching real players to find design problems'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Encrypting art assets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is playtesting used for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Encrypting art assets'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiling shaders', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What is playtesting used for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiling shaders'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does difficulty balancing try to achieve?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamedesignbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does difficulty balancing try to achieve?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A challenge that stays fair as skills grow', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does difficulty balancing try to achieve?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A challenge that stays fair as skills grow'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Maximum player frustration', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does difficulty balancing try to achieve?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Maximum player frustration'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Random application crashes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does difficulty balancing try to achieve?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Random application crashes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does difficulty balancing try to achieve?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'gamedesignbasics'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does difficulty balancing try to achieve?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A challenge that stays fair as skills grow', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does difficulty balancing try to achieve?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A challenge that stays fair as skills grow'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Maximum player frustration', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does difficulty balancing try to achieve?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Maximum player frustration'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Random application crashes', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'gamedesignbasics'
  AND q.question_title = 'What does difficulty balancing try to achieve?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Random application crashes'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which scripting language is native to Godot 4?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'godotengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which scripting language is native to Godot 4?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GDScript', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which scripting language is native to Godot 4?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GDScript'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'C# only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which scripting language is native to Godot 4?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'C# only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lua', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which scripting language is native to Godot 4?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lua'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which scripting language is native to Godot 4?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'godotengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which scripting language is native to Godot 4?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'GDScript', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which scripting language is native to Godot 4?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'GDScript'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'C# only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which scripting language is native to Godot 4?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'C# only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Lua', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which scripting language is native to Godot 4?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Lua'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Node in Godot?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'godotengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Node in Godot?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A building block in the scene tree', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Node in Godot?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A building block in the scene tree'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled native DLL', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Node in Godot?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled native DLL'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A store purchase receipt', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Node in Godot?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A store purchase receipt'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Node in Godot?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'godotengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Node in Godot?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A building block in the scene tree', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Node in Godot?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A building block in the scene tree'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled native DLL', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Node in Godot?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled native DLL'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A store purchase receipt', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Node in Godot?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A store purchase receipt'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which file type typically stores a Godot scene?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'godotengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which file type typically stores a Godot scene?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '.tscn', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which file type typically stores a Godot scene?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '.tscn'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '.unity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which file type typically stores a Godot scene?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '.unity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '.umap', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which file type typically stores a Godot scene?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '.umap'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which file type typically stores a Godot scene?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'godotengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which file type typically stores a Godot scene?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '.tscn', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which file type typically stores a Godot scene?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '.tscn'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '.unity', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which file type typically stores a Godot scene?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '.unity'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT '.umap', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which file type typically stores a Godot scene?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = '.umap'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Godot signal used for?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'godotengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Godot signal used for?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Notifying other objects that something happened', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Godot signal used for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Notifying other objects that something happened'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing textures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Godot signal used for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing textures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authenticating players', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Godot signal used for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authenticating players'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a Godot signal used for?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'godotengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a Godot signal used for?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Notifying other objects that something happened', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Godot signal used for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Notifying other objects that something happened'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compressing textures', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Godot signal used for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compressing textures'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Authenticating players', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'What is a Godot signal used for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Authenticating players'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Godot node is commonly used to display a 2D sprite?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'godotengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Godot node is commonly used to display a 2D sprite?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sprite2D', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which Godot node is commonly used to display a 2D sprite?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sprite2D'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Camera3D', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which Godot node is commonly used to display a 2D sprite?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Camera3D'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'RigidBody3D', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which Godot node is commonly used to display a 2D sprite?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'RigidBody3D'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which Godot node is commonly used to display a 2D sprite?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'godotengine'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which Godot node is commonly used to display a 2D sprite?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Sprite2D', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which Godot node is commonly used to display a 2D sprite?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Sprite2D'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Camera3D', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which Godot node is commonly used to display a 2D sprite?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Camera3D'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'RigidBody3D', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'godotengine'
  AND q.question_title = 'Which Godot node is commonly used to display a 2D sprite?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'RigidBody3D'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which C# access modifier hides a member from other classes?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'csharpgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which C# access modifier hides a member from other classes?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'private', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# access modifier hides a member from other classes?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'private'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'public', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# access modifier hides a member from other classes?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'public'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'protected internal always', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# access modifier hides a member from other classes?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'protected internal always'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which C# access modifier hides a member from other classes?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'csharpgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which C# access modifier hides a member from other classes?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'private', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# access modifier hides a member from other classes?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'private'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'public', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# access modifier hides a member from other classes?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'public'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'protected internal always', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# access modifier hides a member from other classes?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'protected internal always'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a C# class define?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'csharpgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a C# class define?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A blueprint for creating objects', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What does a C# class define?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A blueprint for creating objects'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only a texture asset', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What does a C# class define?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only a texture asset'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled shader blob', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What does a C# class define?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled shader blob'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a C# class define?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'csharpgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a C# class define?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A blueprint for creating objects', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What does a C# class define?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A blueprint for creating objects'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only a texture asset', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What does a C# class define?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only a texture asset'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A compiled shader blob', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What does a C# class define?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A compiled shader blob'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which C# keyword creates an instance of a class?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'csharpgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which C# keyword creates an instance of a class?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'new', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# keyword creates an instance of a class?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'new'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'malloc', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# keyword creates an instance of a class?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'malloc'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'spawn', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# keyword creates an instance of a class?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'spawn'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which C# keyword creates an instance of a class?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'csharpgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which C# keyword creates an instance of a class?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'new', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# keyword creates an instance of a class?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'new'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'malloc', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# keyword creates an instance of a class?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'malloc'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'spawn', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# keyword creates an instance of a class?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'spawn'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a C# property used for?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'csharpgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a C# property used for?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Controlled access to object data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What is a C# property used for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Controlled access to object data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiling native plugins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What is a C# property used for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiling native plugins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Drawing meshes on the GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What is a C# property used for?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Drawing meshes on the GPU'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a C# property used for?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'csharpgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a C# property used for?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Controlled access to object data', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What is a C# property used for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Controlled access to object data'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Compiling native plugins', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What is a C# property used for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Compiling native plugins'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Drawing meshes on the GPU', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'What is a C# property used for?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Drawing meshes on the GPU'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which C# collection stores key-value pairs?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'csharpgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which C# collection stores key-value pairs?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dictionary', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# collection stores key-value pairs?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dictionary'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Array only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# collection stores key-value pairs?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Array only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Queue only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# collection stores key-value pairs?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Queue only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which C# collection stores key-value pairs?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'csharpgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which C# collection stores key-value pairs?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Dictionary', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# collection stores key-value pairs?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Dictionary'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Array only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# collection stores key-value pairs?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Array only'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Queue only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'csharpgamedev'
  AND q.question_title = 'Which C# collection stores key-value pairs?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Queue only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a sprite in a 2D game?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'twodgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a sprite in a 2D game?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 2D image used as a game object', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is a sprite in a 2D game?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 2D image used as a game object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D mesh collider', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is a sprite in a 2D game?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D mesh collider'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An audio mixing bus', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is a sprite in a 2D game?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An audio mixing bus'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is a sprite in a 2D game?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'twodgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is a sprite in a 2D game?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 2D image used as a game object', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is a sprite in a 2D game?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 2D image used as a game object'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A 3D mesh collider', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is a sprite in a 2D game?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A 3D mesh collider'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'An audio mixing bus', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is a sprite in a 2D game?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'An audio mixing bus'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a tilemap store?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'twodgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a tilemap store?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A grid of reusable 2D tiles', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does a tilemap store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A grid of reusable 2D tiles'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only player high scores', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does a tilemap store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only player high scores'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network packets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does a tilemap store?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network packets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does a tilemap store?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'twodgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does a tilemap store?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A grid of reusable 2D tiles', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does a tilemap store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A grid of reusable 2D tiles'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Only player high scores', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does a tilemap store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Only player high scores'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Network packets', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does a tilemap store?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Network packets'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is parallax scrolling?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'twodgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is parallax scrolling?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Background layers moving at different speeds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is parallax scrolling?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Background layers moving at different speeds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Instant scene reload', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is parallax scrolling?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Instant scene reload'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio ducking', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is parallax scrolling?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio ducking'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What is parallax scrolling?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'twodgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What is parallax scrolling?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Background layers moving at different speeds', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is parallax scrolling?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Background layers moving at different speeds'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Instant scene reload', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is parallax scrolling?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Instant scene reload'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Audio ducking', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What is parallax scrolling?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Audio ducking'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does an axis-aligned bounding box help detect in 2D?', co.id, cat.id, 'easy', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'twodgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does an axis-aligned bounding box help detect in 2D?'
    AND q.level = 'easy' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Overlap between objects', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does an axis-aligned bounding box help detect in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Overlap between objects'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Texture compression errors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does an axis-aligned bounding box help detect in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Texture compression errors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Save-file corruption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does an axis-aligned bounding box help detect in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Save-file corruption'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'What does an axis-aligned bounding box help detect in 2D?', co.id, cat.id, 'easy', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'twodgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'What does an axis-aligned bounding box help detect in 2D?'
    AND q.level = 'easy' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Overlap between objects', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does an axis-aligned bounding box help detect in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Overlap between objects'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Texture compression errors', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does an axis-aligned bounding box help detect in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Texture compression errors'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'Save-file corruption', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'What does an axis-aligned bounding box help detect in 2D?'
  AND q.level = 'easy' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'Save-file corruption'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which camera approach keeps a 2D player in view?', co.id, cat.id, 'medium', 0, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'twodgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which camera approach keeps a 2D player in view?'
    AND q.level = 'medium' AND q.real_or_test = 0
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A follow camera', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'Which camera approach keeps a 2D player in view?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A follow camera'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A fixed cubemap', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'Which camera approach keeps a 2D player in view?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A fixed cubemap'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A VR headset only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'Which camera approach keeps a 2D player in view?'
  AND q.level = 'medium' AND q.real_or_test = 0
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A VR headset only'
);

INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)
SELECT 'Which camera approach keeps a 2D player in view?', co.id, cat.id, 'medium', 1, '01-01-2026', '01-01-2026', 1
FROM course co
INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = 'gamedev'
WHERE co.course_name = 'twodgamedev'
AND NOT EXISTS (
  SELECT 1 FROM questions q
  WHERE q.course_id = co.id AND q.question_title = 'Which camera approach keeps a 2D player in view?'
    AND q.level = 'medium' AND q.real_or_test = 1
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A follow camera', q.id, 1, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'Which camera approach keeps a 2D player in view?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A follow camera'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A fixed cubemap', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'Which camera approach keeps a 2D player in view?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A fixed cubemap'
);

INSERT INTO options (option_title, question_id, is_answer, status)
SELECT 'A VR headset only', q.id, 0, 1
FROM course co
INNER JOIN questions q ON q.course_id = co.id
WHERE co.course_name = 'twodgamedev'
  AND q.question_title = 'Which camera approach keeps a 2D player in view?'
  AND q.level = 'medium' AND q.real_or_test = 1
AND NOT EXISTS (
  SELECT 1 FROM options o
  WHERE o.question_id = q.id AND o.option_title = 'A VR headset only'
);

UPDATE questions q
INNER JOIN course c ON c.id = q.course_id
INNER JOIN category cat ON cat.id = c.category_id AND cat.category_name = 'gamedev'
SET q.category_id = cat.id
WHERE q.category_id <> cat.id;
