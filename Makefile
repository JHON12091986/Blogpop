.PHONY: help dev dev-down test lint lint-docker scan build infra-plan infra-apply infra-destroy k8s-deploy k8s-delete

help:
    @echo "Available targets:"
    @echo "  dev          - Start development environment"
    @echo "  dev-down     - Stop development environment"
    @echo "  test         - Run tests"
    @echo "  lint         - Run ESLint"
    @echo "  lint-docker  - Lint Dockerfiles"
    @echo "  scan         - Run security scanners"
    @echo "  build        - Build production images"
    @echo "  infra-plan   - Plan Terraform changes"
    @echo "  infra-apply  - Apply Terraform changes"
    @echo "  infra-destroy - Destroy Terraform resources"
    @echo "  k8s-deploy   - Deploy to Kubernetes"
    @echo "  k8s-delete   - Delete Kubernetes resources"

dev:
    docker compose up

dev-down:
    docker compose down

test:
    cd backend && npm test
    cd frontend && npm test

lint:
    cd backend && npm run lint
    cd frontend && npm run lint

lint-docker:
    hadolint backend/Dockerfile frontend/Dockerfile

scan:
    trivy fs --severity HIGH,CRITICAL .
    trivy image --severity HIGH,CRITICAL backend:latest frontend:latest

build:
    docker build -f backend/Dockerfile -t backend:latest .
    docker build -f frontend/Dockerfile -t frontend:latest .

infra-plan:
    cd terraform && terraform plan

infra-apply:
    cd terraform && terraform apply

infra-destroy:
    cd terraform && terraform destroy

k8s-deploy:
    kubectl apply -k kubernetes/overlays/production

k8s-delete:
    kubectl delete -k kubernetes/overlays/production
