#!/usr/bin/env bash
set -e
NS=$1; VERSAO=$2
kubectl apply -n "$NS" -f "migracoes/$VERSAO.yaml"
kubectl wait -n "$NS" --for=condition=complete \
  "job/migra-$VERSAO" --timeout=10m
kubectl apply -n "$NS" -f api-deploy.yaml
kubectl rollout status -n "$NS" deployment/api --timeout=5m
