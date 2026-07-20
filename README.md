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
