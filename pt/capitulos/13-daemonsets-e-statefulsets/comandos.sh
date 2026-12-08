# comandos do capítulo — rode um a um, como no livro

kubectl get daemonsets -n kube-system


kubectl apply -f vigia.yaml
kubectl get pods -l app=vigia -o wide


kubectl describe node pequi-control-plane | grep Taints


kubectl apply -f redis.yaml
kubectl get pods -n vereda -l app=redis -w


kubectl exec -n vereda redis-0 -- \
  redis-cli SET resultado:vereda:3114 "APROVADO"
kubectl delete pod -n vereda redis-0
kubectl get pods -n vereda -l app=redis


kubectl exec -n vereda redis-0 -- \
  redis-cli GET resultado:vereda:3114


kubectl exec -n vereda redis-1 -- \
  redis-cli -h redis-0.redis PING
