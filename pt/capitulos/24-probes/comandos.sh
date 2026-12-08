# comandos do capítulo — rode um a um, como no livro

kubectl exec -n vereda deploy/api -- \
  wget -qO- --post-data='' http://localhost:9898/readyz/disable
kubectl get pods -n vereda -l app=api
