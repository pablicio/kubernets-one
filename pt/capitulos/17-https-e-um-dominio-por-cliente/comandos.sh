# comandos do capítulo — rode um a um, como no livro

kubectl create secret tls inscreva-curinga -n gateway \
  --cert=curinga.crt --key=curinga.key


kubectl apply -f https://github.com/cert-manager/cert-manager/\
releases/download/v1.19.1/cert-manager.yaml
kubectl wait -n cert-manager deployment --all \
  --for=condition=Available --timeout=3m


kubectl apply -f emissor-estudo.yaml -f curinga.yaml
kubectl get certificate -n gateway


curl -sk --resolve vereda.inscreva.com.br:443:172.18.0.6 \
  https://vereda.inscreva.com.br/api/version


kubectl get certificate -n gateway anapolis-proprio


kubectl describe challenge -n gateway | grep -A2 Reason
