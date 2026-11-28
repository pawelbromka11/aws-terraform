# 03 - EKS

VPC, EKS cluster, managed node group (2 x `t3.small`), nginx application with a LoadBalancer Service.

Requires `kubectl` within one minor version of the cluster.

## Deploy

```sh
terraform init
terraform plan -out tf.tfplan
terraform apply tf.tfplan

aws eks update-kubeconfig --region eu-central-1 --name demo-eks
kubectl get nodes
kubectl apply -f k8s/app.yaml
kubectl get service demo-web     # address in the EXTERNAL-IP column
```

## Logs

```sh
kubectl logs -f -l app=demo-web --prefix
```

## Destroy

Delete the Kubernetes resources first. The load balancer is not tracked in the Terraform state.

```sh
kubectl delete -f k8s/app.yaml
terraform destroy
```
