--liquibase formatted sql

--changeset sharecart:001-enable-pgcrypto
--comment: Enable pgcrypto extension for gen_random_uuid() support
CREATE EXTENSION IF NOT EXISTS pgcrypto;
