# AWS ECS Fargate Deployment – DevOps Final Assignment

This repository contains the Terraform infrastructure, CI/CD pipeline, and containerized application for deploying an ECS Fargate service behind an Application Load Balancer in a VPC without a NAT Gateway.

## Structure

- `.github/workflows/` – CI/CD pipeline (`fmt`, `validate`, `tflint`, `checkov`, `plan` on PR, `apply` on merge)
- `app/` – Sample containerized application (`Dockerfile`)
- `infra/` – Terraform configuration (VPC, ALB, ECR, ECS Cluster, Fargate Service, Secrets Manager)
