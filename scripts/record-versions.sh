#!/usr/bin/env bash
# 12일: 로컬에 설치된 도구 버전을 versions.md로 기록
# 사용법: bash record-versions.sh > versions.md
set -u

v() { "$@" 2>/dev/null | head -1 || echo "미설치"; }

cat <<EOF
# 도구 버전 기록

- 기록일: $(date +%F)
- 기록 환경: $(uname -sm)
- 용도: 로컬 개발 환경 기준. 19일 Jenkins EC2에도 같은 버전을 설치한다.

| 도구 | 버전 | 확인 명령 |
|---|---|---|
| Terraform | $(v terraform version) | \`terraform version\` |
| AWS CLI | $(v aws --version) | \`aws --version\` |
| kubectl | $(v kubectl version --client) | \`kubectl version --client\` |
| Helm | $(v helm version --short) | \`helm version --short\` |
| Argo CD CLI | $(v argocd version --client --short) | \`argocd version --client --short\` |
| Python | $(v python3 --version) | \`python3 --version\` |
| Docker | $(v docker --version) | \`docker --version\` |
| Git | $(v git --version) | \`git --version\` |
| jq | $(v jq --version) | \`jq --version\` |

## 참고
- EKS 클러스터 버전: 1.35 — kubectl은 클러스터와 마이너 버전 ±1 이내로 맞출 것
- Docker: WSL 안에 Docker Engine 직접 설치 (Docker Desktop 아님)
- Terraform provider 버전은 \`.terraform.lock.hcl\`을 git에 커밋해서 고정
EOF
