# comandos do capítulo — rode um a um, como no livro

kubectl get deploy,hpa -n vereda


kubectl events -n vereda --types=Warning


kubectl debug -n vereda -it api-5c7f8d9b6e-4kqzt \
  --image=ghcr.io/pequi/terceiros/netshoot:v0.14 \
  --target=api -- bash
