-- 04_queries.sql
-- Запросы к БД «Салон красоты» (разделы 3 и 4 пояснительной записки).
-- Результат КАЖДОГО запроса сохраняется в отдельной таблице новой схемы queries:
--   ra_01 ... ra_20 - запросы реляционной алгебры (раздел 3),
--   q_01  ... q_49  - SQL-запросы (раздел 4).
-- Для скриншотов: в pgAdmin 4 Schemas -> queries -> Tables -> ПКМ на таблице -> View/Edit Data -> All Rows.
--
-- Выполнять в БД beauty_salon сразу после 02_create_tables.sql и 03_insert_data.sql,
-- целиком и по порядку: запросы раздела 4 изменяют данные и структуру таблиц схемы beauty.
-- Для повторного запуска сначала заново выполните 02_create_tables.sql и 03_insert_data.sql.

SET search_path TO beauty;

DROP SCHEMA IF EXISTS queries CASCADE;
CREATE SCHEMA queries;

-- ======================================================================
-- Часть 1. Запросы реляционной алгебры (раздел 3)
-- ======================================================================

-- Запрос РА №1: Вывести информацию об услугах, цена которых больше 2000 рублей:
--   R = service WHERE price > 2000
CREATE TABLE queries.ra_01 AS
SELECT * FROM service WHERE price > 2000 ORDER BY code;

-- Запрос РА №2: Вывести ФИО и телефоны всех клиентов:
--   R = customer [full_name, phone_number]
CREATE TABLE queries.ra_02 AS
SELECT full_name, phone_number FROM customer ORDER BY numb;

-- Запрос РА №3: Переименовать атрибут code в card_type_code в таблице типов карт:
--   R = dcard_type RENAME code AS card_type_code
CREATE TABLE queries.ra_03 AS
SELECT code AS card_type_code, name, spec, discount FROM dcard_type ORDER BY 1;

-- Запрос РА №4: Вывести информацию о клиентах, родившихся после 1 января 1995 года:
--   R = customer WHERE birth_date > '1995-01-01'
CREATE TABLE queries.ra_04 AS
SELECT * FROM customer WHERE birth_date > '1995-01-01' ORDER BY numb;

-- Запрос РА №5: Вывести название и цену услуг дешевле 1500 рублей:
--   R1 = service [name, price]
--   R = R1 WHERE price < 1500
CREATE TABLE queries.ra_05 AS
SELECT name, price FROM service WHERE price < 1500 ORDER BY name;

-- Запрос РА №6: Вывести единым списком названия типов карт и названия услуг:
--   R1 = dcard_type [name]
--   R2 = service [name]
--   R = R1 UNION R2
CREATE TABLE queries.ra_06 AS
SELECT name FROM dcard_type UNION SELECT name FROM service ORDER BY 1;

-- Запрос РА №7: Вывести номера клиентов, которые имеют карту и получали услуги:
--   R1 = customer WHERE card_number IS NOT NULL
--   R2 = R1 [numb] RENAME numb AS cl_num
--   R3 = service_provide [cl_num]
--   R = R2 INTERSECT R3
CREATE TABLE queries.ra_07 AS
SELECT numb AS cl_num FROM customer WHERE card_number IS NOT NULL INTERSECT SELECT cl_num FROM service_provide ORDER BY 1;

-- Запрос РА №8: Вывести коды услуг, которые ни разу не оказывались клиентам:
--   R1 = service [code] RENAME code AS service_code
--   R2 = service_provide [service_code]
--   R = R1 EXCEPT R2
CREATE TABLE queries.ra_08 AS
SELECT code AS service_code FROM service EXCEPT SELECT service_code FROM service_provide ORDER BY 1;

-- Запрос РА №9: Для каждой услуги вывести все существующие типы карт (декартово произведение):
--   R1 = service TIMES dcard_type
--   R = R1 [service.name, dcard_type.name]
CREATE TABLE queries.ra_09 AS
SELECT s.name AS "service.name", t.name AS "dcard_type.name" FROM service s, dcard_type t ORDER BY s.code, t.code;

