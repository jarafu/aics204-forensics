# Firewall capture (aics204-fw)

| Direction | Label | Action | Protocol | Port | Source |
|---|---|---|---|---|---|
| Inbound | my_ip | Accept | TCP | 22 | 102.91.135.224/32 |
| Inbound | default | **Accept at capture — change to Deny** | — | — | — |
| Outbound | default | Accept | — | — | — |

The single inbound rule restricts SSH to the analyst's public IP. Port 8765 is not
present, so the status service is reachable only through the SSH local forward.

**Action required:** set *Default inbound policy* to **Deny**, save, and re-capture.
