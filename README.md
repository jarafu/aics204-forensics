# ICDFA AICS-204 - Ubuntu Server Deepfake Forensics Laboratory

Start with the included Student Training Manual (PDF), not with these scripts.

## Safe lab scope
All bundled media are clearly marked, synthetic examples created specifically for forensics practice. They do not depict real people, cloned voices or production deepfake classifiers. Use only approved media and obtain consent for any separately provided case material.

## Deployment overview
1. Build an Ubuntu Server 24.04 LTS virtual machine (2+ vCPU, 4GB RAM, 30GB disk) on an isolated NAT/host-only network.
2. From a separate Linux VM/workstation, SSH to the server and use `scp` to copy this ZIP (or the extracted folder) to the server.
3. On the server install `openssh-server python3 python3-venv python3-pip ffmpeg unzip libimage-exiftool-perl`. Enable the SSH daemon and use SSH keys rather than passwords wherever possible.
4. Create an isolated Python virtual environment and install `requirements.txt`.
5. Run the four lab scripts and save outputs under `results/`.
6. Start `python labtools/status_server.py` on the server and verify it from the workstation via `ssh -L 8765:127.0.0.1:8765`.

## Server commands
```bash
sudo apt update
sudo apt install -y openssh-server python3 python3-venv python3-pip ffmpeg unzip libimage-exiftool-perl
sudo systemctl enable --now ssh
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python labtools/generate_casefiles.py
python labtools/hash_inventory.py
python labtools/image_triage.py
python labtools/audio_triage.py
python labtools/video_triage.py
python labtools/provenance_check.py
python labtools/validation_metrics.py
python -m unittest discover -s tests -v
python labtools/status_server.py
```

## Workstation commands
```bash
ssh-keygen -t ed25519
ssh-copy-id trainee@SERVER_PRIVATE_IP
scp ICDFA_AICS204_Student_Lab_Package.zip trainee@SERVER_PRIVATE_IP:~/
ssh -L 8765:127.0.0.1:8765 trainee@SERVER_PRIVATE_IP
# Another workstation terminal
curl http://127.0.0.1:8765/health
```

Never expose port 8765 to the internet. The server binds to loopback only. Do not open unnecessary network ports. Do not place credentials, personal data or unconsented media in a public GitHub repository.
