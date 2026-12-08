#!/usr/bin/env bash
# De um pod em cada cliente, tenta alcançar a API do outro.
for de in anapolis pirenopolis; do
  if kubectl run t -n "$de" --rm -i --restart=Never \
      --image=busybox:1.37 -- \
      wget -qO- -T 3 http://api.vereda/version >/dev/null 2>&1
  then echo "FALHA: $de alcança o vereda"
  else echo "ok: $de bloqueado"
  fi
done
