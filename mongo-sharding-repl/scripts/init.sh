#!/bin/bash
set -e

echo "1. Инициализация config server и шардов с репликами"
docker compose exec -T configSrv mongosh --port 27017 --eval "rs.initiate({_id:'config_server', configsvr:true, members:[{_id:0, host:'configSrv:27017'}]})"
docker compose exec -T shard1-1 mongosh --port 27018 --eval "rs.initiate({_id:'shard1', members:[{_id:0, host:'shard1-1:27018'},{_id:1, host:'shard1-2:27018'},{_id:2, host:'shard1-3:27018'}]})"
docker compose exec -T shard2-1 mongosh --port 27019 --eval "rs.initiate({_id:'shard2', members:[{_id:0, host:'shard2-1:27019'},{_id:1, host:'shard2-2:27019'},{_id:2, host:'shard2-3:27019'}]})"

sleep 20

echo "2. Подключение шардов к роутеру и шардирование коллекции"
docker compose exec -T mongos_router mongosh --port 27020 --eval "sh.addShard('shard1/shard1-1:27018,shard1-2:27018,shard1-3:27018'); sh.addShard('shard2/shard2-1:27019,shard2-2:27019,shard2-3:27019'); sh.enableSharding('somedb'); sh.shardCollection('somedb.helloDoc', {name:'hashed'})"

echo "3. Наполнение коллекции 1000ей документов"
docker compose exec -T mongos_router mongosh --port 27020 somedb --eval "for(var i=0;i<1000;i++){db.helloDoc.insertOne({age:i,name:'ly'+i})}; print('Всего документов:' + db.helloDoc.countDocuments())"

echo "4. Количество документов на шардах"
docker compose exec -T shard1-1 mongosh --port 27018 somedb --eval "print('shard1:' + db.helloDoc.countDocuments())"
docker compose exec -T shard2-1 mongosh --port 27019 somedb --eval "print('shard2:' + db.helloDoc.countDocuments())"

echo "Проверка: http://localhost:8080"
