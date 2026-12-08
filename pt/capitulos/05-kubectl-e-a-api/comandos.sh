# comandos do capítulo — rode um a um, como no livro

kubectl get pods -v=6


kubectl get pods -w


kubectl proxy --port=8001


curl -s \
  localhost:8001/apis/apps/v1/namespaces/default/deployments/ola


kubectl api-resources


kubectl get deploymnets


kubectl explain pod.spec.containers.image


kubectl get pods -o jsonpath='{.items[*].spec.nodeName}'


kubectl get pods -A -o custom-columns=\
CLIENTE:.metadata.namespace,POD:.metadata.name,NO:.spec.nodeName


kubectl get pods -A -o custom-columns=\
POD:.metadata.name,IMAGEM:.spec.containers[0].image


curl -X DELETE \
  localhost:8001/api/v1/namespaces/default/pods/NOME-DO-POD
