# comandos do capítulo — rode um a um, como no livro

kubectl logs -n vereda deploy/api --since=72h | grep 15:22


kubectl logs -n vereda -l app=api --prefix --since=1h \
  --max-log-requests=20 | grep boleto