-- Запрос РА №10: Вывести ФИО каждого клиента, имеющего карту, и название типа его карты:
--   R1 = customer TIMES dcard_type
--   R2 = R1 WHERE dcard = code
--   R = R2 [full_name, name]
CREATE TABLE queries.ra_10 AS
SELECT c.full_name, t.name FROM customer c, dcard_type t WHERE c.dcard = t.code ORDER BY c.numb;

-- Запрос РА №11: Вывести для каждого посещения код записи, название услуги, ее цену и дату/время оказания:
--   R1 = service_provide JOIN service ON service_provide.service_code = service.code
--   R = R1 [service_provide.code, service.name, service.price, service_provide.visit_datetime]
CREATE TABLE queries.ra_11 AS
SELECT p.code AS "service_provide.code", s.name AS "service.name", s.price AS "service.price", p.visit_datetime AS "service_provide.visit_datetime" FROM service_provide p JOIN service s ON p.service_code = s.code ORDER BY p.code;

-- Запрос РА №12: Вывести ФИО клиентов и размер скидки по их карте (естественное соединение):
--   R1 = dcard_type RENAME code AS dcard
--   R2 = customer JOIN R1
--   R = R2 [full_name, discount]
CREATE TABLE queries.ra_12 AS
SELECT c.full_name, t.discount FROM customer c JOIN dcard_type t ON c.dcard = t.code ORDER BY c.numb;

-- Запрос РА №13: Вывести слева всех клиентов, а справа название типа карты (если карта есть):
--   R1 = customer LEFT JOIN dcard_type ON customer.dcard = dcard_type.code
--   R = R1 [customer.full_name, dcard_type.name]
CREATE TABLE queries.ra_13 AS
SELECT c.full_name AS "customer.full_name", t.name AS "dcard_type.name" FROM customer c LEFT JOIN dcard_type t ON c.dcard = t.code ORDER BY c.numb;

-- Запрос РА №14: Вывести справа все услуги, а слева даты/время их оказания (если услуга оказывалась):
--   R1 = service_provide [service_code, visit_datetime]
--   R2 = R1 RIGHT JOIN service ON service_code = service.code
--   R = R2 [service.name, visit_datetime]
CREATE TABLE queries.ra_14 AS
SELECT s.name AS "service.name", p.visit_datetime FROM service_provide p RIGHT JOIN service s ON p.service_code = s.code ORDER BY s.code, p.visit_datetime;

-- Запрос РА №15: Вывести информацию об услугах, оказанных в октябре 2026 года:
--   R = service_provide WHERE visit_datetime >= '2026-10-01' AND visit_datetime < '2026-11-01'
CREATE TABLE queries.ra_15 AS
SELECT * FROM service_provide WHERE visit_datetime >= '2026-10-01' AND visit_datetime < '2026-11-01' ORDER BY code;

-- Запрос РА №16: Вывести ФИО и дату рождения клиентов, имеющих карту типа VIP:
--   R1 = dcard_type WHERE name = 'VIP'
--   R2 = R1 RENAME code AS dcard
--   R3 = customer JOIN R2
--   R = R3 [full_name, birth_date]
CREATE TABLE queries.ra_16 AS
SELECT c.full_name, c.birth_date FROM customer c JOIN dcard_type t ON c.dcard = t.code WHERE t.name = 'VIP' ORDER BY c.numb;

-- Запрос РА №17: Вывести коды клиентов, которым оказывались все услуги продолжительностью более 100 минут (деление):
--   R1 = service_provide [cl_num, service_code]
--   R2 = service WHERE duration > 100
--   R3 = R2 [code] RENAME code AS service_code
--   R = R1 DIVIDEBY R3
CREATE TABLE queries.ra_17 AS
SELECT cl_num FROM service_provide WHERE service_code IN (SELECT code FROM service WHERE duration > 100) GROUP BY cl_num HAVING COUNT(DISTINCT service_code) = (SELECT COUNT(*) FROM service WHERE duration > 100) ORDER BY cl_num;

