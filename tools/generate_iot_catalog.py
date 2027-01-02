#!/usr/bin/env python3
"""Generate IoT course images and append IoT rows to the demo catalog."""

from __future__ import annotations

import re
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

from iot_catalog import IOT_COURSES, IOT_QUESTIONS, IOT_TRENDING_SLUGS

ROOT = Path(__file__).resolve().parents[1]
IMG_DIR = ROOT / "public" / "assets" / "img" / "course"
IMG_DIR_LEGACY = ROOT / "assets" / "img" / "course"
SETUP_PATH = ROOT / "database" / "setup_course2quiz.sql"
PATCH_PATH = ROOT / "database" / "patches" / "seed_iot_courses.sql"
DATE = "01-01-2026"
CATEGORY_ID = 11
CATEGORY_TITLE = "Internet of Things"
CATEGORY_SLUG = "iot"
FIRST_COURSE_ID = 299
FIRST_QUESTION_ID = 2981

PALETTES = [
    "#0b3d2e",
    "#1d3557",
    "#3d348b",
    "#9b2226",
    "#005f73",
    "#6a4c93",
    "#bc6c25",
    "#2a9d8f",
]


def escape_sql(value: str) -> str:
    return value.replace("\\", "\\\\").replace("'", "''")


def trending_flag(slug: str) -> int:
    return 1 if slug in IOT_TRENDING_SLUGS else 0


