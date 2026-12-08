# comandos do capítulo — rode um a um, como no livro

kubectl run invasor -n anapolis -it --rm \
  --image=busybox:1.37 -- sh


kubectl apply -f nega-tudo.yaml
