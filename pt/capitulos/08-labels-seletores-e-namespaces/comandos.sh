# comandos do capítulo — rode um a um, como no livro

kubectl apply -f clientes.yaml
kubectl get namespaces


kubectl apply -n vereda -f api-pod.yaml
kubectl apply -n anapolis -f api-pod.yaml
kubectl get pods -n vereda


kubectl config set-context --current --namespace=vereda
kubectl get pods


kubectl get pods -A -L cliente,versao


kubectl get pods -A -l app=api,cliente!=vereda


kubectl get pods -A -l 'versao notin (4.12.0)'
kubectl get pods -A -l 'plano in (grande, medio)'
kubectl get pods -A -l '!plano'


kubectl delete pods -A -l 'versao notin (4.12.0)'


kubectl delete namespace pirenopolis
