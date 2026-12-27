#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
source /etc/os-release
cpu=$(lscpu | awk -F: '/^Model name:/ && !seen++ {sub(/^[[:space:]]+/, "", $2); print $2}')
ram=$(awk '/^MemTotal:/ {printf "%.0f", $2 * 1024}' /proc/meminfo)
disk=$(lsblk -bdn -o TYPE,SIZE | awk '$1 == "disk" {sum += $2} END {printf "%.0f", sum}')
python3 - "$(hostname)" "$cpu" "$ram" "$disk" "$PRETTY_NAME" "$(getconf _NPROCESSORS_ONLN)" <<'PY'
import json
import sys

host, cpu, ram, disk, os_name, vcpu = sys.argv[1:]
if not cpu or int(vcpu) < 1 or min(float(ram), float(disk)) <= 0:
    sys.exit("Incomplete Linux hardware data")
print(json.dumps(dict(Hostname=host, CPU=cpu, vCPU=int(vcpu), RAM_GiB=round(float(ram) / 2**30, 2),
                      Disk_GiB=round(float(disk) / 2**30, 2), OS=os_name)))
PY
