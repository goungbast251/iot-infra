# 도구 버전 기록

- 기록일: 2026-11-11
- 기록 환경: Linux x86_64
- 용도: 로컬 개발 환경 기준. 19일 Jenkins EC2에도 같은 버전을 설치한다.

| 도구 | 버전 | 확인 명령 |
|---|---|---|
| Terraform | Terraform v1.17.1 | `terraform version` |
| AWS CLI | aws-cli/2.40.0 Python/3.14.8 Linux/6.18.58.1-microsoft-standard-WSL2 exe/x86_64.ubuntu.24 | `aws --version` |
| kubectl | Client Version: v1.35.10 | `kubectl version --client` |
| Helm | v3.22.1+gd6c1a0e | `helm version --short` |
| Argo CD CLI | argocd: v3.6.1+94037c4 | `argocd version --client --short` |
| Python | Python 3.12.3 | `python3 --version` |
| Docker | Docker version 29.9.3, build 5457199 | `docker --version` |
| Git | git version 2.43.0 | `git --version` |
| jq | jq-1.7 | `jq --version` |

## 참고
- EKS 클러스터 버전: 1.35 — kubectl은 클러스터와 마이너 버전 ±1 이내로 맞출 것
- Docker: WSL 안에 Docker Engine 직접 설치 (Docker Desktop 아님)
