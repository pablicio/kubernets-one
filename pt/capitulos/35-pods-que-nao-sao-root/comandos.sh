# comandos do capítulo — rode um a um, como no livro

kubectl run teste -n pirenopolis --image=nginx:1.29
kubectl exec -n pirenopolis teste -- id


kubectl label namespace pirenopolis \
  pod-security.kubernetes.io/enforce=restricted \
  pod-security.kubernetes.io/warn=restricted


kubectl run teste -n pirenopolis --image=nginx:1.29
