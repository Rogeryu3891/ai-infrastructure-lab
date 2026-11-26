# Lab 06 — Cluster Benchmarking & Validation

- **Status:** `Planned`
- **NCP-AII Domain Alignment:** Cluster Testing & Validation (33% — highest-weighted NCP-AII domain)
- **Key Topics:** NCCL Tests (`all_reduce_perf`), HPL (High Performance Linpack), ClusterKit, DCGM Diagnostics, Burn-in Acceptance Testing

---

## 1. Objectives

1. Establish an end-to-end acceptance validation checklist for a newly deployed GPU cluster.
2. Run **DCGM Diagnostics** (`dcgmi diag -r 1/2/3/4`) to validate GPU health, memory, PCIe bandwidth, and thermal stability.
3. Build and run **NCCL Tests** (`all_reduce_perf`) to measure intra-node (`NVLink`/`PCIe`) and inter-node (`InfiniBand`/`RoCE`) collective bandwidth.
4. Interpret NCCL `algbw` (algorithm bandwidth) vs. `busbw` (bus bandwidth) and compare against hardware theoretical peaks.
5. Review **HPL** and **ClusterKit** methodologies for compute and cluster burn-in validation.

---

## 2. Target Environment

- **Host:** Multi-GPU cloud instance (2x / 4x / 8x GPU) or multi-node GPU cluster
- **Tools:** `dcgmi`, `nccl-tests`, MPI (`openmpi`), NGC HPC-Benchmarks container (for HPL)

---

## 3. Lab Steps & Commands

### Step 1: Run DCGM Diagnostics
```bash
# Quick health check (Level 1)
dcgmi diag -r 1

# Medium diagnostic (Level 2)
dcgmi diag -r 2

# Extended / hardware stress validation (Level 3 — takes several minutes)
# dcgmi diag -r 3
```

### Step 2: Build & Run NCCL Tests (`all_reduce_perf`)
```bash
git clone https://github.com/NVIDIA/nccl-tests.git
cd nccl-tests
make -j$(nproc)

# Example: single-node multi-GPU AllReduce from 8B to 4GB
./build/all_reduce_perf -b 8 -e 4G -f 2 -g $(nvidia-smi -L | wc -l)
```

### Step 3: Enable NCCL Debug Logging for Topology & Transport Inspection
```bash
NCCL_DEBUG=INFO ./build/all_reduce_perf -b 64M -e 1G -f 2 -g $(nvidia-smi -L | wc -l)
```

### Step 4: Document HPL & Burn-in Acceptance Criteria
- Record target pass/fail thresholds for:
  - GPU thermal throttling and power capping
  - Zero uncorrected ECC or Xid errors during burn-in
  - Expected `busbw` percentage of peak NVLink / InfiniBand bandwidth

---

## 4. Expected Results

- `dcgmi diag` passes all diagnostic checks with no hardware or PCIe errors.
- `all_reduce_perf` completes with `Avg bus bandwidth` aligned with the underlying interconnect (PCIe vs. NVLink/NVSwitch).
- `NCCL_DEBUG=INFO` confirms the expected transport (`P2P/NVL` intra-node, `NET/IB` or `NET/Socket` inter-node).

---

## 5. Actual Results

> *Pending execution. Record actual `dcgmi diag` summaries and `all_reduce_perf` bandwidth tables here once the lab is run.*

---

## 6. Troubleshooting Notes

- Record any unexpected fallback to `SHM` or `Socket` transport, PCIe bandwidth degradation, or thermal throttling observed during stress runs.
