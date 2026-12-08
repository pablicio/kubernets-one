# comandos do capítulo — rode um a um, como no livro

kubectl get nodes -o custom-columns=\
NO:.metadata.name,FAIXA:.spec.podCIDR


docker exec pequi-worker ip route


kubectl run rede -n vereda -it --rm \
  --image=nicolaka/netshoot:v0.14 -- bash


kubectl scale deployment coredns -n kube-system --replicas=0


kubectl get pods -n kube-system -l k8s-app=kube-dns
kubectl get endpointslices -n kube-system \
  -l kubernetes.io/service-name=kube-dns
kubectl logs -n kube-system -l k8s-app=kube-dns --tail=20


kubectl scale deployment coredns -n kube-system --replicas=2
