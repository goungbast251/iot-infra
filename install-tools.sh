#!/usr/bin/env bash
# 19일: Jenkins EC2(Amazon Linux 2023, x86_64)에 versions.md와 같은 버전 설치
# 아래 버전 값을 versions.md에 적힌 값으로 바꾼 뒤 실행: sudo bash install-tools.sh
set -euo pipefail

TERRAFORM_VERSION="1.x.x"   # versions.md 값으로 교체
AWSCLI_VERSION="2.x.x"
KUBECTL_VERSION="1.35.x"   # EKS 1.35에 맞춤
HELM_VERSION="3.x.x"
ARGOCD_VERSION="x.x.x"     # v 빼고 숫자만 (예: argocd: v3.1.0 → 3.1.0)

cd /tmp
dnf install -y unzip tar jq git docker python3 python3-pip

# Terraform
curl -fsSLo tf.zip "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip"
unzip -o tf.zip terraform && install -m 0755 terraform /usr/local/bin/terraform

# AWS CLI v2 (버전 지정 URL)
curl -fsSLo awscli.zip "https://awscli.amazonaws.com/awscli-exe-linux-x86_64-${AWSCLI_VERSION}.zip"
unzip -oq awscli.zip && ./aws/install --update

# kubectl
curl -fsSLo kubectl "https://dl.k8s.io/release/v${KUBECTL_VERSION}/bin/linux/amd64/kubectl"
install -m 0755 kubectl /usr/local/bin/kubectl

# Helm
curl -fsSLo helm.tgz "https://get.helm.sh/helm-v${HELM_VERSION}-linux-amd64.tar.gz"
tar -xzf helm.tgz && install -m 0755 linux-amd64/helm /usr/local/bin/helm

# Argo CD CLI
curl -fsSLo argocd "https://github.com/argoproj/argo-cd/releases/download/v${ARGOCD_VERSION}/argocd-linux-amd64"
install -m 0755 argocd /usr/local/bin/argocd

# Jenkins가 docker를 쓰도록
systemctl enable --now docker
id jenkins &>/dev/null && usermod -aG docker jenkins || true

echo "설치 완료. 확인:"
terraform version | head -1; aws --version; kubectl version --client
helm version --short; argocd version --client --short; python3 --version; docker --version
