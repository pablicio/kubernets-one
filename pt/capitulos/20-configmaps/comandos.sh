# comandos do capítulo — rode um a um, como no livro

kubectl exec -n vereda deploy/api -- env | grep RESULTADO


kubectl exec -n vereda deploy/portal -- \
  cat /etc/inscreva/portal.json


kubectl patch configmap inscreva -n pirenopolis \
  -p '{"data":{"RESULTADO_LIBERADO":"true"}}'
kubectl exec -n pirenopolis deploy/api -- \
  env | grep LIBERADO


kubectl rollout restart deployment/api -n pirenopolis
