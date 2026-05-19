# Secured Kubernetes Cluster with Istio & OPA

## Overview
Production-grade Kubernetes security hardening using Istio service mesh and OPA Gatekeeper for zero-trust compliance.

## Stack
| Tool | Version | Purpose |
|------|---------|---------|
| Kubernetes | 1.28 | Container orchestration |
| Istio | 1.30 | Service mesh, mTLS, AuthorizationPolicy |
| OPA Gatekeeper | 3.14 | Admission control, Rego policies |
| Helm | 3.21 | Gatekeeper installation |
| minikube | 1.38 | Local cluster |

## Security Controls
- **STRICT mTLS** — all inter-service traffic encrypted and mutually authenticated
- **Zero-trust AuthorizationPolicy** — default deny, selective allow between services
- **OPA policies** — blocks privileged containers, missing labels, missing resource limits
- **NetworkPolicy** — default deny all ingress and egress at the K8s layer

## Project Structure
