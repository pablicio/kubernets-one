# comandos do capítulo — rode um a um, como no livro

kubectl apply -f api-rs.yaml
kubectl get rs,pods -n vereda


kubectl delete pod -n vereda api-7xq2m


kubectl scale rs api -n vereda --replicas=6
kubectl get rs api -n vereda


kubectl run teste-bruna -n vereda --image=nginx:1.29 \
  --labels=app=api,cliente=vereda
kubectl get pods -n vereda


sed -i 's/podinfo:6.8.0/podinfo:6.9.0/' api-rs.yaml
kubectl apply -f api-rs.yaml
kubectl get pods -n vereda -o custom-columns=\
POD:.metadata.name,IMAGEM:.spec.containers[0].image


kubectl delete rs api -n vereda
