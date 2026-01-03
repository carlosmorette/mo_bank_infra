#!/bin/bash

# helm upgrade prometheus-stack prometheus-community/kube-prometheus-stack \
#   --namespace monitoring \
#   -f ./kube-prometheus-stack/values.yaml

helm upgrade loki-stack grafana/promtail \
  --namespace monitoring \
  -f ./promptail/values.yaml