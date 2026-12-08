# comandos do capítulo — rode um a um, como no livro

kubectl get pods -n vereda-ensaio -l app=api -o name \
  | shuf -n 10 | xargs kubectl delete -n vereda-ensaio


NO=$(kubectl get pod redis-0 -n vereda-ensaio \
  -o jsonpath='{.spec.nodeName}')
kubectl drain "$NO" --ignore-daemonsets --delete-emptydir-data


kubectl drain -l \
  topology.kubernetes.io/zone=southamerica-east1-b \
  --ignore-daemonsets --delete-emptydir-data


kubectl get pods -n kube-system -l k8s-app=kube-dns -o wide
