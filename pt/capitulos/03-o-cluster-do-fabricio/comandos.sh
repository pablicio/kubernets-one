# comandos do capítulo — rode um a um, como no livro

kubectl get nodes


kubectl get deployments
kubectl get pods


kubectl port-forward deployment/hello-pequi 8080:8080


curl http://localhost:8080


kubectl get pods -A


kubectl describe pod hello-pequi-6b7f9c5d4-wq8zt
