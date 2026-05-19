#!/bin/bash
set -e

echo "=== Pods in secure-app ==="
kubectl get pods -n secure-app

echo ""
echo "=== Istio sidecars (should show 2/2 READY) ==="
kubectl get pods -n secure-app -o wide

echo ""
echo "=== PeerAuthentication (should be STRICT) ==="
kubectl get peerauthentication -n secure-app

echo ""
echo "=== AuthorizationPolicies ==="
kubectl get authorizationpolicy -n secure-app

echo ""
echo "=== OPA Constraints ==="
kubectl get constraints

echo ""
echo "=== NetworkPolicies ==="
kubectl get networkpolicy -n secure-app

echo ""
echo "=== Testing OPA: deploying privileged container (should be BLOCKED) ==="
kubectl run test-privileged \
  --image=nginx \
  --restart=Never \
  --namespace=secure-app \
  --overrides='{"spec":{"containers":[{"name":"test","image":"nginx","securityContext":{"privileged":true}}]}}' \
  2>&1 || echo "✅ BLOCKED by OPA as expected"
