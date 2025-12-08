-- 2. Создать сущность фильм (с характеристиками): 
-- уникальный идентификатор, наименование фильма, описание фильма.
create table movie (
id smallserial primary key, 
name varchar(30), 
description varchar(150));

-- 3. Создать сущность место: уникальный идентификатор, номер места (например "А1")
create table place (
id smallserial primary key, 
number varchar(3) unique not null check (number ~ '^A([1-9]|[1-9][0-9])$'));

-- 4. Создать сущность сеанс: уникальный идентификатор, 
-- идентификатор фильма(связь), дата+время(timestamp тип данных), цена.
create table session (
id smallserial primary key, 
movie_id smallint references movie (id),
date timestamp,
price decimal(4,2));

-- 5. Создать сущность билет: уникальный идентификатор, 
-- идентификатор места (связь), идентификатор сеанса (связь), куплен или нет.
create table ticket (
id smallserial primary key,
place_id smallint references place (id),
session_id smallint references session (id),
purchased bool not null default (false));
