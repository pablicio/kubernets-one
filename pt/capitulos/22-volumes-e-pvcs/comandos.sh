# comandos do capítulo — rode um a um, como no livro

kubectl get storageclass


kubectl apply -f redis-pvc.yaml
kubectl get pvc -n pirenopolis


kubectl delete pod redis -n pirenopolis
kubectl delete pvc redis-dados -n pirenopolis
kubectl get pv


kubectl patch pv pvc-4f1c2a9e-... \
  -p '{"spec":{"persistentVolumeReclaimPolicy":"Retain"}}'


kubectl patch pvc redis-dados -n pirenopolis \
  -p '{"spec":{"resources":{"requests":{"storage":"5Gi"}}}}'
