# Lab 04 — GPU Containers & Kubernetes GPU Operator

- **Status:** `Planned`
- **NCP-AII Domain Alignment:** Server & System Deployment (31%), Control Plane Installation & Configuration (19%)
- **Key Topics:** Docker, NVIDIA Container Toolkit, NGC CLI, Kubernetes GPU Operator, Device Plugin, MIG in Kubernetes

---

## 1. Objectives

1. Install and configure the **NVIDIA Container Toolkit** for Docker / containerd.
2. Validate GPU access inside containers and pull/run official NVIDIA NGC container images.
3. Deploy and inspect the **NVIDIA GPU Operator** on a Kubernetes cluster (or document the Helm deployment and component lifecycle).
4. Verify GPU resource scheduling (`nvidia.com/gpu`) in Kubernetes pods.

---

## 2. Target Environment

- **Host:** Linux GPU host with Docker / containerd (and Kubernetes cluster / k3s / kubeadm for GPU Operator lab)
- **Software:** Docker, NVIDIA Container Toolkit, `kubectl`, `helm`, NGC CLI

---

## 3. Lab Steps & Commands

### Step 1: Configure NVIDIA Container Toolkit
```bash
sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker
```

### Step 2: Validate GPU Pass-Through in Docker
```bash
docker run --rm --gpus all nvidia/cuda:12.4.1-base-ubuntu22.04 nvidia-smi
```

### Step 3: Deploy NVIDIA GPU Operator on Kubernetes (Helm)
```bash
helm repo add nvidia https://helm.ngc.nvidia.com/nvidia
helm repo update

helm install --wait --generate-name \
  -n gpu-operator --create-namespace \
  nvidia/gpu-operator \
  --version=v24.9.0
```

### Step 4: Verify GPU Operator Pods & Node Allocatable GPUs
```bash
kubectl get pods -n gpu-operator
kubectl describe nodes | grep -A 5 -i "nvidia.com/gpu"
```

### Step 5: Run a Test GPU Pod
```bash
kubectl run gpu-test --rm -it --restart=Never \
  --image=nvidia/cuda:12.4.1-base-ubuntu22.04 \
  --limits='nvidia.com/gpu=1' -- nvidia-smi
```

---

## 4. Expected Results

- Docker containers successfully execute `nvidia-smi` with full access to host GPU(s).
- GPU Operator pods (driver/toolkit/device-plugin/dcgm-exporter/validator) reach `Running`/`Completed` state.
- Kubernetes nodes advertise `nvidia.com/gpu` under `Allocatable` resources and schedule GPU test pods cleanly.

---

## 5. Actual Results

> *Pending execution. Record container runtime verification outputs and Kubernetes GPU Operator pod status here once the lab is run.*

---

## 6. Troubleshooting Notes

- Record any containerd CDI/runtime config mismatches, driver conflict with host-installed drivers (`--set driver.enabled=false`), or pod scheduling errors.
