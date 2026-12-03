# Terraform Resources

### Check out the client's job description here: https://www.upwork.com/jobs/~022110673533973398794
<img width="1920" height="963" alt="image" src="https://github.com/user-attachments/assets/ce6a17e4-c334-4a5d-b669-c51fa8e64991" />   
    
These are some Terraform templates for provisioning AWS infrastructure as code, built while learning Terraform and AWS.

## Projects

| Folder | What it builds |
|---|---|
| [`aws-eks-ec2`](./aws-eks-ec2) | **Flagship.** EKS cluster (Auto Mode) with a managed NodeGroup, EBS CSI driver, IAM roles, VPC and a kubectl-ready EC2 jump box |
| [`aws-vpc-ec2-nginx`](./aws-vpc-ec2-nginx) | Custom VPC and an EC2 instance running NGINX that serves a static page |
| [`aws-ec2`](./aws-ec2) | EC2 instance template |
| [`aws-S3`](./aws-S3) | S3 bucket template |
| [`static-website-host`](./static-website-host) | Static website hosted on S3 |

## EKS project highlights

- VPC with 2 public subnets across 2 Availability Zones
- Auto Mode cluster plus a managed NodeGroup (2 nodes) with vpc-cni, kube-proxy, CoreDNS and EBS CSI add-ons
- Dedicated IAM roles for the cluster, nodes and EBS CSI driver (Pod Identity)
- EC2 jump box with AWS CLI, kubectl and git preinstalled through `user_data`

## Usage

```bash
cd <folder>
terraform init && terraform plan && terraform apply
```

Requires Terraform and the AWS CLI configured with your credentials. Run `terraform destroy` when you are done to avoid charges. For the EKS project, delete any Kubernetes LoadBalancers and PVCs first.

**Tech:** Terraform · AWS (VPC, EC2, S3, EKS, IAM, EBS) · NGINX · Kubernetes
