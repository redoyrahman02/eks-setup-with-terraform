# EKS Cluster Setup and Application Deployment

This repository contains the Infrastructure as Code (IaC) configuration using Terraform to provision an Amazon Elastic Kubernetes Service (EKS) cluster and the CI/CD instructions to deploy a Node.js application.

## Infrastructure Provisioning

The Terraform configuration provisions an EKS cluster, configures the Nginx Ingress Controller, and sets up an AWS Network Load Balancer (NLB) with two `t3a.medium` worker nodes.

### Create the EKS Cluster with Terraform

To initialize and provision the infrastructure, execute the following commands in your terminal:

```bash
terraform init
terraform plan -out enosis
terraform apply "enosis"
```

*Note: After the cluster is created, you may need to update your local `kubeconfig` to interact with the cluster using `kubectl`:*
```bash
aws eks update-kubeconfig --region <your-region> --name <cluster-name>
```

## Application Deployment

The Node.js application source code should include a `buildspec.yml` file and a Kubernetes `deployment.yml` manifest to facilitate deployment to the EKS cluster via AWS CodeBuild.

### Deployment Steps

To deploy the application to the EKS cluster, follow these steps:

1. **Create an ECR Repository**: Set up an Amazon Elastic Container Registry (ECR) to store the application's Docker images.
2. **Configure CodeBuild**: Create an AWS CodeBuild project to build the application image, push it to ECR, and apply the Kubernetes deployment.
3. **Set Environment Variables**: Configure the following environment variables within your CodeBuild project environment:
   - `AWS_ACCOUNT_ID`
   - `IMAGE_REPO_NAME`
   - `ENVIRONMENT`
   - `CLUSTER_NAME`
   - `NUMBER_OF_REPLICAS`
   - `RUNNING_PORT`
   - `PROJECT_NAME`
4. **Configure IAM Permissions**: Attach the necessary IAM policies to the CodeBuild service role. The role requires permissions to push images to ECR and to interact with the EKS cluster's Kubernetes API.
5. **Trigger the Build**: Start the CodeBuild project run. It will build the application, push the container image to ECR, and deploy the application to EKS.
6. **Access the Application**: Once the deployment completes successfully, the application will be accessible via the NLB DNS name. You can reach it at the following URL pattern:
   
   `http://{nlb-dns-name}/{project-name}-{environment}`
