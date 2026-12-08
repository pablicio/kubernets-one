# comandos do capítulo — rode um a um, como no livro

kubectl get clusterrolebindings -o wide | grep acesso-facil


kubectl auth can-i list pods -n pirenopolis \
  --as=bruna@pequi.com.br
kubectl auth can-i get secrets -n pirenopolis \
  --as=bruna@pequi.com.br
kubectl auth can-i list pods -n vereda \
  --as=bruna@pequi.com.br


kubectl delete clusterrolebinding celo-facil
kubectl delete secret acesso-facil-token -n default
kubectl delete serviceaccount acesso-facil -n default
