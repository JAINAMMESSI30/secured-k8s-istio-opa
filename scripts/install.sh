#!/bin/bash
set -e

echo "=== [1/5] Applying namespace ==="
kubectl apply -f k8s/namespace.yaml

echo "=== [2/5] Installing Istio ==="
istioctl install --set profile=demo -y

echo "=== [3/5] Deploying microservices ==="
kubectl apply -f k8s/microservices/service-a/
kubectl apply -f k8s/microservices/service-b/
kubectl apply -f k8s/microservices/service-c/

echo "=== [4/5] Applying Istio policies ==="
kubectl apply -f istio/

echo "=== [5/5] Installing OPA Gatekeeper ==="
helm repo add gatekeeper https://open-policy-agent.github.io/gatekeeper/charts
helm repo update
helm install gatekeeper gatekeeper/gatekeeper \
  --namespace gatekeeper-system \
  --create-namespace

echo "Waiting 30s for Gatekeeper to be ready..."
sleep 30

kubectl apply -f opa/constraint-templates/
echo "Waiting 10s for CRDs to register..."
sleep 10
kubectl apply -f opa/constraints/

echo "=== Applying NetworkPolicies ==="
kubectl apply -f network-policies/

echo ""
echo "✅ Installation complete!"
