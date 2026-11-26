# NCP-AII Study Log

Structured 8-week study plan (~130–160 hours total, 15–20 hours/week) targeting the **NVIDIA Certified Professional – AI Infrastructure (NCP-AII)** certification.

---

## Exam Overview

- **Exam Code / Name:** NCP-AII (NVIDIA Certified Professional – AI Infrastructure)
- **Duration:** 120 minutes
- **Questions:** 70–75
- **Validity:** 2 years
- **Domain Weights:**
  - Cluster Testing & Validation — **33%**
  - Server & System Deployment — **31%**
  - Control Plane Installation & Configuration — **19%**
  - Troubleshooting & Performance Optimization — **12%**
  - Physical Layer Management — **5%**

---

## 8-Week Study Checklist

### Week 1 — AI Infrastructure Fundamentals (15h)
- [ ] Complete AI Infrastructure & Operations Fundamentals course (NVIDIA Academy / Udemy NCA-AIIO)
- [ ] Understand DGX, HGX, GPU, and DPU roles in AI data centers
- [ ] Contrast AI Training vs. AI Inference infrastructure requirements
- [ ] Review NVIDIA DGX SuperPOD reference architecture

### Week 2 — GPU Hardware & Server Deployment (15–18h)
- [ ] Study PCIe, NVLink, NVSwitch, and GPU topology (`nvidia-smi topo -m`)
- [ ] Review BMC, firmware management, power, and cooling requirements
- [ ] Understand GPU ECC memory, Xid errors, and MIG partitioning
- [ ] Complete Lab 01 (`labs/01-gpu`)

### Week 3 — AI Networking & Storage (15–18h)
- [ ] Study InfiniBand, RDMA, and RoCEv2 (PFC, ECN, congestion control)
- [ ] Study GPUDirect RDMA and GPUDirect Storage (GDS)
- [ ] Understand ConnectX NICs and BlueField DPU / DOCA architecture
- [ ] Complete Lab 02 (`labs/02-networking`) and Lab 03 (`labs/03-storage`)

### Week 4 — GPU Software Stack & Containers (15h)
- [ ] Install and verify NVIDIA Driver and CUDA Toolkit
- [ ] Configure NVIDIA Container Toolkit and NGC CLI
- [ ] Run GPU workloads in Docker and study Kubernetes GPU Operator
- [ ] Complete Lab 04 (`labs/04-containers`)

### Week 5 — Cluster Deployment & Job Scheduling (20h)
- [ ] Study Base Command Manager (BCM) architecture, HA, and node provisioning
- [ ] Practice PXE boot and node image management concepts in PVE lab
- [ ] Deploy and configure Slurm, Enroot, and Pyxis
- [ ] Complete Lab 05 (`labs/05-cluster`)

### Week 6 — Cluster Testing & Performance Validation (20h)
- [ ] Run NCCL Tests (`all_reduce_perf`) and interpret algorithm vs. bus bandwidth
- [ ] Study HPL, ClusterKit, and burn-in validation methodologies
- [ ] Inspect InfiniBand / RDMA performance and port error counters
- [ ] Complete Lab 06 (`labs/06-benchmarking`)

### Week 7 — Troubleshooting & Performance Optimization (15–18h)
- [ ] Practice DCGM diagnostics (`dcgmi diag`) and NVSM health checks
- [ ] Build RCA runbooks for GPU Xid errors, ECC errors, and PCIe degradation
- [ ] Diagnose NCCL communication stalls and GPU utilization bottlenecks
- [ ] Complete Lab 07 (`labs/07-troubleshooting`)

### Week 8 — Final Review & Exam Readiness (15–16h)
- [ ] Audit every item against the official NCP-AII Exam Study Guide
- [ ] Complete official practice questions and review weak areas
- [ ] Finalize all lab documentation and troubleshooting runbooks
- [ ] Schedule and take the NCP-AII exam

---

## Core Reference Links

- [NVIDIA NCP-AII Certification & Study Guide](https://www.nvidia.com/en-us/learn/certification/ai-infrastructure-professional/)
- [NVIDIA DGX SuperPOD Documentation](https://docs.nvidia.com/dgx-superpod/)
- [NVIDIA Base Command Manager Documentation](https://docs.nvidia.com/base-command-manager/)
- [NVIDIA NCCL Documentation](https://docs.nvidia.com/deeplearning/nccl/user-guide/docs/index.html)
- [NVIDIA NCCL Tests (GitHub)](https://github.com/NVIDIA/nccl-tests)
- [NVIDIA DCGM Documentation](https://docs.nvidia.com/datacenter/dcgm/latest/user-guide/index.html)
- [NVIDIA Container Toolkit Documentation](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/index.html)
- [NVIDIA GPU Operator Documentation](https://docs.nvidia.com/datacenter/cloud-native/gpu-operator/latest/index.html)
- [Slurm Workload Manager Documentation](https://slurm.schedmd.com/documentation.html)

---

## Weekly Log Entries

> Record dated study notes, key takeaways, and blockers below as you progress.

### Template
```markdown
### YYYY-MM-DD — Week X
- **Completed:**
- **Key Takeaways:**
- **Blockers / Questions:**
```