-- Запрос РА №18: Вывести ФИО клиентов, посещавших салон в ноябре 2026 года:
--   R1 = service_provide WHERE visit_datetime >= '2026-11-01'
--   R2 = R1 [cl_num] RENAME cl_num AS numb
--   R3 = customer JOIN R2
--   R = R3 [full_name]
CREATE TABLE queries.ra_18 AS
SELECT DISTINCT c.full_name FROM customer c JOIN service_provide p ON c.numb = p.cl_num WHERE p.visit_datetime >= '2026-11-01' ORDER BY c.full_name;

-- Запрос РА №19: Вывести название и цену услуг, оказанных клиенту с номером 3:
--   R1 = service_provide WHERE cl_num = 3
--   R2 = R1 JOIN service ON service_code = service.code
--   R = R2 [service.name, service.price]
CREATE TABLE queries.ra_19 AS
SELECT DISTINCT s.name AS "service.name", s.price AS "service.price" FROM service_provide p JOIN service s ON p.service_code = s.code WHERE p.cl_num = 3 ORDER BY 1;

-- Запрос РА №20: Вывести ФИО клиентов, которым оказывалась услуга «Мужская стрижка»:
--   R1 = service WHERE name = 'Мужская стрижка'
--   R2 = R1 [code] RENAME code AS service_code
--   R3 = service_provide JOIN R2
--   R4 = R3 [cl_num] RENAME cl_num AS numb
--   R5 = customer JOIN R4
--   R = R5 [full_name]
CREATE TABLE queries.ra_20 AS
SELECT DISTINCT c.full_name FROM customer c JOIN service_provide p ON c.numb = p.cl_num JOIN service s ON s.code = p.service_code WHERE s.name = 'Мужская стрижка' ORDER BY c.full_name;

-- ======================================================================
-- Часть 2. SQL-запросы (раздел 4)
-- ======================================================================

-- ----------------------------------------------------------------------
-- 1. Запросы с выбором строк по условию
-- ----------------------------------------------------------------------

-- Запрос №1: Вывести информацию об услугах продолжительностью более 60 минут
CREATE TABLE queries.q_01 AS
SELECT *
FROM service
WHERE duration > 60;

-- Запрос №2: Вывести клиентов с телефоном в коде +7 (903) или +7 (916), кроме родившихся до 1990 года
CREATE TABLE queries.q_02 AS
SELECT *
FROM customer
WHERE (phone_number LIKE '+7 (903)%'
       OR phone_number LIKE '+7 (916)%')
  AND NOT birth_date < '1990-01-01';

-- Запрос №3: Вывести услуги стоимостью от 1000 до 2000 рублей, кроме «Педикюр», а также услуги короче 40 минут
CREATE TABLE queries.q_03 AS
SELECT *
FROM service
WHERE price BETWEEN 1000 AND 2000
  AND NOT name = 'Педикюр'
   OR duration < 40;

-- Запрос №4: Вывести название и стоимость услуг с наценкой 10%
CREATE TABLE queries.q_04 AS
SELECT name, price * 1.1 AS price_with_markup
FROM service;

-- Запрос №5: Вывести информацию об услугах «Педикюр» и «Массаж лица»
CREATE TABLE queries.q_05 AS
SELECT *
FROM service
WHERE name IN ('Педикюр', 'Массаж лица');

-- Запрос №6: Вывести информацию о клиентах, родившихся между 1985 и 1995 годами
CREATE TABLE queries.q_06 AS
SELECT *
FROM customer
WHERE birth_date >= '1985-01-01'
  AND birth_date <= '1995-12-31';

-- Запрос №7: Вывести информацию о клиентах, ФИО которых начинается на «К»
CREATE TABLE queries.q_07 AS
SELECT *
FROM customer
WHERE full_name LIKE 'К%';

