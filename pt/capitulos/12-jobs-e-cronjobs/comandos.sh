# comandos do capítulo — rode um a um, como no livro

kubectl apply -f cartao-teste.yaml
kubectl get job,pods -n anapolis


kubectl apply -f cartoes-anapolis.yaml
kubectl get job cartoes -n anapolis -w


kubectl get pods -n anapolis -l job-name=cartoes \
  --field-selector=status.phase=Failed


kubectl logs -n anapolis cartoes-17-6xkqp


kubectl create job relatorio-teste -n vereda \
  --from=cronjob/relatorio
kubectl logs -n vereda job/relatorio-teste
