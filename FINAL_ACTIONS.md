# Final actions before uploading (2 items)

1. **Fix the Linode firewall default inbound policy.** The captured firewall page shows
   `Default inbound policy: Accept`. Change it to **Deny**, save, and re-capture the
   screenshot. Keep the single rule: TCP 22 from `102.91.135.224/32`. Do not add 8765.
2. **Run `run_on_server.sh` on the Linode VM** (or re-run the commands in `COMMANDS.md`
   there) so `results/` is produced on the server, not only on the workstation. Replace
   this package's `results/` with the server outputs and re-capture the terminal evidence.

Repository: https://github.com/jarafu/aics204-forensics
