# AI Infrastructure Lab Architecture

This document describes the hybrid lab architecture used for hands-on experimentation and NVIDIA NCP-AII certification preparation, as well as how it maps to production AI data center designs (e.g., NVIDIA DGX SuperPOD).

---

## 1. Hybrid Lab Environment

Because full multi-node GPU + InfiniBand clusters are expensive to maintain locally, the lab is split into two complementary environments:

### A. Local Proxmox VE (PVE) Control-Plane Lab

Used for practicing cluster provisioning, PXE boot, Base Command Manager (BCM) concepts, Slurm scheduling, management networking, and Linux automation without cloud cost.

| VM Name | vCPU | RAM | Role | Key Services |
| :--- | :---: | :---: | :--- | :--- |
| `head-node` | 4 | 8 GB | Cluster Management / Controller | BCM / Slurm Controller (`slurmctld`), DHCP/PXE, NFS |
| `compute-01` | 4 | 4 GB | Compute Node 01 | `slurmd`, Munge, Enroot/Pyxis, Monitoring Agent |
| `compute-02` | 4 | 4 GB | Compute Node 02 | `slurmd`, Munge, Enroot/Pyxis, Monitoring Agent |

> Note: Resource allocations are baseline suggestions and may be adjusted based on specific BCM or Slurm version requirements.

### B. On-Demand Cloud GPU Lab

Used for hardware-dependent exercises that cannot be simulated in standard VMs (CUDA, `nvidia-smi`, MIG, DCGM diagnostics, NVIDIA Container Toolkit, multi-GPU NCCL benchmarks, and RDMA/InfiniBand when available).

- **Target Providers:** RunPod, Vast.ai, Lambda (preferring full VM or bare-metal instances over restricted containers)
- **Key Focus Areas:**
  - Single-GPU / Multi-GPU host validation (`nvidia-smi`, `dcgmi`)
  - Container GPU pass-through & NGC images
  - Multi-GPU intra-node (`NVLink` / `PCIe`) and inter-node (`NCCL Tests`) benchmarking

---

## 2. Production AI Cluster Reference Mapping (DGX SuperPOD)

```text
+-----------------------------------------------------------------------+
|                       Control & Management Plane                      |
|   Base Command Manager (BCM) | Slurm / Kubernetes | DCGM / NVSM       |
+-----------------------------------+-----------------------------------+
                                    | Out-of-Band (BMC) & Management Net
+-----------------------------------v-----------------------------------+
|                         GPU Compute Fabric                            |
|   [ GPU Node 1: 8x GPU + NVLink/NVSwitch + ConnectX / BlueField ]     |
|   [ GPU Node 2: 8x GPU + NVLink/NVSwitch + ConnectX / BlueField ]     |
|                 |                                    |                |
|      East-West Compute Fabric             North-South Storage Fabric  |
|   (InfiniBand / Spectrum-X RoCEv2)        (GPUDirect Storage / RDMA)  |
+-----------------+------------------------------------+----------------+
                  |                                    |
+-----------------v-----------------+  +---------------v----------------+
|    High-Speed Compute Switches    |  |   High-Performance AI Storage  |
|  (NVIDIA Quantum / Spectrum-X)    |  | (Parallel FS / NVMe-oF / GDS)  |
+-----------------------------------+  +--------------------------------+
```

---

## 3. Traditional Enterprise SAN vs. AI Networking

| Dimension | Traditional FC SAN | AI Networking (InfiniBand / RoCEv2) |
| :--- | :--- | :--- |
| Primary Goal | Host-to-storage block access | High-bandwidth, low-latency GPU-to-GPU collective communication |
| Transport | Fibre Channel | InfiniBand (RDMA), Spectrum-X Ethernet (RoCEv2) |
| Typical Link Speeds | 16 / 32 / 64 Gbps | 200 / 400 / 800 Gbps |
| Switches | Brocade, Cisco MDS | NVIDIA Quantum (IB), NVIDIA Spectrum (Ethernet) |
| Common Failure Modes | CRC errors, frame drops, BB credit starvation | RDMA drops, congestion, PFC pause storms, ECN misconfiguration |
| Key Metrics | IOPS, Latency | Bus Bandwidth (`busbw`), Collective Latency, GPU Utilization |
