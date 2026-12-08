# comandos do capítulo — rode um a um, como no livro

URL='postgres://inscreva:Q7w!vereda2019@10.20.0.5:5432/vereda'
kubectl create secret generic banco -n vereda \
  --from-literal=DATABASE_URL="$URL"


kubectl get secret banco -n vereda -o yaml


kubectl get secret banco -n vereda \
  -o jsonpath='{.data.DATABASE_URL}' | base64 -d


kubectl get externalsecret -n vereda
