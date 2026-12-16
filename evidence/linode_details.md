# Lab 1 — Linode VM evidence

| Item | Value |
|---|---|
| Provider | Linode Cloud Manager |
| Instance label | aics204-server |
| Public IPv4 | 172.105.135.225 |
| OS | Ubuntu 24.04.5 LTS |
| Plan | 4 GB RAM (meets 2 vCPU / 4 GB / 30 GB minimum) |
| Firewall | aics204-fw |
| Inbound rule | TCP 22 from 102.91.135.224/32 only |
| Port 8765 | Not opened in the cloud firewall; loopback only |
| SSH user | trainee (sudo), key-based |
| Tunnel | `ssh -L 8765:127.0.0.1:8765 trainee@172.105.135.225` |
| Health check | `curl http://127.0.0.1:8765/health` → `{"service":"ICDFA AICS-204 Forensic Lab","mode":"isolated training","status":"ready",...}` |

## Deviation from the manual

The manual assumes a local hypervisor VM on an isolated NAT/host-only network. The
student workstation does not support a hypervisor, so a Linode Ubuntu 24.04 LTS VM was
used instead. Isolation is provided by the Linode Cloud Firewall (SSH restricted to the
analyst's public IP, all other inbound denied) and by binding the status service to
127.0.0.1 only. This deviation is disclosed in report §2.

## Screenshots

Student-supplied captures are in `evidence/screenshots/`. They include the Linode
firewall page and terminal sessions. Re-capture after fixing the default inbound policy
to **Deny** (see `FINAL_ACTIONS.md`).
