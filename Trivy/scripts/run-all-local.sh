#!/usr/bin/env bash
set -uo pipefail

echo "=== 1. SECRET SCANNING (Trivy FS) ==="
trivy fs --scanners secret --severity HIGH,CRITICAL ./trivy

echo "=== 2. SCA - DEPENDENCY SCANNING (Trivy FS) ==="
trivy fs --scanners vuln --severity HIGH,CRITICAL ./trivy/app

echo "=== 3. IaC SCANNING (Trivy Config) ==="
trivy config --severity HIGH,CRITICAL ./trivy/iac ./trivy/app/Dockerfile

echo "=== 4. CONTAINER SCANNING (Trivy Image) ==="
docker build -t devsecops-demo:local ./trivy/app
trivy image --severity HIGH,CRITICAL --ignore-unfixed devsecops-demo:local
