# Docker Compose — лабораторная работа

## Цель работы

Изучение контейнеризации приложений с использованием Docker и Docker Compose, создание собственного образа PostgreSQL и подключение PHP-приложения к двум базам данных.

## Сервисы проекта

| Сервис | Назначение | Порт |
|---|---|---|
| www | PHP 7.0 и Apache | 8001 |
| db | MySQL 5.7 | 3306 |
| phpmyadmin | Управление MySQL | 8000 |
| postgresql | PostgreSQL 16 (Alpine) | 5432 |

## Выполненные задачи

- Запущены три исходных контейнера (`www`, `db`, `phpmyadmin`).
- Создан собственный образ PostgreSQL с автоинициализацией (`init.sql`).
- Образ опубликован в Docker Hub.
- Сервис `postgresql` добавлен в `docker-compose.yml` с постоянным томом `pg_data`.
- В `Dockerfile` добавлен драйвер `pdo_pgsql` (в дополнение к `mysqli` и `pdo`).
- Настроено шифрование паролей `md5` для совместимости PHP 7.0 (старый `libpq`) с PostgreSQL 16.
- `www/index.php` получает и отображает данные из обеих баз данных — MySQL и PostgreSQL.

## Собственный Docker-образ

Название: `andrewradas/training-postgres:1.0`

Docker Hub:
https://hub.docker.com/r/andrewradas/training-postgres

## Запуск проекта

```bash
docker compose pull postgresql
docker compose up -d --build
```

## Проверка контейнеров

```bash
docker compose ps
```

## Проверка PostgreSQL

```bash
docker compose exec postgresql psql -U app_user -d app_pg -c "SELECT * FROM pg_items;"
```

## Доступ к приложению

- PHP-приложение: http://localhost:8001
- phpMyAdmin: http://localhost:8000

## Остановка проекта

```bash
docker compose down
```

## Результат

Разработано приложение, использующее две независимые системы 
управления базами данных — MySQL и PostgreSQL. 
Все четыре контейнера успешно запущены, подключение к обеим базам данных проверено.
