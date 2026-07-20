# Intro Kubernetes in Local (KIND)

This repository contains the deliverables for the local Kubernetes introduction lab. The architecture is deployed on a **Mac M1 Pro** using **KIND (Kubernetes IN Docker)**.

## 🛠️ Prerequisites
- Docker Desktop (Apple Silicon version)
- Homebrew
- `kubectl` & `kind` CLI

## 🚀 Quick Start (Automation with Makefile)
We implemented a `Makefile` to automate the workflow. 

1. **Spin up the cluster:**
   ```bash
   make cluster-up
   ```

2. **Deploy the application (Nginx with 3 replicas & Service)**
   ```bash
   make deploy
   ```

3. **Check the infrastructure status**
   ```bash
   make status
   ```

4. **Access the application (Port-forwarding to localhost:8080)**
   ```bash
   make forward
   ```


## 🏗️ Architecture & Core Concepts Demonstrated
Deployments: Manages 3 identical replicas of Nginx (nginx:alpine) ensuring high availability.

Services: A ClusterIP service to expose the Nginx pods internally.

Resilience (Auto-healing): Tested by manually deleting a pod; Kubernetes automatically spawned a replacement immediately to maintain the desired state of 3 replicas.

Clean up: Run make cluster-down to destroy the local cluster and free up resources.
