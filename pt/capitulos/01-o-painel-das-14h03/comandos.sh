# comandos do capítulo — rode um a um, como no livro

bash garante.sh


docker rm -f $(docker ps -q --filter label=app=vitrine | head -1)


docker rm -f $(docker ps -aq --filter label=app=vitrine)


docker run -d --label app=vitrine alpine:3.22 sh -c "exit 1"


docker ps -aq --filter label=app=vitrine | wc -l


docker rm -f $(docker ps -aq --filter label=app=vitrine)


if [ "$ATUAL" -gt "$DESEJADO" ]; then
  echo "$(date +%T) atual=$ATUAL desejado=$DESEJADO: -1"
  docker rm -f $(docker ps -q --filter label=app=vitrine \
    | head -1) > /dev/null
fi