-- Запрос №8: Вывести информацию о клиентах, у которых нет карты
CREATE TABLE queries.q_08 AS
SELECT *
FROM customer
WHERE card_number IS NULL;

-- ----------------------------------------------------------------------
-- 2. Запросы на теоретико-множественные реляционные операции
-- ----------------------------------------------------------------------

-- Запрос №9: Объединить названия типов карт и названий услуг в один список
CREATE TABLE queries.q_09 AS
SELECT name FROM dcard_type
UNION
SELECT name FROM service;

-- Запрос №10: Найти номера клиентов, которые имеют карту и получали услуги
CREATE TABLE queries.q_10 AS
SELECT numb FROM customer
WHERE card_number IS NOT NULL
INTERSECT
SELECT cl_num FROM service_provide;

-- Запрос №11: Вывести коды услуг, которые ни разу не оказывались
CREATE TABLE queries.q_11 AS
SELECT code FROM service
EXCEPT
SELECT service_code FROM service_provide;

-- Запрос №12: Вывести декартово произведение названий услуг и названий типов карт
CREATE TABLE queries.q_12 AS
SELECT service.name AS service_name,
       dcard_type.name AS card_type_name
FROM service, dcard_type;

-- ----------------------------------------------------------------------
-- 3. Многотабличные запросы
-- ----------------------------------------------------------------------

-- Запрос №13: Вывести ФИО клиентов и названия их карт, если скидка по карте больше 10%
CREATE TABLE queries.q_13 AS
SELECT c.full_name, t.name
FROM customer c, dcard_type t
WHERE c.dcard = t.code
  AND t.discount > 10;

-- Запрос №14: Вывести ФИО клиента, название услуги и дату/время для посещений в октябре 2026 года
CREATE TABLE queries.q_14 AS
SELECT c.full_name, s.name, p.visit_datetime
FROM customer c, service s, service_provide p
WHERE c.numb = p.cl_num
  AND s.code = p.service_code
  AND p.visit_datetime >= '2026-10-01'
  AND p.visit_datetime < '2026-11-01';

-- Запрос №15: Вывести ФИО клиента, тип его карты, название и цену услуги для всех посещений
CREATE TABLE queries.q_15 AS
SELECT c.full_name, t.name AS card_type,
       s.name AS service, s.price
FROM customer c, dcard_type t,
     service s, service_provide p
WHERE c.numb = p.cl_num
  AND c.dcard = t.code
  AND s.code = p.service_code;

-- Запрос №16: Вывести всех клиентов и названия их карт (если карта есть)
CREATE TABLE queries.q_16 AS
SELECT c.full_name, t.name
FROM customer c LEFT JOIN dcard_type t
  ON c.dcard = t.code;

-- Запрос №17: Вывести все услуги и даты/время их оказания (если услуга оказывалась)
CREATE TABLE queries.q_17 AS
SELECT s.name, p.visit_datetime
FROM service_provide p RIGHT JOIN service s
  ON p.service_code = s.code;

-- Запрос №18: Вывести количество посещений по каждому клиенту
CREATE TABLE queries.q_18 AS
SELECT cl_num, COUNT(*) AS visits
FROM service_provide
GROUP BY cl_num
ORDER BY cl_num;

-- Запрос №19: Вывести общую стоимость всех оказанных услуг (без учета скидок)
CREATE TABLE queries.q_19 AS
SELECT SUM(s.price) AS total_price
FROM service_provide p, service s
WHERE p.service_code = s.code;

-- Запрос №20: Вывести ФИО клиентов и их возраст в полных годах на 30.11.2026
CREATE TABLE queries.q_20 AS
SELECT full_name,
       EXTRACT(YEAR FROM AGE(DATE '2026-11-30', birth_date))::int AS age
FROM customer;

-- Запрос №21: Вывести коды посещений и дату/время посещения в формате ДД.ММ.ГГГГ ЧЧ:ММ
CREATE TABLE queries.q_21 AS
SELECT code,
       TO_CHAR(visit_datetime, 'DD.MM.YYYY HH24:MI') AS visit
