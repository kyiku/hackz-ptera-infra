# hackz-ptera Infrastructure

AWS インフラストラクチャを Terraform で管理するリポジトリです。

## アーキテクチャ

![Architecture](architecture.drawio)

詳細は `architecture.drawio` を draw.io で開いてください。

## インフラ構成

| コンポーネント | リソース名 | 説明 |
|---------------|-----------|------|
| VPC | hackz-ptera-vpc | 10.0.0.0/16 |
| Subnet | hackz-ptera-public-1/2 | ap-northeast-1a/1c |
| ALB | hackz-ptera-alb | Application Load Balancer |
| ECS | hackz-ptera-cluster | Fargate クラスター |
| ECR | hackz-ptera-back | Docker イメージリポジトリ |
| S3 | hackz-ptera-frontend-* | React アプリ配信用 |
| S3 | hackz-ptera-assets-* | 静的アセット用 |
| CloudFront | - | CDN (d3qfj76e9d3p81.cloudfront.net) |
| CloudWatch | /ecs/hackz-ptera | ログ (7日保持) |

## エンドポイント

| 用途 | URL |
|------|-----|
| Frontend | https://d3qfj76e9d3p81.cloudfront.net/ |
| API | https://d3qfj76e9d3p81.cloudfront.net/api |
| WebSocket | wss://d3qfj76e9d3p81.cloudfront.net/ws |
| Health Check | https://d3qfj76e9d3p81.cloudfront.net/api/health |

## ルーティング

| パスパターン | 転送先 | キャッシュ |
|-------------|--------|-----------|
| `/*` (default) | S3 Frontend | TTL: 3600s |
| `/static/*` | S3 Assets | TTL: 86400s |
| `/api/*` | ALB → ECS | なし |
| `/ws` | ALB → ECS | なし |

## ファイル構成

```
.
├── main.tf              # Provider設定
├── variables.tf         # 変数定義
├── vpc.tf               # VPC, サブネット, IGW
├── s3.tf                # S3バケット
├── alb.tf               # ALB, ターゲットグループ
├── ecs.tf               # ECSクラスター, サービス
├── ecr.tf               # ECRリポジトリ
├── iam.tf               # IAMロール
├── security_groups.tf   # セキュリティグループ
├── cloudfront.tf        # CloudFront, OAC
├── outputs.tf           # 出力値
└── architecture.drawio  # アーキテクチャ図
```

## 使用方法

### 初期化

```bash
terraform init
```

### プラン確認

```bash
terraform plan
```

### 適用

```bash
terraform apply
```

### 削除

```bash
terraform destroy
```

## 変数

| 変数名 | デフォルト値 | 説明 |
|--------|-------------|------|
| project_name | hackz-ptera | リソース名プレフィックス |
| aws_region | ap-northeast-1 | AWSリージョン |
| vpc_cidr | 10.0.0.0/16 | VPC CIDR |
| ecs_cpu | 256 | ECS CPU (0.25 vCPU) |
| ecs_memory | 512 | ECS メモリ (MB) |
| container_port | 8080 | コンテナポート |

## 関連リポジトリ

| リポジトリ | 説明 |
|-----------|------|
| [hackz-ptera-front](https://github.com/kyiku/hackz-ptera-front) | フロントエンド (React + TypeScript) |
| [hackz-ptera-back](https://github.com/kyiku/hackz-ptera-back) | バックエンド (Go + Echo) |

## 注意事項

- `terraform.tfstate` はローカルに保存されています
- 本番環境では S3 + DynamoDB でのリモートステート管理を推奨
- シークレット情報は GitHub Secrets で管理してください
