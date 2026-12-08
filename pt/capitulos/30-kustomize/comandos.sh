# comandos do capítulo — rode um a um, como no livro

kubectl kustomize clientes/vereda | head -20


kubectl diff -k clientes/vereda
kubectl apply -k clientes/vereda
