# comandos do capítulo — rode um a um, como no livro

kubectl get pods -n vereda -l app=api -o custom-columns=\
POD:.metadata.name,NO:.spec.nodeName


kubectl get nodes -L topology.kubernetes.io/zone,\
cloud.google.com/gke-nodepool
