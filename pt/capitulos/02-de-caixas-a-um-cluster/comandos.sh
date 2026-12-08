# comandos do capítulo — rode um a um, como no livro

docker run -d --name casa nginx:1.29


docker run --rm --network container:casa alpine:3.22 \
  wget -qO- http://localhost


docker run --rm alpine:3.22 wget -qO- http://localhost


docker rm -f casa


docker run -d --name casa nginx:1.29
docker run --rm --network container:casa alpine:3.22 \
  hostname -i
docker inspect -f '{{.NetworkSettings.IPAddress}}' casa
