# comandos do capítulo — rode um a um, como no livro

docker run -d --name banco-externo --network kind \
  -e POSTGRES_PASSWORD=estudo postgres:17
docker inspect -f \
  '{{.NetworkSettings.Networks.kind.IPAddress}}' banco-externo


kubectl run psql -n pirenopolis -it --rm --image=postgres:17 \
  --env=PGPASSWORD=estudo -- \
  psql -h banco -U postgres -c 'select 1'
