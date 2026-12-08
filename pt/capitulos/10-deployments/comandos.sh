# comandos do capítulo — rode um a um, como no livro

kubectl apply -f api-deploy.yaml
kubectl get deploy,rs,pods -n vereda


sed -i 's/6.8.0/6.9.0/' api-deploy.yaml
kubectl apply -f api-deploy.yaml
kubectl get rs -n vereda -w


kubectl rollout status deployment/api -n vereda


kubectl rollout history deployment/api -n vereda


kubectl rollout undo deployment/api -n vereda
