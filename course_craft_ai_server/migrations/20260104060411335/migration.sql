BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "contents" (
    "id" bigserial PRIMARY KEY,
    "topicId" bigint NOT NULL,
    "body" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "courses" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "name" text NOT NULL,
    "instructions" text NOT NULL,
    "duration" bigint NOT NULL,
    "examCount" bigint,
    "createdAt" timestamp without time zone NOT NULL,
    "status" text NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "exam" (
    "id" bigserial PRIMARY KEY,
    "courseId" bigint NOT NULL,
    "examName" text NOT NULL,
    "examDetail" text NOT NULL,
    "topic" text NOT NULL,
    "status" text NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "exam_content" (
    "id" bigserial PRIMARY KEY,
    "examId" bigint NOT NULL,
    "question" text NOT NULL,
    "questionType" text NOT NULL,
    "options" json,
    "correctIndex" bigint
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "profiles" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "fullName" text NOT NULL,
    "bio" text,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "topics" (
    "id" bigserial PRIMARY KEY,
    "courseId" bigint NOT NULL,
    "topic" text NOT NULL,
    "day" bigint NOT NULL,
    "instructions" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "status" text NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "users" (
    "id" bigserial PRIMARY KEY,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR course_craft_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('course_craft_ai', '20260104060411335', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260104060411335', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20251208110333922-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110333922-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20251208110420531-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110420531-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20251208110412389-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110412389-v3-0-0', "timestamp" = now();


COMMIT;
