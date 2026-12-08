# comandos do capítulo — rode um a um, como no livro

kubectl set image deployment/api -n vereda \
  api=ghcr.io/stefanprodan/podinfo:6.9.99
kubectl get pods -n vereda


kubectl describe deployment api -n vereda


kubectl rollout status deployment/api -n vereda
echo "código: $?"


kubectl rollout status deployment/api -n vereda --timeout=5m \
  || kubectl rollout undo deployment/api -n vereda


kubectl rollout pause deployment/api -n vereda
kubectl set image deployment/api -n vereda \
  api=ghcr.io/stefanprodan/podinfo:6.9.0
kubectl set env deployment/api -n vereda PODINFO_UI_COLOR=#4f7f2a
kubectl rollout resume deployment/api -n vereda


kubectl apply -f api-deploy.yaml
kubectl rollout status deployment/api -n vereda --timeout=4m \
  || { kubectl rollout undo deployment/api -n vereda
       exit 1; }
