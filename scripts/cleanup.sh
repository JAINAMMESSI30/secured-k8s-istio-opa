#!/bin/bash
set -e

echo "=== Removing microservices ==="
kubectl delete -f k8s/microservices/service-a/
kubectl delete -f k8s/microservices/service-b/
kubectl delete -f k8s/microservices/service-c/

echo "=== Removing Istio policies ==="
kubectl delete -f istio/

echo "=== Removing OPA constraints and templates ==="
kubectl delete -f opa/constraints/
kubectl delete -f opa/constraint-templates/

echo "=== Removing NetworkPolicies ==="
kubectl delete -f network-policies/

echo "=== Uninstalling Gatekeeper ==="
helm uninstall gatekeeper -n gatekeeper-system

echo "=== Removing namespace ==="
kubectl delete -f k8s/namespace.yaml

echo ""
echo "✅ Cleanup complete!"
