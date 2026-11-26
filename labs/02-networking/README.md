# Lab 02 — AI High-Performance Networking

- **Status:** `Planned`
- **NCP-AII Domain Alignment:** Physical Layer Management (5%), Server & System Deployment (31%), Troubleshooting & Performance Optimization (12%)
- **Key Topics:** InfiniBand, RDMA, RoCEv2, PFC & ECN, GPUDirect RDMA, ConnectX NICs, BlueField DPU / DOCA

---

## 1. Objectives

1. Inspect RDMA-capable network interfaces (InfiniBand or RoCEv2 ConnectX NICs) and verify link state and speed.
2. Verify Subnet Manager (InfiniBand) or lossless Ethernet parameters (PFC / ECN / MTU) for RoCEv2.
3. Run baseline RDMA bandwidth and latency micro-benchmarks (`ib_write_bw`, `ib_write_lat`).
4. Verify GPUDirect RDMA (`nvidia-peermem`) readiness and map NIC-to-GPU PCIe/NUMA topology.
5. Document BlueField DPU & DOCA software stack concepts for AI clusters.

---

## 2. Target Environment

- **Host:** Cloud GPU node(s) with InfiniBand or RoCEv2 ConnectX NICs (or local Linux lab for software/tool familiarity)
- **Packages:** `infiniband-diags`, `rdma-core`, `perftest`, `ethtool`, `mlnx-ofed` / `doca-host`

---

## 3. Lab Steps & Commands

### Step 1: Enumerate RDMA & InfiniBand Devices
```bash
lspci | grep -i mellanox
ibv_devinfo
ibstat
rdma link show
```

### Step 2: Check Link Counters & Physical Errors
```bash
perfquery
ethtool -S <interface_name> | grep -iE 'err|drop|pause|pfc|ecn'
```

### Step 3: Verify GPU-to-NIC Affinity & `nvidia-peermem`
```bash
nvidia-smi topo -m
lsmod | grep -E 'nvidia_peermem|mlx5_core|ib_uverbs'
```

### Step 4: RDMA Bandwidth & Latency Baseline (Two-Node Test)
```bash
# On Server Node:
ib_write_bw -d mlx5_0 --report_gbits

# On Client Node:
ib_write_bw -d mlx5_0 <server_ip> --report_gbits
```

---

## 4. Expected Results

- RDMA ports report `State: Active` and `Physical state: LinkUp` at expected link width/rate (e.g., 200G / 400G).
- Zero symbol errors, link downs, or excessive PFC pause frames.
- `nvidia-smi topo -m` shows optimal PCIe switch (`PIX`/`PXB`) affinity between each GPU and its local NIC.
- `ib_write_bw` achieves near line-rate throughput.

---

## 5. Actual Results

> *Pending execution. Record actual RDMA device outputs, link speeds, and benchmark metrics here once the lab is run.*

---

## 6. Troubleshooting Notes

- Record any MTU mismatches, missing `nvidia-peermem` module, Subnet Manager issues, or RoCEv2 ECN/PFC tuning findings.
