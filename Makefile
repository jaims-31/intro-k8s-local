# Variables
CLUSTER_NAME=tp-k8s
DEPLOYMENT_FILE=deployment.yaml
SERVICE_FILE=service.yaml

.PHONY: help cluster-up cluster-down deploy delete forward status

# show commands
help:
	@echo "Available commands:"
	@echo "  make cluster-up   - Create the local KIND Kubernetes cluster"
	@echo "  make cluster-down - Delete the local KIND Kubernetes cluster"
	@echo "  make deploy       - Apply Kubernetes manifests (Deployment and Service)"
	@echo "  make delete       - Remove Kubernetes manifests from the cluster"
	@echo "  make forward      - Port-forward the Nginx service to localhost:8080"
	@echo "  make status       - Check the status of all Kubernetes resources"

# Create the KIND cluster
cluster-up:
	@echo "Creating KIND cluster '$(CLUSTER_NAME)'..."
	kind create cluster --name $(CLUSTER_NAME)

# Delete the KIND cluster
cluster-down:
	@echo "Deleting KIND cluster '$(CLUSTER_NAME)'..."
	kind delete cluster --name $(CLUSTER_NAME)

# Deploy the manifests
deploy:
	@echo "Deploying Nginx manifests..."
	kubectl apply -f $(DEPLOYMENT_FILE)
	kubectl apply -f $(SERVICE_FILE)

# Delete the manifests
delete:
	@echo "Deleting Nginx manifests..."
	kubectl delete -f $(DEPLOYMENT_FILE)
	kubectl delete -f $(SERVICE_FILE)

# Port-forward to local machine
forward:
	@echo "Port-forwarding service to http://localhost:8080..."
	kubectl port-forward svc/nginx-service 8080:80

# View cluster status
status:
	@echo "Fetching all resources in the default namespace..."
	kubectl get all