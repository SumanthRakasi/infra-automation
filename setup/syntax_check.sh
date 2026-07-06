#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../ansible"

for f in playbooks/*.yml; do
  echo "== $f =="
  ansible-playbook "$f" -i inventory/hosts.ini --syntax-check
done
