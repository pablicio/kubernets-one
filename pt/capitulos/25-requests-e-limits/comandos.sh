# comandos do capítulo — rode um a um, como no livro

kubectl describe node pequi-worker | grep -A6 "Allocated"


kubectl describe pod guloso | tail -3


kubectl describe pod vazamento | grep -A3 "Last State"
