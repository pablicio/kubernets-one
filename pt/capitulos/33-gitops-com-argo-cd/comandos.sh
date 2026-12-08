# comandos do capítulo — rode um a um, como no livro

helm repo add argo https://argoproj.github.io/argo-helm
helm install argocd argo/argo-cd \
  --namespace argocd --create-namespace \
  --version 9.1.0 -f plataforma/argocd-values.yaml


kubectl apply -f plataforma/app-pirenopolis.yaml
kubectl get applications -n argocd


kubectl set env deployment/api -n anapolis GOMAXPROCS=4


kubectl get application anapolis -n argocd \
  -o jsonpath='{.status.operationState.message}'


git revert 4e1a9c7
git push
