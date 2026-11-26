# Lab 01 — GPU Architecture & Server Deployment

- **Status:** `Planned`
- **NCP-AII Domain Alignment:** Server & System Deployment (31%), Physical Layer Management (5%)
- **Key Topics:** NVIDIA GPU / HGX / DGX Architecture, CUDA Driver & Toolkit, PCIe, NVLink, NVSwitch, MIG, BMC & Firmware

---

## 1. Objectives

1. Verify NVIDIA GPU hardware detection, driver installation, and CUDA Toolkit version.
2. Inspect GPU-to-GPU and GPU-to-NIC interconnect topology (`PCIe`, `NVLink`, `NVSwitch`, NUMA affinity).
3. Monitor real-time GPU telemetry (power, temperature, clocks, ECC status).
4. Configure and verify Multi-Instance GPU (MIG) partitioning on supported hardware (A100/H100/H200).
5. Document BMC / firmware / power / thermal verification checklists for server bring-up.

---

## 2. Target Environment

- **Host:** Cloud GPU VM or bare-metal Linux node (Ubuntu 22.04/24.04 LTS)
- **GPU:** NVIDIA Data Center GPU (e.g., A100 / H100 / L40S)
- **Software:** NVIDIA Data Center Driver, CUDA Toolkit

---

## 3. Lab Steps & Commands

### Step 1: Verify PCIe Hardware & Driver Status
```bash
lspci | grep -i nvidia
nvidia-smi
nvidia-smi -q | head -n 60
```

### Step 2: Inspect Interconnect Topology & NUMA Affinity
```bash
nvidia-smi topo -m
lscpu | grep -i numa
```

### Step 3: Verify CUDA Toolkit & Live Telemetry
```bash
nvcc --version
nvidia-smi dmon -s pucvmet -c 5
```

### Step 4: Check ECC & Persistence Mode
```bash
nvidia-smi --query-gpu=index,name,persistence_mode,ecc.mode.current,ecc.errors.uncorrected.volatile.total --format=csv
```

### Step 5: Multi-Instance GPU (MIG) Partitioning (A100/H100/H200 Only)
```bash
# Enable MIG mode on GPU 0
sudo nvidia-smi -i 0 -mig 1

# List available GPU instance profiles
nvidia-smi mig -lgip

# Example: create a 1g.10gb (or hardware-appropriate) GPU instance & compute instance
# sudo nvidia-smi mig -cgi <profile_id> -C
# nvidia-smi -L
```

---

## 4. Expected Results

- `nvidia-smi` reports healthy GPU(s), expected driver version, and zero uncorrected ECC errors.
- `nvidia-smi topo -m` clearly displays PCIe / NVLink / NVSwitch connections and NUMA node affinity.
- `nvcc --version` matches the installed CUDA Toolkit version.
- On MIG-capable GPUs, MIG instances appear cleanly under `nvidia-smi -L`.

---

## 5. Actual Results

> *Pending execution. Record actual command outputs, hardware specs, and observations here once the lab is run.*

---

## 6. Troubleshooting Notes

- Record any driver/kernel header mismatches, persistence daemon issues, or MIG reset requirements encountered during execution.
