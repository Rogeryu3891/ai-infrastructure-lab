# Lab 07 — Troubleshooting & RCA Runbooks

- **Status:** `Planned`
- **NCP-AII Domain Alignment:** Troubleshooting & Performance Optimization (12%), Cluster Testing & Validation (33%)
- **Key Topics:** DCGM, NVSM, GPU Xid Errors, ECC & Row Remapping, PCIe Degradation, NCCL Stalls, Low GPU Utilization RCA

---

## 1. Objectives

1. Build structured L3 escalation runbooks for common AI infrastructure failure modes.
2. Diagnose **GPU Xid errors** from kernel logs (`dmesg`) and correlate with hardware, driver, or application causes.
3. Inspect **ECC memory errors**, retired pages, and SRAM/DRAM row remapping status.
4. Differentiate between **compute/GPU interconnect**, **network (RDMA/NCCL)**, and **storage/data-loader** bottlenecks when GPU utilization is low.
5. Practice collecting diagnostic bundles (`nvidia-bug-report.sh`, `dcgmi`, `nvsm`).

---

## 2. Target Environment

- **Host:** Linux GPU host (cloud GPU VM or bare-metal) + PVE Slurm lab
- **Tools:** `nvidia-smi`, `dcgmi`, `dmesg`, `journalctl`, `nvidia-bug-report.sh`, `ibstat`, `perfquery`

---

## 3. Diagnostic Commands & Runbook Checklist

### Scenario A: GPU Xid Error Triage
```bash
# Search kernel ring buffer for Xid events
dmesg -T | grep -iE 'NVRM.*Xid|SXid'

# Check GPU health and reset/remapping status
nvidia-smi -q -d ECC,ROW_REMAPPER,RETIRED_PAGES
```

### Scenario B: PCIe Link Speed / Width Degradation
```bash
nvidia-smi --query-gpu=index,pci.bus_id,pcie.link.gen.current,pcie.link.gen.max,pcie.link.width.current,pcie.link.width.max --format=csv
```

### Scenario C: Thermal / Power Throttling & Clocks
```bash
nvidia-smi --query-gpu=index,temperature.gpu,power.draw,power.limit,clocks_event_reasons.active --format=csv
```

### Scenario D: Low GPU Utilization — Bottleneck Isolation
- **Check GPU compute & memory utilization:** `nvidia-smi dmon -s um -c 10`
- **Check CPU / I/O wait:** `vmstat 1 10`, `iostat -xz 1 5`
- **Check NCCL / network fabric:** `NCCL_DEBUG=INFO`, `perfquery`, `ethtool -S`

### Scenario E: Collect Support Bundle
```bash
sudo nvidia-bug-report.sh
```

---

## 4. Expected Results

- Complete, interview-ready RCA runbooks covering:
  1. Low GPU utilization despite healthy CPU and storage
  2. NCCL performance degradation (network fabric vs. GPU interconnect)
  3. Critical GPU Xid errors (e.g., Xid 31, 48, 63, 64, 79, 94, 95) and RMA/drain decision criteria
  4. Slurm node drain/resume workflow after hardware fault remediation

---

## 5. Actual Results

> *Pending execution. Record real diagnostic captures, simulated failure drills, and finalized RCA runbooks here once the lab is run.*

---

## 6. Troubleshooting Notes

- Record lessons learned, false positives, and escalation handoff criteria as each scenario is practiced.
