# Trendify – React Application Deployment on AWS EKS

## Project Overview
This project demonstrates the deployment of a React-based Trendify application using Docker, Jenkins CI/CD, Terraform, AWS EKS and Kubernetes. Prometheus and Grafana are used for monitoring.

## Technologies Used
- AWS EC2, VPC, IAM, EKS
- Terraform
- Docker and Docker Hub
- Jenkins
- Kubernetes
- Prometheus
- Grafana
- Git and GitHub

## Architecture
1. Application source code is stored in GitHub.
2. Docker builds the application image.
3. Jenkins automates the build and deployment pipeline.
4. Docker images are pushed to Docker Hub.
5. Kubernetes deploys the application on AWS EKS.
6. A LoadBalancer exposes the application externally.
7. Prometheus collects cluster metrics.
8. Grafana visualizes CPU, memory and pod metrics.

## Deployment Details

### Docker
- Dockerized the application using a Dockerfile.
- Built and pushed the image to Docker Hub.
- Repository: https://hub.docker.com/r/dhanyasathasivam/trend-app

### Jenkins CI/CD
Pipeline stages:
1. Checkout
2. Build Docker Image
3. Login to Docker Hub
4. Push Docker Image
5. Deploy to EKS

### AWS EKS and Kubernetes
- EKS cluster: `trend-eks`
- Worker nodes: 2
- Application deployment: `trend-app`
- Replicas: 2
- Service: `trend-service`
- Service type: LoadBalancer
- Container port: 3000

### Monitoring
Prometheus and Grafana were deployed in the `monitoring` namespace.

Grafana dashboard panels:
- Node CPU Usage
- Node Memory Usage
- Kubernetes Pods by Namespace
- Trend App Running Pods

### Terraform
Terraform configuration provisions the Jenkins infrastructure, including VPC, subnet, Internet Gateway, route table, security group, IAM role and EC2 instance.

## Screenshots

Screenshots are available in the `screenshots/` directory.

## Application
The application is exposed through an AWS Kubernetes LoadBalancer.

## Conclusion
Successfully deployed the Trendify application on AWS EKS using Docker, Jenkins CI/CD and Kubernetes, with Prometheus and Grafana for monitoring.
