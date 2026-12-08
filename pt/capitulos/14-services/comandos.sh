# comandos do capítulo — rode um a um, como no livro

kubectl get pods -n vereda -l app=api -o wide


kubectl apply -f api-svc.yaml
kubectl get svc -n vereda api


kubectl get endpointslices -n vereda \
  -l kubernetes.io/service-name=api


kubectl run teste -n vereda -it --rm --image=busybox:1.37 -- sh


kubectl describe svc portal -n vereda