FROM service_provide;

-- Запрос №22: Вывести коды посещений и дату/время рекомендуемого повторного посещения (через 30 дней)
CREATE TABLE queries.q_22 AS
SELECT code,
       visit_datetime + INTERVAL '30 days' AS next_visit
FROM service_provide;

-- Запрос №23: Вывести количество посещений по каждой услуге
CREATE TABLE queries.q_23 AS
SELECT s.name, COUNT(*) AS visits
FROM service_provide p, service s
WHERE p.service_code = s.code
GROUP BY s.name
ORDER BY s.name;

-- Запрос №24: Вывести количество оказаний каждой услуги каждому клиенту
CREATE TABLE queries.q_24 AS
SELECT cl_num, service_code, COUNT(*) AS cnt
FROM service_provide
GROUP BY cl_num, service_code
ORDER BY cl_num, service_code;

-- Запрос №25: Вывести названия услуг, которые оказывались более одного раза, и количество оказаний
CREATE TABLE queries.q_25 AS
SELECT s.name, COUNT(*) AS cnt
FROM service_provide p, service s
WHERE p.service_code = s.code
GROUP BY s.name
HAVING COUNT(*) > 1
ORDER BY cnt DESC, s.name;

-- Запрос №26: Вывести информацию о клиентах по дате рождения по убыванию
CREATE TABLE queries.q_26 AS
SELECT *
FROM customer
ORDER BY birth_date DESC;

-- ----------------------------------------------------------------------
-- 4. Запросы на модификацию таблиц
-- ----------------------------------------------------------------------

-- Запрос №27: Добавить нового клиента (приведена добавленная строка)
INSERT INTO customer (full_name, birth_date, phone_number,
                      card_number, dcard)
VALUES ('Громова Ирина Александровна', '2000-02-20',
        '+7 (915) 123-45-13', '1001-0013', 5);
-- сохранение результата запроса №27 в таблицу queries.q_27
CREATE TABLE queries.q_27 AS
SELECT * FROM customer WHERE numb = 13;

-- Запрос №28: Добавить в таблицу услуг «премиальные» версии услуг дороже 3000 рублей с ценой на 20% выше и продолжительностью на 15 минут больше (приведены добавленные строки)
INSERT INTO service (name, price, duration, spec)
SELECT name || ' (премиум)', price * 1.2,
       duration + 15, spec
FROM service
WHERE price > 3000;
-- сохранение результата запроса №28 в таблицу queries.q_28
CREATE TABLE queries.q_28 AS
SELECT * FROM service WHERE name LIKE '%(премиум)' ORDER BY code;

-- Запрос №29: Изменить цену услуги «Укладка» на 1600 рублей (приведена измененная строка)
UPDATE service
SET price = 1600
WHERE name = 'Укладка';
-- сохранение результата запроса №29 в таблицу queries.q_29
CREATE TABLE queries.q_29 AS
SELECT * FROM service WHERE name = 'Укладка';

-- Запрос №30: Повысить на 5% цену услуг, цена которых ниже средней цены всех услуг (приведен список услуг после обновления)
UPDATE service
SET price = ROUND(price * 1.05, 2)
WHERE price < (SELECT AVG(price) FROM service);
-- сохранение результата запроса №30 в таблицу queries.q_30
CREATE TABLE queries.q_30 AS
SELECT code, name, price FROM service ORDER BY code;

-- Запрос №31: Удалить услугу «Наращивание ресниц (премиум)» (приведены оставшиеся «премиальные» услуги)
DELETE FROM service
WHERE name = 'Наращивание ресниц (премиум)';
-- сохранение результата запроса №31 в таблицу queries.q_31
CREATE TABLE queries.q_31 AS
SELECT code, name, price FROM service WHERE name LIKE '%(премиум)' ORDER BY code;

-- Запрос №32: Удалить услуги, которые ни разу не оказывались (на основе service_provide) (приведен список оставшихся услуг)
DELETE FROM service
WHERE code NOT IN
      (SELECT service_code FROM service_provide);
