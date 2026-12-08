# comandos do capítulo — rode um a um, como no livro

kubectl describe resourcequota cota -n pirenopolis


kubectl run teste -n pirenopolis --image=busybox:1.37 \
  -- sleep 3600


kubectl run teste -n pirenopolis --image=busybox:1.37 \
  -- sleep 3600
kubectl get pod teste -n pirenopolis \
  -o jsonpath='{.spec.containers[0].resources}'


kubectl scale deployment api -n pirenopolis --replicas=12
kubectl get deployment api -n pirenopolis


kubectl describe rs -n pirenopolis -l app=api | tail -3
