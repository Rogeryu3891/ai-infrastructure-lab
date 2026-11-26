#!/usr/bin/env bash
# check-gpu.sh — Quick baseline health check for NVIDIA GPU, CUDA, DCGM, Docker, and RDMA/InfiniBand.

set -u

section() {
    printf "\n====================================================================\n"
    printf "  %s\n" "$1"
    printf "====================================================================\n"
}

has_cmd() {
    command -v "$1" >/dev/null 2>&1
}

section "System Information"
uname -a
if [ -f /etc/os-release ]; then
    grep -E '^(PRETTY_NAME|VERSION_ID)=' /etc/os-release
fi

section "GPU Summary (nvidia-smi)"
if has_cmd nvidia-smi; then
    nvidia-smi
else
    echo "[WARN] nvidia-smi not found. NVIDIA driver may not be installed."
fi

section "GPU Interconnect Topology (nvidia-smi topo -m)"
if has_cmd nvidia-smi; then
    nvidia-smi topo -m
else
    echo "[SKIP] nvidia-smi unavailable."
fi

section "GPU ECC & Error Summary"
if has_cmd nvidia-smi; then
    nvidia-smi --query-gpu=index,name,driver_version,temperature.gpu,power.draw,ecc.mode.current,ecc.errors.uncorrected.volatile.total --format=csv
else
    echo "[SKIP] nvidia-smi unavailable."
fi

section "CUDA Toolkit (nvcc)"
if has_cmd nvcc; then
    nvcc --version
else
    echo "[INFO] nvcc not found in PATH."
fi

section "DCGM Diagnostics (dcgmi)"
if has_cmd dcgmi; then
    dcgmi discovery -l
else
    echo "[INFO] dcgmi not installed."
fi

section "RDMA / InfiniBand Devices"
if has_cmd ibv_devinfo; then
    ibv_devinfo -l
else
    echo "[INFO] ibv_devinfo not installed."
fi

if has_cmd ibstat; then
    ibstat
else
    echo "[INFO] ibstat not installed."
fi

section "Docker GPU Support"
if has_cmd docker; then
    docker --version
    echo "[INFO] To verify GPU container runtime manually, run:"
    echo "       docker run --rm --gpus all ubuntu nvidia-smi"
else
    echo "[INFO] docker not installed."
fi

printf "\nHealth check completed at %s\n" "$(date -u '+%Y-%m-%dT%H:%M:%SZ')"