-- сохранение результата запроса №32 в таблицу queries.q_32
CREATE TABLE queries.q_32 AS
SELECT code, name, price FROM service ORDER BY code;

-- Запрос №33: Удалить клиентов, у которых нет посещений (приведен список оставшихся клиентов)
DELETE FROM customer
WHERE numb NOT IN
      (SELECT cl_num FROM service_provide);
-- сохранение результата запроса №33 в таблицу queries.q_33
CREATE TABLE queries.q_33 AS
SELECT numb, full_name, card_number, dcard FROM customer ORDER BY numb;

-- Запрос №34: Удалить посещения клиента «Орлов Сергей Михайлович» (на основе customer) (приведено число оставшихся записей об оказанных услугах)
DELETE FROM service_provide
WHERE cl_num IN
      (SELECT numb FROM customer
       WHERE full_name = 'Орлов Сергей Михайлович');
-- сохранение результата запроса №34 в таблицу queries.q_34
CREATE TABLE queries.q_34 AS
SELECT COUNT(*) AS remaining_visits FROM service_provide;

-- ----------------------------------------------------------------------
-- 5. Многотабличные запросы с использованием подзапросов
-- ----------------------------------------------------------------------

-- Запрос №35: Вывести информацию о клиентах, которым оказывалась услуга дороже средней цены услуг
CREATE TABLE queries.q_35 AS
SELECT DISTINCT c.*
FROM customer c
JOIN service_provide p ON c.numb = p.cl_num
JOIN service s ON s.code = p.service_code
WHERE s.price > (SELECT AVG(price) FROM service)
ORDER BY c.numb;

-- Запрос №36: Вывести информацию об услугах дороже, чем «Педикюр»
CREATE TABLE queries.q_36 AS
SELECT *
FROM service
WHERE price > (SELECT price FROM service
               WHERE name = 'Педикюр')
ORDER BY code;

-- Запрос №37: Вывести информацию о типах карт со скидкой выше средней
CREATE TABLE queries.q_37 AS
SELECT *
FROM dcard_type
WHERE discount > (SELECT AVG(discount)
                   FROM dcard_type)
ORDER BY code;

-- Запрос №38: Вывести информацию об услугах, которые дороже любой услуги продолжительностью 30 минут
CREATE TABLE queries.q_38 AS
SELECT *
FROM service
WHERE price > ANY (SELECT price FROM service
                  WHERE duration = 30)
ORDER BY code;

-- Запрос №39: Вывести информацию об услугах, которые дороже всех услуг продолжительностью менее 60 минут
CREATE TABLE queries.q_39 AS
SELECT *
FROM service
WHERE price > ALL (SELECT price FROM service
                  WHERE duration < 60)
ORDER BY code;

-- Запрос №40: Вывести информацию об услугах, оказанных клиенту с номером 3
CREATE TABLE queries.q_40 AS
SELECT *
FROM service
WHERE code IN (SELECT service_code
              FROM service_provide
              WHERE cl_num = 3)
ORDER BY code;

-- Запрос №41: Вывести информацию о клиентах, которые получали услуги
CREATE TABLE queries.q_41 AS
SELECT *
FROM customer c
WHERE EXISTS (SELECT 1 FROM service_provide p
              WHERE p.cl_num = c.numb)
ORDER BY c.numb;

-- Запрос №42: Вывести информацию об услугах, оказанных самому молодому клиенту
CREATE TABLE queries.q_42 AS
SELECT *
FROM service
WHERE code IN
  (SELECT service_code FROM service_provide
   WHERE cl_num =
     (SELECT numb FROM customer
      WHERE birth_date =
        (SELECT MAX(birth_date) FROM customer)))
ORDER BY code;

