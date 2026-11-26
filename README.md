# AI Infrastructure Lab

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Certification](https://img.shields.io/badge/Target-NVIDIA%20NCP--AII-76B900.svg)](https://www.nvidia.com/en-us/learn/certification/ai-infrastructure-professional/)

Hands-on AI Infrastructure labs covering GPU cluster deployment, high-performance networking, AI storage, container orchestration, benchmarking, and L3 troubleshooting — aligned with **NVIDIA Certified Professional – AI Infrastructure (NCP-AII)** certification objectives.

---

## Project Goals

1. **NCP-AII Certification Preparation**: Systematically cover the official NCP-AII exam domains through hands-on labs, architecture notes, and structured study logs.
2. **Production-Oriented Portfolio**: Document reproducible deployment workflows, validation benchmarks, and root-cause analysis (RCA) runbooks bridging enterprise storage/SAN, Linux, and Kubernetes experience into AI infrastructure engineering.

---

## NCP-AII Exam Domain Alignment

| Exam Domain | Weight | Corresponding Labs |
| :--- | :---: | :--- |
| Cluster Testing & Validation | 33% | Lab 06 (Benchmarking & Validation) |
| Server & System Deployment | 31% | Lab 01 (GPU), Lab 04 (Containers) |
| Control Plane Installation & Configuration | 19% | Lab 05 (Cluster Deployment & Slurm) |
| Troubleshooting & Performance Optimization | 12% | Lab 07 (Troubleshooting & RCA) |
| Physical Layer Management | 5% | Lab 01 (GPU), Lab 02 (Networking), Lab 03 (Storage) |

---

## Lab Roadmap & Progress

**Overall Progress:** `0 / 7 Labs Completed (0%)`

| Lab | Topic | Key Technologies | Status |
| :---: | :--- | :--- | :---: |
| [01](labs/01-gpu/README.md) | GPU Architecture & Deployment | CUDA, Driver, PCIe, NVLink, NVSwitch, MIG, BMC | `Planned` |
| [02](labs/02-networking/README.md) | AI High-Performance Networking | InfiniBand, RDMA, RoCEv2, PFC/ECN, ConnectX, BlueField DPU | `Planned` |
| [03](labs/03-storage/README.md) | AI Storage & Data Pipeline | GPUDirect Storage (GDS), Parallel FS, Storage Benchmarking | `Planned` |
| [04](labs/04-containers/README.md) | GPU Containers & Kubernetes | Docker, NVIDIA Container Toolkit, NGC, Kubernetes GPU Operator | `Planned` |
| [05](labs/05-cluster/README.md) | Cluster Deployment & Scheduling | Base Command Manager (BCM), Slurm, Enroot, Pyxis, PXE | `Planned` |
| [06](labs/06-benchmarking/README.md) | Cluster Benchmarking & Validation | NCCL Tests, HPL, ClusterKit, DCGM Diagnostics, Burn-in | `Planned` |
| [07](labs/07-troubleshooting/README.md) | Troubleshooting & RCA Runbooks | DCGM, NVSM, GPU Xid Errors, ECC, PCIe/Fabric Bottlenecks | `Planned` |

> **Note:** All labs are currently marked `Planned`. Actual execution outputs, benchmark numbers, and troubleshooting findings will be recorded only after running each lab on real or virtualized environments.

---

## Repository Structure

```text
ai-infrastructure-lab/
├── README.md
├── LICENSE
├── .gitignore
├── docs/
│   ├── architecture.md       # Reference AI cluster & lab environment architecture
│   └── study-log.md          # 8-week NCP-AII study plan & progress tracker
├── labs/
│   ├── 01-gpu/               # GPU hardware, drivers, topology & MIG
│   ├── 02-networking/        # InfiniBand, RDMA, RoCEv2 & DPU
│   ├── 03-storage/           # AI storage & GPUDirect Storage (GDS)
│   ├── 04-containers/        # Container Toolkit, NGC & K8s GPU Operator
│   ├── 05-cluster/           # BCM, Slurm, Enroot/Pyxis & PXE provisioning
│   ├── 06-benchmarking/      # NCCL Tests, HPL & DCGM validation
│   └── 07-troubleshooting/   # Xid errors, ECC, fabric & performance RCA
└── scripts/
    └── check-gpu.sh          # Quick GPU, driver, topology & RDMA health check
```

---

## Quick Start

Run the health-check script on a Linux GPU host to capture baseline system, GPU, topology, and RDMA/InfiniBand diagnostics:

```bash
chmod +x scripts/check-gpu.sh
./scripts/check-gpu.sh
```

---

## Documentation

- [Reference Architecture](docs/architecture.md) — Local Proxmox VE (PVE) cluster layout, cloud GPU lab topology, and DGX SuperPOD conceptual mapping.
- [NCP-AII Study Log](docs/study-log.md) — 8-week structured study plan, official documentation links, and weekly progress tracker.

---

## License

This project is licensed under the [MIT License](LICENSE).
