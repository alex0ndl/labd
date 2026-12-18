-- 01_create_database.sql
-- Создание базы данных «Салон красоты».
-- Выполнять в служебной БД postgres (например, в pgAdmin: Query Tool на БД postgres).

CREATE DATABASE beauty_salon
    WITH ENCODING = 'UTF8'
         TEMPLATE = template0
         CONNECTION LIMIT = -1;

COMMENT ON DATABASE beauty_salon IS 'Курсовая работа: база данных салона красоты';
