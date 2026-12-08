# comandos do capítulo — rode um a um, como no livro

kubectl apply -f portal-nodeport.yaml
kubectl get svc -n vereda portal-externo


NO=$(docker inspect -f \
  '{{.NetworkSettings.Networks.kind.IPAddress}}' pequi-worker)
curl -s http://$NO:30080 | head -4


kubectl apply -f portal-lb.yaml
kubectl get svc -n vereda portal-externo -w


curl -Lo cpk.tgz https://github.com/kubernetes-sigs/\
cloud-provider-kind/releases/download/v0.7.0/\
cloud-provider-kind_0.7.0_linux_amd64.tar.gz
tar xzf cpk.tgz cloud-provider-kind
sudo install -m 0755 cloud-provider-kind /usr/local/bin/
sudo cloud-provider-kind


curl -s http://172.18.0.5 | grep title