def make_images() -> None:
    IMG_DIR.mkdir(parents=True, exist_ok=True)
    IMG_DIR_LEGACY.mkdir(parents=True, exist_ok=True)
    try:
        font_lg = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 28)
        font_sm = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf", 18)
    except OSError:
        font_lg = ImageFont.load_default()
        font_sm = ImageFont.load_default()

    for idx, (title, slug, _cat) in enumerate(IOT_COURSES):
        color = PALETTES[idx % len(PALETTES)]
        for suffix in ("", "_thumb"):
            w, h = (800, 450) if suffix == "" else (320, 180)
            img = Image.new("RGB", (w, h), color)
            draw = ImageDraw.Draw(img)
            words = title.split()
            split_at = len(words) // 2 + len(words) % 2
            line1 = " ".join(words[:split_at])
            line2 = " ".join(words[split_at:])
            if line2 == "":
                line1, line2 = title, ""
            draw.text((w // 2, h // 2 - (12 if line2 else 0)), line1, fill="white", font=font_lg, anchor="mm")
            if line2:
                draw.text((w // 2, h // 2 + 28), line2, fill="#e0e0e0", font=font_sm, anchor="mm")
            path = IMG_DIR / f"{slug}{suffix}.png"
            img.save(path, "PNG")
            (IMG_DIR_LEGACY / path.name).write_bytes(path.read_bytes())
            print(f"Wrote {path}")


def emit_setup_fragments() -> tuple[str, str, str, str]:
    category_sql = (
        f"(10, 'Game Development', 'gamedev', 0, '{DATE}', 1),\n"
        f"({CATEGORY_ID}, '{CATEGORY_TITLE}', '{CATEGORY_SLUG}', 0, '{DATE}', 1);"
    )
    course_rows = []
    question_rows = []
    option_rows = []
    qid = FIRST_QUESTION_ID
    for offset, (title, slug, _cat) in enumerate(IOT_COURSES):
        course_id = FIRST_COURSE_ID + offset
        img = f"assets/img/course/{slug}_thumb.png"
        course_rows.append(
            f"({course_id}, '{escape_sql(title)}', '{escape_sql(slug)}', {CATEGORY_ID}, "
            f"'{img}', '{DATE}', '{DATE}', 1, {trending_flag(slug)})"
        )
        for q_title, level, options in IOT_QUESTIONS[slug]:
            for real_or_test in (0, 1):
                question_rows.append(
                    f"({qid}, '{escape_sql(q_title)}', {course_id}, {CATEGORY_ID}, '{level}', "
                    f"{real_or_test}, '{DATE}', '{DATE}', 1)"
                )
                for opt_title, is_answer in options:
                    option_rows.append(f"('{escape_sql(opt_title)}', {qid}, {is_answer}, 1)")
                qid += 1
    return category_sql, ",\n".join(course_rows), ",\n".join(question_rows), ",\n".join(option_rows)


def splice_setup_sql() -> None:
    text = SETUP_PATH.read_text(encoding="utf-8")
    if f"({CATEGORY_ID}, '{CATEGORY_TITLE}', '{CATEGORY_SLUG}'" in text:
        print("Setup SQL already contains Internet of Things; skipping splice")
        return

    category_sql, course_sql, question_sql, option_sql = emit_setup_fragments()
    old_category = f"(10, 'Game Development', 'gamedev', 0, '{DATE}', 1);"
    if old_category not in text:
        raise RuntimeError("Could not find Game Development category row")
    text = text.replace(old_category, category_sql, 1)

    old_course = f"(298, 'Narrative Design', 'narrativedesign', 10, 'assets/img/course/narrativedesign_thumb.png', '{DATE}', '{DATE}', 1, 0);"
    if old_course not in text:
        raise RuntimeError("Could not find last Game Development course row")
    text = text.replace(
        old_course,
        f"(298, 'Narrative Design', 'narrativedesign', 10, 'assets/img/course/narrativedesign_thumb.png', '{DATE}', '{DATE}', 1, 0),\n{course_sql};",
        1,
    )

    old_question = (
        f"(2980, 'Why do narrative designers track player knowledge?', 298, 10, 'medium', 1, '{DATE}', '{DATE}', 1);"
    )
    if old_question not in text:
        raise RuntimeError("Could not find last catalog question row")
    text = text.replace(old_question, old_question[:-1] + ",\n" + question_sql + ";", 1)

    old_option_end = "('To set the physics timestep', 2980, 0, 1);"
    if old_option_end not in text:
        raise RuntimeError("Could not find last catalog option row")
    text = text.replace(old_option_end, old_option_end[:-1] + ",\n" + option_sql + ";", 1)
    SETUP_PATH.write_text(text, encoding="utf-8")
    print(f"Updated {SETUP_PATH}")


def emit_patch_sql() -> str:
    trending_on = ", ".join(f"'{escape_sql(slug)}'" for slug in IOT_TRENDING_SLUGS)
    trending_off = ", ".join(
        f"'{escape_sql(slug)}'" for _title, slug, _cat in IOT_COURSES if slug not in IOT_TRENDING_SLUGS
    )
    lines = [
        "-- Add the Internet of Things category, courses, quiz rows, and trending flags.",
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
        "INSERT INTO category (id, category_title, category_name, parent_id, created, status, trending)",
        f"SELECT {CATEGORY_ID}, '{CATEGORY_TITLE}', '{CATEGORY_SLUG}', 0, '{DATE}', 1, 0",
        f"WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = '{CATEGORY_SLUG}')",
        f"  AND NOT EXISTS (SELECT 1 FROM category WHERE id = {CATEGORY_ID});",
        "",
        "INSERT INTO category (category_title, category_name, parent_id, created, status, trending)",
        f"SELECT '{CATEGORY_TITLE}', '{CATEGORY_SLUG}', 0, '{DATE}', 1, 0",
        f"WHERE NOT EXISTS (SELECT 1 FROM category WHERE category_name = '{CATEGORY_SLUG}');",
        "",
    ]

    for offset, (title, slug, _cat) in enumerate(IOT_COURSES):
        course_id = FIRST_COURSE_ID + offset
        img = f"assets/img/course/{slug}_thumb.png"
        flag = trending_flag(slug)
        lines.extend(
            [
                "INSERT INTO course (id, course_title, course_name, category_id, image_link, created, updated, status, trending)",
                f"SELECT {course_id}, '{escape_sql(title)}', '{escape_sql(slug)}', c.id, '{img}', '{DATE}', '{DATE}', 1, {flag}",
                f"FROM category c WHERE c.category_name = '{CATEGORY_SLUG}'",
                f"AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = '{escape_sql(slug)}')",
                f"AND NOT EXISTS (SELECT 1 FROM course WHERE id = {course_id});",
                "",
                "INSERT INTO course (course_title, course_name, category_id, image_link, created, updated, status, trending)",
                f"SELECT '{escape_sql(title)}', '{escape_sql(slug)}', c.id, '{img}', '{DATE}', '{DATE}', 1, {flag}",
                f"FROM category c WHERE c.category_name = '{CATEGORY_SLUG}'",
                f"AND NOT EXISTS (SELECT 1 FROM course WHERE course_name = '{escape_sql(slug)}');",
                "",
                "UPDATE course",
                f"SET image_link = '{img}', status = 1, updated = '{DATE}', trending = {flag}",
                f"WHERE course_name = '{escape_sql(slug)}';",
                "",
            ]
        )

    for title, slug, _cat in IOT_COURSES:
        for q_title, level, options in IOT_QUESTIONS[slug]:
            for real_or_test in (0, 1):
                lines.extend(
                    [
                        "INSERT INTO questions (question_title, course_id, category_id, level, real_or_test, created, updated, status)",
                        f"SELECT '{escape_sql(q_title)}', co.id, cat.id, '{level}', {real_or_test}, '{DATE}', '{DATE}', 1",
                        "FROM course co",
                        f"INNER JOIN category cat ON cat.id = co.category_id AND cat.category_name = '{CATEGORY_SLUG}'",
                        f"WHERE co.course_name = '{escape_sql(slug)}'",
                        "AND NOT EXISTS (",
                        "  SELECT 1 FROM questions q",
                        f"  WHERE q.course_id = co.id AND q.question_title = '{escape_sql(q_title)}'",
                        f"    AND q.level = '{level}' AND q.real_or_test = {real_or_test}",
                        ");",
                        "",
                    ]
                )
                for opt_title, is_answer in options:
                    lines.extend(
                        [
                            "INSERT INTO options (option_title, question_id, is_answer, status)",
                            f"SELECT '{escape_sql(opt_title)}', q.id, {is_answer}, 1",
                            "FROM course co",
                            "INNER JOIN questions q ON q.course_id = co.id",
                            f"WHERE co.course_name = '{escape_sql(slug)}'",
                            f"  AND q.question_title = '{escape_sql(q_title)}'",
                            f"  AND q.level = '{level}' AND q.real_or_test = {real_or_test}",
                            "AND NOT EXISTS (",
                            "  SELECT 1 FROM options o",
                            f"  WHERE o.question_id = q.id AND o.option_title = '{escape_sql(opt_title)}'",
                            ");",
                            "",
                        ]
                    )

    lines.extend(
        [
            "UPDATE course",
            "SET trending = 1",
            f"WHERE course_name IN ({trending_on});",
            "",
            "UPDATE course",
            "SET trending = 0",
            f"WHERE course_name IN ({trending_off});",
            "",
            "UPDATE category",
            "SET trending = 0",
            f"WHERE category_name = '{CATEGORY_SLUG}';",
            "",
        ]
    )
    return "\n".join(lines)


def validate() -> None:
    if len(IOT_COURSES) != 30:
        raise RuntimeError(f"Expected 30 IoT courses, found {len(IOT_COURSES)}")
    slugs = [slug for _title, slug, _cat in IOT_COURSES]
    if len(set(slugs)) != 30:
        raise RuntimeError("IoT course slugs must be unique")
    if not (5 <= len(IOT_TRENDING_SLUGS) <= 7):
        raise RuntimeError("Mark 5 to 7 IoT courses as trending")
    missing = [slug for slug in slugs if slug not in IOT_QUESTIONS]
    if missing:
        raise RuntimeError(f"Missing questions for: {', '.join(missing)}")
    setup = SETUP_PATH.read_text(encoding="utf-8")
    existing = set(re.findall(r"\((\d+), '[^']*', '([^']+)', (\d+), 'assets/img/course/", setup))
    existing_slugs = {slug for _id, slug, _cat in existing}
    collisions = [slug for slug in slugs if slug in existing_slugs and "iot" not in setup[setup.find(slug) - 20 : setup.find(slug) + 20]]
    # After splice, IoT slugs exist in setup; only fail if a non-IoT collision exists before splice.
    if f"({CATEGORY_ID}, '{CATEGORY_TITLE}', '{CATEGORY_SLUG}'" not in setup:
        collisions = [slug for slug in slugs if slug in existing_slugs]
        if collisions:
            raise RuntimeError(f"Slug collision with existing catalog: {', '.join(collisions)}")
    for slug, questions in IOT_QUESTIONS.items():
        if len(questions) != 5:
            raise RuntimeError(f"{slug} must have 5 questions, found {len(questions)}")
        for q_title, _level, options in questions:
            if len(options) != 3:
                raise RuntimeError(f"{slug!r} question {q_title!r} must have 3 options")
            answers = [flag for _opt, flag in options if flag == 1]
            if len(answers) != 1:
                raise RuntimeError(f"{slug!r} question {q_title!r} must have exactly one correct option")


def main() -> None:
    validate()
    make_images()
    splice_setup_sql()
    PATCH_PATH.write_text(emit_patch_sql() + "\n", encoding="utf-8")
    print(f"Wrote {PATCH_PATH}")


if __name__ == "__main__":
    main()
