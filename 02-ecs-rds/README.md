# 02 - ECS Fargate, ALB, RDS PostgreSQL

```
internet -> ALB (public subnets) -> Fargate -> RDS (private subnets)
```

The database password is managed by Secrets Manager. The test page shows the database connection status.

## Deploy

```sh
terraform init
terraform plan -out tf.tfplan
terraform apply tf.tfplan
terraform output url
```

## Logs

```sh
aws logs tail /ecs/demo-ecs-rds --follow
```

## Destroy

```sh
terraform destroy
```
