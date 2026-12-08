#!/usr/bin/env bash
# Mantém DESEJADO cópias da vitrine rodando.
DESEJADO=3

while true; do
  ATUAL=$(docker ps -q --filter label=app=vitrine | wc -l)
  if [ "$ATUAL" -lt "$DESEJADO" ]; then
    echo "$(date +%T) atual=$ATUAL desejado=$DESEJADO: +1"
    docker run -d --label app=vitrine nginx:1.29 > /dev/null
  fi
  sleep 2
done
