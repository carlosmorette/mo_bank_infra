#!/bin/bash

# 1. Adiciona os repositórios oficiais
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update

# 2. Cria o namespace de monitoramento
kubectl create namespace monitoring

# 3. Instala a Stack de Métricas (Prometheus + Grafana)
helm upgrade --install prometheus-stack prometheus-community/kube-prometheus-stack \
  --namespace monitoring \
  -f ./kube-prometheus-stack/values.yaml

# 4. INstall promptail
helm upgrade --install promtail grafana/promtail \
  --namespace monitoring \
  -f promtail/values.yaml

# 4. Instala o Loki + Promtail (Logs)
helm upgrade --install loki-stack grafana/loki-stack \
  --namespace monitoring \
  --set loki.persistence.enabled=true \
  --set loki.persistence.size=10Gi