# comandos do capítulo — rode um a um, como no livro

gcloud container clusters update inscreva-prod \
  --region=southamerica-east1 \
  --maintenance-window-start=2026-01-03T05:00:00Z \
  --maintenance-window-end=2026-01-03T09:00:00Z \
  --maintenance-window-recurrence="FREQ=WEEKLY;BYDAY=SU"


gcloud container clusters update inscreva-prod \
  --region=southamerica-east1 \
  --add-maintenance-exclusion-name=resultado-2026 \
  --add-maintenance-exclusion-start=2026-06-07T00:00:00-03:00 \
  --add-maintenance-exclusion-end=2026-06-20T23:59:59-03:00 \
  --add-maintenance-exclusion-scope=no_upgrades


kubectl get --raw /metrics \
  | grep apiserver_requested_deprecated_apis


gcloud container clusters update inscreva-prod \
  --region=southamerica-east1 \
  --add-maintenance-exclusion-name=recursos-2026 \
  --add-maintenance-exclusion-start=2026-07-01T03:00:00Z \
  --add-maintenance-exclusion-end=2026-07-06T02:59:59Z \
  --add-maintenance-exclusion-scope=no_upgrades
