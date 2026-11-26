# Lab 03 — AI Storage & GPUDirect Storage (GDS)

- **Status:** `Planned`
- **NCP-AII Domain Alignment:** Server & System Deployment (31%), Cluster Testing & Validation (33%)
- **Key Topics:** AI Storage Data Pipeline, Parallel File Systems, NVMe-oF, GPUDirect Storage (GDS), `fio` & `gdsio` Benchmarking

---

## 1. Objectives

1. Analyze AI training and checkpointing I/O patterns (sequential read throughput for dataset ingestion vs. bursty high-bandwidth writes for checkpoints).
2. Benchmark local NVMe / shared storage throughput and latency using `fio`.
3. Understand how **GPUDirect Storage (GDS)** bypasses CPU bounce buffers to transfer data directly between storage and GPU HBM.
4. Verify GDS prerequisites (`nvidia-fs` kernel module, `gdscheck`, `gdsio`) on supported hardware.
5. Connect enterprise storage/SAN troubleshooting principles to AI storage bottlenecks (GPU starvation analysis).

---

## 2. Target Environment

- **Host:** Linux GPU host with local NVMe or mounted parallel/NFS storage
- **Tools:** `fio`, `iostat`, `nvme-cli`, `gdscheck`, `gdsio` (NVIDIA Magnum IO GPUDirect Storage)

---

## 3. Lab Steps & Commands

### Step 1: Inspect Storage Devices & Mount Options
```bash
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT,MODEL
mount | grep -E 'nfs|lustre|wekafs|vast|gpfs|nvme'
```

### Step 2: Run Baseline Storage Throughput & IOPS Benchmarks (`fio`)
```bash
# Sequential Read (simulating training dataset streaming)
fio --name=seq_read --directory=/tmp/fio-test --rw=read --bs=1M --size=4G \
    --numjobs=4 --iodepth=16 --ioengine=libaio --direct=1 --group_reporting

# Sequential Write (simulating model checkpointing)
fio --name=seq_write --directory=/tmp/fio-test --rw=write --bs=1M --size=4G \
    --numjobs=4 --iodepth=16 --ioengine=libaio --direct=1 --group_reporting
```

### Step 3: Verify GPUDirect Storage (GDS) Status (Supported Hosts)
```bash
lsmod | grep nvidia_fs
/usr/local/cuda/gds/tools/gdscheck -p
```

### Step 4: Run `gdsio` Comparison (CPU-Path vs. Direct GPU-Path)
```bash
# Example GDS read benchmark (adjust directory, GPU ID, and transfer size)
# /usr/local/cuda/gds/tools/gdsio -D /mnt/ai-storage/gds-test -d 0 -w 4 -s 1G -i 1M -x 0 -I 0
```

---

## 4. Expected Results

- Baseline `fio` throughput and latency metrics clearly documented for sequential read/write workloads.
- `gdscheck -p` reports supported filesystem/NVMe paths and `nvidia-fs` module status.
- Clear understanding of how storage latency and throughput impact GPU utilization during training and checkpointing.

---

## 5. Actual Results

> *Pending execution. Record actual `fio` / `gdsio` throughput, IOPS, and latency numbers here once the lab is run.*

---

## 6. Troubleshooting Notes

- Record any direct I/O errors, mount option issues, page cache effects, or GDS compatibility findings.
