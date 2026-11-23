#!/usr/bin/env bash
set -euo pipefail

for vm in gw-smxcoop vm1-dir vm2-mon vm3-web cli-lan; do
  virsh destroy "$vm" 2>/dev/null || true
  virsh undefine "$vm" --remove-all-storage 2>/dev/null || virsh undefine "$vm" 2>/dev/null || true
done
