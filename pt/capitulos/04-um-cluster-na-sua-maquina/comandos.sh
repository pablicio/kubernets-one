# comandos do capítulo — rode um a um, como no livro

V=$(curl -Ls https://dl.k8s.io/release/stable.txt)
curl -LO "https://dl.k8s.io/release/$V/bin/linux/amd64/kubectl"
sudo install -m 0755 kubectl /usr/local/bin/kubectl


kubectl version --client


kubectl version


curl -Lo kind https://kind.sigs.k8s.io/dl/v0.31.0/kind-linux-amd64
sudo install -m 0755 kind /usr/local/bin/kind


kind create cluster --name pequi --config kind.yaml


kubectl get nodes


docker ps --format "{{.Names}}  {{.Image}}"


kubectl get pods -n kube-system


docker exec pequi-control-plane ls /etc/kubernetes/manifests


kubectl create deployment ola --image=nginx:1.29 --replicas=3


kubectl get pods -o wide


docker stop pequi-worker2
kubectl get nodes


docker start pequi-worker2


kubectl config get-contexts


kubectl config use-context pequi
kubectl get pods


kubectl create deployment ola --image=nginx:1.29 --replicas=3
kubectl get pods


KUBECONFIG=~/.kube/pequi-producao kubectl get pods


kind delete cluster --name pequi
