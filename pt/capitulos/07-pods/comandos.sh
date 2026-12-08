# comandos do capítulo — rode um a um, como no livro

kubectl apply -f api-pod.yaml
kubectl get pod api -w


kubectl logs api


kubectl exec -it api -- sh


kubectl port-forward pod/api 9898:9898


curl -s localhost:9898


kubectl delete pod api
kubectl apply -f api-pod.yaml
kubectl get pod api


kubectl describe pod api


kubectl apply -f api-sem-banco.yaml
kubectl get pod api-sem-banco -w


kubectl logs api-sem-banco --previous


kubectl delete pod api api-sem-banco
