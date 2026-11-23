#!/usr/bin/env bash
set -euo pipefail

virsh net-list --all
virsh list --all
