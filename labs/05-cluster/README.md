# Lab 05 — Cluster Deployment, BCM & Slurm Scheduling

- **Status:** `Planned`
- **NCP-AII Domain Alignment:** Control Plane Installation & Configuration (19%), Server & System Deployment (31%)
- **Key Topics:** Base Command Manager (BCM), PXE Boot & Node Provisioning, Slurm, Munge, Enroot, Pyxis

---

## 1. Objectives

1. Provision a 3-node local cluster (`head-node`, `compute-01`, `compute-02`) on Proxmox VE (PVE).
2. Study **NVIDIA Base Command Manager (BCM)** architecture: head-node HA, software images, node categories, PXE provisioning, and `cmsh` management workflows.
3. Deploy and configure **Slurm** (`slurmctld`, `slurmd`, `munge`) across the head node and compute nodes.
4. Configure **Enroot** and **Pyxis** for containerized Slurm jobs (mirroring DGX SuperPOD / BCM workflows).
5. Submit and validate multi-node batch and interactive jobs (`sinfo`, `srun`, `sbatch`, `squeue`).

---

## 2. Target Environment

- **Platform:** Local Proxmox VE (PVE) Cluster
  - `head-node`: 4 vCPU, 8 GB RAM (Ubuntu LTS — Slurm Controller / Management)
  - `compute-01`: 4 vCPU, 4 GB RAM (Ubuntu LTS — Compute Node)
  - `compute-02`: 4 vCPU, 4 GB RAM (Ubuntu LTS — Compute Node)
- **Software:** Slurm, Munge, NFS, Enroot, Pyxis (and BCM documentation / `cmsh` reference)

---

## 3. Lab Steps & Commands

### Step 1: Verify Hostname Resolution, Time Sync & Munge Auth
```bash
hostnamectl
chronyc tracking
munge -n | ssh compute-01 unmunge
```

### Step 2: Verify Slurm Cluster State
```bash
sinfo
scontrol show nodes
scontrol show partitions
```

### Step 3: Run Multi-Node Interactive & Batch Jobs
```bash
# Multi-node hostname check
srun -N 2 hostname

# Check job queue and accounting
squeue
```

### Step 4: Containerized Slurm Job with Enroot / Pyxis (When Configured)
```bash
# Example Pyxis container execution
# srun --container-image=ubuntu:22.04 hostname
```

### Step 5: BCM Operational Concepts Checklist
- Document head-node HA failover architecture.
- Document PXE provisioning flow (DHCP → TFTP/HTTP → kernel/initrd → software image sync).
- Document key `cmsh` contexts (`device`, `category`, `softwareimage`, `wlm`).

---

## 4. Expected Results

- `sinfo` reports `compute-01` and `compute-02` in `idle` state.
- `srun -N 2 hostname` executes across both compute nodes cleanly.
- Containerized jobs via Enroot/Pyxis launch without root privileges on compute nodes.

---

## 5. Actual Results

> *Pending execution. Record PVE VM layout, `sinfo`/`srun` outputs, and Slurm/BCM configuration notes here once the lab is run.*

---

## 6. Troubleshooting Notes

- Record any Munge key permission errors, `slurm.conf` synchronization mismatches, node `DRAIN`/`DOWN` recovery (`scontrol update`), or firewall/port issues.
