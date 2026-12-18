-- 02_create_tables.sql
-- Создание схемы и таблиц. Выполнять в БД beauty_salon.

DROP SCHEMA IF EXISTS beauty CASCADE;
CREATE SCHEMA beauty;
SET search_path TO beauty;

-- 1. Типы карт
CREATE TABLE dcard_type (
    code      serial       NOT NULL,
    name      varchar(20)  NOT NULL,
    spec      text,
    discount  smallint     NOT NULL,
    CONSTRAINT pk_dcard_type          PRIMARY KEY (code),
    CONSTRAINT uq_dcard_type_name     UNIQUE (name),
    CONSTRAINT ck_dcard_type_name     CHECK (name IN ('VIP', 'платиновая', 'золотая', 'серебряная', 'бронзовая')),
    CONSTRAINT ck_dcard_type_discount CHECK (discount BETWEEN 0 AND 100)
);

-- 2. Клиенты
CREATE TABLE customer (
    numb          serial        NOT NULL,
    full_name     varchar(150)  NOT NULL,
    birth_date    date          NOT NULL,
    phone_number  varchar(18)   NOT NULL,
    card_number   varchar(30),
    dcard         integer,
    CONSTRAINT pk_customer              PRIMARY KEY (numb),
    CONSTRAINT uq_customer_phone        UNIQUE (phone_number),
    CONSTRAINT uq_customer_card_number  UNIQUE (card_number),
    CONSTRAINT ck_customer_birth_date   CHECK (birth_date < CURRENT_DATE),
    -- формат +7 (NNN) NNN-NN-NN, где N - цифра от 0 до 9
    CONSTRAINT ck_customer_phone        CHECK (phone_number ~ '^\+7 \([0-9]{3}\) [0-9]{3}-[0-9]{2}-[0-9]{2}$'),
    -- формат NNNN-NNNN, где N - цифра от 0 до 9
    CONSTRAINT ck_customer_card_number  CHECK (card_number ~ '^[0-9]{4}-[0-9]{4}$'),
    -- номер карты и тип карты задаются вместе: либо оба заполнены, либо оба пусты
    CONSTRAINT ck_customer_card_pair    CHECK ((card_number IS NULL) = (dcard IS NULL)),
    CONSTRAINT fk_customer_dcard        FOREIGN KEY (dcard) REFERENCES dcard_type (code)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 3. Услуги
CREATE TABLE service (
    code      serial         NOT NULL,
    name      varchar(150)   NOT NULL,
    price     numeric(10,2)  NOT NULL,
    duration  smallint       NOT NULL DEFAULT 60,
    spec      text,
    CONSTRAINT pk_service           PRIMARY KEY (code),
    CONSTRAINT uq_service_name      UNIQUE (name),
    CONSTRAINT ck_service_price     CHECK (price >= 0),
    CONSTRAINT ck_service_duration  CHECK (duration > 0)
);

-- 4. Оказанные клиентам услуги
CREATE TABLE service_provide (
    code            serial     NOT NULL,
    cl_num          integer    NOT NULL,
    service_code    integer    NOT NULL,
    visit_datetime  timestamp  NOT NULL,
    CONSTRAINT pk_service_provide          PRIMARY KEY (code),
    CONSTRAINT uq_service_provide_visit    UNIQUE (cl_num, visit_datetime),
    CONSTRAINT fk_service_provide_customer FOREIGN KEY (cl_num) REFERENCES customer (numb)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_service_provide_service  FOREIGN KEY (service_code) REFERENCES service (code)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

COMMENT ON TABLE dcard_type IS 'Типы карт клиентов';
COMMENT ON TABLE customer   IS 'Клиенты салона красоты';
COMMENT ON TABLE service    IS 'Услуги салона красоты';
COMMENT ON TABLE service_provide        IS 'Оказанные клиентам услуги';
