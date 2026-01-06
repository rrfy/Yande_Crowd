# Сборка образа
```
docker build -t my-web-app:latest .
```
# Запуск контейнера с дополнительными параметрами 
```
docker run -d \
  --name my-web-app \
  -p 8080:80 \
  my-web-app:latest
```
или через docker-compose
```
docker-compose up -d
```
# Проверка работы
```
curl http://localhost:8080
```

# Вопрос для размышления
- Volume mount:
```
docker run -d -p 8080:80 \
  -v $(pwd)/index.html:/usr/share/nginx/html/index.html:ro \
  my-web-app:latest
```
- docker cp (Самый быстрый вариант, но в продакшене лучше не использовать):
```
docker cp index.html my-web-app:/usr/share/nginx/html/index.html
docker exec my-web-app nginx -s reload
```
- External Volume
```
# docker-compose.yml
volumes:
  - ./content:/usr/share/nginx/html:ro
```