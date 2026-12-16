BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "study_card" (
    "id" bigserial PRIMARY KEY,
    "deckTitle" text NOT NULL,
    "question" text NOT NULL,
    "answer" text NOT NULL,
    "difficulty" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "study_deck" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "topic" text NOT NULL,
    "description" text NOT NULL,
    "authorName" text NOT NULL,
    "likes" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR ai_study_buddy
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('ai_study_buddy', '20261216173646707', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216173646707', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
