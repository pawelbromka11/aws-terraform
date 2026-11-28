# aws-terraform

AWS infrastructure in Terraform. Each project is independent and keeps its own state.

| Project | Infrastructure |
|---|---|
| [`01-ec2-web`](01-ec2-web) | EC2 instance serving a static page with nginx |
| [`02-ecs-rds`](02-ecs-rds) | VPC, Application Load Balancer, ECS Fargate, RDS PostgreSQL |
| [`03-eks`](03-eks) | VPC, EKS cluster, managed node group, sample application |

## Requirements

- Terraform >= 1.10
- AWS CLI with an authenticated session
- kubectl (`03-eks`)

## Deploy

In the project directory:

```sh
terraform init
terraform plan -out tf.tfplan
terraform apply tf.tfplan
```

## Destroy

```sh
terraform destroy
```

`03-eks` requires an additional step, described in its README.

## CI

[GitHub Actions](.github/workflows/terraform.yml): `terraform fmt -check` and `terraform validate` for every project.
