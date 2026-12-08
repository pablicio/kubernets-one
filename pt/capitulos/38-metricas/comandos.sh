# comandos do capítulo — rode um a um, como no livro

helm repo add prometheus-community \
  https://prometheus-community.github.io/helm-charts
helm install monitor prometheus-community/kube-prometheus-stack \
  --namespace monitor --create-namespace \
  --version 79.4.0 -f plataforma/monitor-values.yaml
