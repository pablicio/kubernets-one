# comandos do capítulo — rode um a um, como no livro

KUBECONFIG=~/.kube/pequi-producao \
  kubectl get deployment hello-pequi -o yaml > hello.yaml
wc -l hello.yaml


kubectl create -f ola.yaml


kubectl create -f ola.yaml


kubectl apply -f ola.yaml


kubectl apply -f ola.yaml


sed -i 's/nginx:1.29/nginx:1.30/' ola.yaml
kubectl diff -f ola.yaml


kubectl create deployment api --image=nginx:1.29 \
  --dry-run=client -o yaml > api.yaml


kubectl apply -f pdf.yaml


kubectl label pod ola plantao=wander
kubectl set image pod/ola ola=nginx:1.28


kubectl apply -f ola.yaml
kubectl get pod ola -o jsonpath='{.spec.containers[0].image}'


kubectl create deployment portal --image=nginx:1.29 \
  --replicas=2 --dry-run=client -o yaml > portal.yaml
kubectl apply -f portal.yaml
kubectl scale deployment portal --replicas=4
kubectl apply -f portal.yaml
