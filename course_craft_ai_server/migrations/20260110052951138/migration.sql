BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "profiles" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "profiles" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "fullName" text NOT NULL,
    "bio" text,
    "geminiApiKey" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR course_craft_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('course_craft_ai', '20260110052951138', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260110052951138', "timestamp" = now();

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
