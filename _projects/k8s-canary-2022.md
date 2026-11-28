---
layout: case-study
name: Canary rollout Kubernetes cluster
description: Rolled out a new EKS cluster with canary traffic shifts, GitOps and right-sized nodes.
client_context: A Kubernetes platform on AWS EKS that needed a modernized cluster foundation without service interruption.
challenge: Cluster changes had to meet regulatory requirements while improving security, scalability and cost, with a gradual rollout instead of a cutover.
approach: Developed Terraform recipes for EKS clusters, adopted Karpenter for node management, moved nodes to Bottlerocket, deployed Argo CD for GitOps processes, and migrated traffic between clusters with a canary strategy.
outcome: Higher cluster maturity, better security, improved operational agility and observability, and lower costs.
metrics:
  - Canary traffic shift between clusters
  - Improved security
  - Lower costs
services:
  - sdlc-infrastructure-as-code
  - platform-cloud
role: Staff DevOps Engineer
technologies:
  - ArgoCD
  - Karpenter
  - Bottlerocket
  - Terraform
  - AWS EKS
featured: false
---
