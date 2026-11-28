# 01 - EC2 web server

EC2 `t3.micro` in the default VPC with nginx serving `site/index.html`. Inbound: port 80.

## Deploy

```sh
terraform init
terraform plan -out tf.tfplan
terraform apply tf.tfplan
terraform output url
```

The page is available 1-3 minutes after `apply`.

## Update the page

Edit `site/index.html` (16 KB `user_data` limit), then run `plan` and `apply`. The instance is replaced and receives a new public IP.

## Destroy

```sh
terraform destroy
```
