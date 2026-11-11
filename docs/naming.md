# 이름 규칙표 (2026-11-11 확정)

## 규칙
- AWS 리소스: `iot-` 접두사 + 하이픈 (Terraform 변수 `name_prefix = "iot"`)
- DynamoDB 테이블만 밑줄: `iot_` + 이름
- 경로형(시크릿, ECR): `iot/` + 이름
- IoT Rule: 하이픈 불가라 밑줄
- Kubernetes(네임스페이스, ServiceAccount, Deployment): 접두사 없음
- 코드에는 이름을 쓰지 않고 환경 변수로 받음 (값은 Terraform output)

## 데이터 경로
| 종류 | 이름 | 비고 |
|---|---|---|
| SQS | `iot-ingest-queue` | 일반 큐, 보관 4일 |
| SQS DLQ | `iot-ingest-dlq` | maxReceiveCount 3 |
| SNS | `iot-alert-topic` | 이메일 + Q Developer |
| IoT Thing | `iot-sensor-sim` | 시뮬레이터 1대 = 인증서 1개 |
| IoT 정책 | `iot-sensor-policy` | |
| IoT Rule | `iot_ingest_to_sqs` | 에러 액션 → 로그 그룹 |
| MQTT 토픽 | `sensors/<sensor_id>/telemetry` | 메시지 스키마에서 확정 |

## DynamoDB
| 이름 | 용도 | 설정 |
|---|---|---|
| `iot_thresholds` | 센서 유형별 임계치 | PITR |
| `iot_anomalies` | 이상징후 기록 | PITR |
| `iot_alert_history` | 알림 이력 | PITR |
| `iot_sensor_state` | 센서별 최신 상태 + 연속 초과 카운터 | seq 조건부 쓰기 |
| `iot_sensor_readings` | 1시간 측정값 | TTL 1시간 |
| `iot_alert_dedup` | 알림 중복 방지 | TTL |

## 시크릿 (Secrets Manager)
| 이름 | 쓰는 곳 |
|---|---|
| `iot/github-token` | Jenkins (iot-manifests 쓰기 전용) |
| `iot/grafana-admin` | Grafana (ns monitoring) |
| `iot/argocd-admin` | Argo CD (ns argocd) |
| `iot/argocd-repo` | Argo CD 저장소 연결 (ns argocd) |
| `iot/slack-ops-webhook` | Grafana 알림 연락처 (ns monitoring) |

## ECR
`iot/sensor-worker`, `iot/dashboard-api`, `iot/web`, `iot/sensor-simulator`

## 인프라
| 종류 | 이름 |
|---|---|
| tfstate 버킷 | `iot-tfstate-<계정ID>` (S3 이름은 전역 고유) |
| VPC | `iot-vpc` |
| 서브넷 | `iot-public-a`, `iot-public-b`, `iot-private-a`, `iot-private-b` |
| NAT | `iot-nat` (Regional) |
| EKS 클러스터 | `iot-eks` |
| EKS 역할 | `iot-eks-cluster`, `iot-eks-node` |
| ALB | IngressClassParams group `iot` |
| Jenkins | EC2 `iot-jenkins`, 보안 그룹 `iot-jenkins-sg`, 키 페어 `iot-jenkins-key`, 역할 `iot-jenkins` |
| IoT Rule 역할 | `iot-rule-to-sqs` |
| Q Developer | `iot-slack-sensor` |
| Budgets | `iot-monthly` ($50), `iot-daily` ($15) |

## 로그 그룹
| 이름 | 내용 |
|---|---|
| `/aws/iot/iot-rule-errors` | IoT Rule 에러 액션 |
| `/aws/eks/iot-eks/cluster` | 컨트롤 플레인 (EKS가 정한 형식) |
| `/iot/containers` | Fluent Bit 컨테이너 로그 |

## Kubernetes
네임스페이스: `iot`, `monitoring`, `keda`, `external-secrets`, `argocd`, `logging`

| ServiceAccount | 네임스페이스 | IAM 역할 (Pod Identity) | 이름을 정하는 곳 |
|---|---|---|---|
| `sensor-worker` | iot | `iot-sensor-worker` | base 매니페스트 |
| `dashboard-api` | iot | `iot-dashboard-api` | base 매니페스트 |
| `keda-operator` | keda | `iot-keda-operator` | KEDA 차트 values에 명시 |
| `grafana` | monitoring | `iot-grafana` | kube-prometheus-stack values `grafana.serviceAccount.name` (기본값은 `<릴리스>-grafana`라 꼭 지정) |
| `fluent-bit` | logging | `iot-fluent-bit` | fluent-bit 차트 values에 명시 |
| `external-secrets` | external-secrets | `iot-external-secrets` | external-secrets 차트 values에 명시 |

web은 AWS를 호출하지 않아 ServiceAccount와 역할이 없음.

## 태그 (모든 AWS 리소스)
`Project = iot`, `Stack = persistent | infra | bootstrap | jenkins`, `ManagedBy = terraform`