-- Запрос №43: Вывести информацию о клиентах, которым оказывалась услуга дороже средней цены и у которых карта со скидкой не менее 10%
CREATE TABLE queries.q_43 AS
SELECT *
FROM customer
WHERE numb IN
  (SELECT cl_num FROM service_provide
   WHERE service_code IN
     (SELECT code FROM service
      WHERE price >
        (SELECT AVG(price) FROM service)))
  AND dcard IN
  (SELECT code FROM dcard_type
   WHERE discount >= 10)
ORDER BY numb;

-- ----------------------------------------------------------------------
-- 6. Запросы на изменение структуры существующей таблицы
-- ----------------------------------------------------------------------

-- Запрос №44: Добавить столбец email в таблицу клиентов (приведен список столбцов таблицы)
ALTER TABLE customer
ADD email VARCHAR(100);
-- сохранение результата запроса №44 в таблицу queries.q_44
CREATE TABLE queries.q_44 AS
SELECT column_name::text AS column_name, data_type::text AS data_type, is_nullable::text AS is_nullable FROM information_schema.columns WHERE table_schema = 'beauty' AND table_name = 'customer' ORDER BY ordinal_position;

-- Запрос №45: Добавить проверку, что цена услуги больше нуля (приведен список ограничений таблицы service)
ALTER TABLE service
ADD CONSTRAINT ck_service_price_positive
CHECK (price > 0);
-- сохранение результата запроса №45 в таблицу queries.q_45
CREATE TABLE queries.q_45 AS
SELECT conname::text AS conname, pg_get_constraintdef(oid) AS definition FROM pg_constraint WHERE conrelid = 'beauty.service'::regclass ORDER BY conname;

-- Запрос №46: Удалить столбец email из таблицы клиентов (приведен список столбцов таблицы)
ALTER TABLE customer
DROP COLUMN email;
-- сохранение результата запроса №46 в таблицу queries.q_46
CREATE TABLE queries.q_46 AS
SELECT column_name::text AS column_name, data_type::text AS data_type, is_nullable::text AS is_nullable FROM information_schema.columns WHERE table_schema = 'beauty' AND table_name = 'customer' ORDER BY ordinal_position;

-- Запрос №47: Удалить проверку цены услуги на положительность (приведен список ограничений таблицы service)
ALTER TABLE service
DROP CONSTRAINT ck_service_price_positive;
-- сохранение результата запроса №47 в таблицу queries.q_47
CREATE TABLE queries.q_47 AS
SELECT conname::text AS conname, pg_get_constraintdef(oid) AS definition FROM pg_constraint WHERE conrelid = 'beauty.service'::regclass ORDER BY conname;

-- Запрос №48: Изменить тип данных продолжительности услуги на integer (приведен тип столбца). Для соответствия разделу 2.2 после демонстрации тип возвращается к smallint
ALTER TABLE service
ALTER COLUMN duration TYPE INTEGER;
-- сохранение результата запроса №48 в таблицу queries.q_48
CREATE TABLE queries.q_48 AS
SELECT column_name::text AS column_name, data_type::text AS data_type FROM information_schema.columns WHERE table_schema = 'beauty' AND table_name = 'service' AND column_name = 'duration';
-- возврат исходного типа данных (для соответствия разделу 2.2)
ALTER TABLE service
ALTER COLUMN duration TYPE SMALLINT;

-- Запрос №49: Создать архивную таблицу посещений до октября 2026 года и добавить в нее первичный ключ (приведены ограничения архивной таблицы). После демонстрации архивная таблица удаляется
DROP TABLE IF EXISTS service_provide_archive;

CREATE TABLE service_provide_archive AS
SELECT * FROM service_provide
WHERE visit_datetime < '2026-10-01';

ALTER TABLE service_provide_archive
ADD CONSTRAINT pk_service_provide_archive
PRIMARY KEY (code);
-- сохранение результата запроса №49 в таблицу queries.q_49
CREATE TABLE queries.q_49 AS
SELECT conname::text AS conname, pg_get_constraintdef(oid) AS definition FROM pg_constraint WHERE conrelid = 'beauty.service_provide_archive'::regclass;
DROP TABLE service_provide_archive;
