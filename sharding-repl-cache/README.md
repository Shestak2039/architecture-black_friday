# sharding-repl-cache

## Как запустить

Загружаем mongodb, redis и приложение

```shell
docker compose up -d
```

Делаем инициализацию mongo и наполняем ее данными

```shell
./scripts/init.sh
```

## Как проверить
Откройте в браузере http://localhost:8080

и со второго запроса http://localhost:8080/helloDoc/users начинают отрабатывают < 100мс
