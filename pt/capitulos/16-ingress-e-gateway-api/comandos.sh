# comandos do capítulo — rode um a um, como no livro

kubectl apply --server-side -f https://github.com/envoyproxy/\
gateway/releases/download/v1.6.0/install.yaml
kubectl wait -n envoy-gateway-system deployment/envoy-gateway \
  --for=condition=Available --timeout=3m


kubectl api-resources --api-group=gateway.networking.k8s.io


kubectl apply -f gateway.yaml -f vereda-rota.yaml
kubectl get gateway -n gateway


curl -s -o /dev/null -w "%{http_code}\n" \
  -H "Host: vereda.inscreva.local" http://172.18.0.6/


kubectl describe httproute vereda -n vereda


kubectl label namespace vereda anapolis pirenopolis \
  inscreva.com.br/cliente=sim
kubectl apply -f gateway.yaml
curl -s -H "Host: vereda.inscreva.local" \
  http://172.18.0.6/api/version
