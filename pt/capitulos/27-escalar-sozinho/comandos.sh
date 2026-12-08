# comandos do capítulo — rode um a um, como no livro

kubectl apply -f https://github.com/kubernetes-sigs/\
metrics-server/releases/latest/download/components.yaml
kubectl patch deployment metrics-server -n kube-system \
  --type=json -p '[{"op":"add","value":"--kubelet-insecure-tls",
  "path":"/spec/template/spec/containers/0/args/-"}]'


kubectl top pods -n pirenopolis


kubectl create deployment carga -n pirenopolis \
  --image=busybox:1.37 --replicas=20 -- sh -c \
  'while true; do wget -qO- http://api >/dev/null; done'
kubectl get hpa api -n pirenopolis -w
