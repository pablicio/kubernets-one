# comandos do capítulo — rode um a um, como no livro

helm repo add jetstack https://charts.jetstack.io
helm repo update
helm search repo jetstack/cert-manager --versions | head -4


helm install cert-manager jetstack/cert-manager \
  --namespace cert-manager --create-namespace \
  --version v1.19.1 \
  -f plataforma/cert-manager-values.yaml
helm list -A


helm upgrade cert-manager jetstack/cert-manager \
  --namespace cert-manager --version v1.19.2 \
  -f plataforma/cert-manager-values.yaml
helm history cert-manager -n cert-manager


helm rollback cert-manager 1 -n cert-manager


helm template teste ./inscreva -f valores-vereda.yaml
