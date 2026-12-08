# comandos do capítulo — rode um a um, como no livro

kubectl get deploy,hpa -n vereda


kubectl port-forward -n default deploy/hello-pequi 8080:8080
curl http://localhost:8080
