# comandos do capítulo — rode um a um, como no livro

gcloud container clusters create inscreva-prod \
  --region=southamerica-east1 \
  --release-channel=regular \
  --machine-type=e2-standard-8 \
  --num-nodes=1 \
  --enable-autoscaling --min-nodes=1 --max-nodes=8 \
  --enable-network-policy \
  --gateway-api=standard \
  --workload-pool=pequi-prod.svc.id.goog


gcloud container node-pools create lote \
  --cluster=inscreva-prod --region=southamerica-east1 \
  --machine-type=e2-standard-4 --spot \
  --num-nodes=0 --enable-autoscaling \
  --min-nodes=0 --max-nodes=4 \
  --node-taints=lote=sim:NoSchedule


kubectl scale deployment teste --replicas=60
kubectl get nodes -w


kubectl drain pequi-worker --ignore-daemonsets
