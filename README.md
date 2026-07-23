# Проектная работа — Шардирование и репликация

Итоговая схема архитектуры — файл `architecture.drawio`.

## Структура

- `mongo-sharding/` — задание 2, шардирование
- `mongo-sharding-repl/` — задание 3, + репликация
- `sharding-repl-cache/` — задание 4, + кеширование Redis

## Запуск проекта

```shell
cd sharding-repl-cache
docker compose up -d
bash ./scripts/init.sh
```
