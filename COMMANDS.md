# Commands run (AICS204-CASE01)

## Lab 1 — Linode VM
```bash
ssh root@172.105.135.225
adduser trainee
usermod -aG sudo trainee
mkdir -p /home/trainee/.ssh && cp /root/.ssh/authorized_keys /home/trainee/.ssh/
chown -R trainee:trainee /home/trainee/.ssh
chmod 700 /home/trainee/.ssh && chmod 600 /home/trainee/.ssh/authorized_keys
sudo sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config
sudo systemctl restart ssh
sudo apt update
sudo apt install -y openssh-server python3 python3-venv python3-pip ffmpeg unzip libimage-exiftool-perl
sudo systemctl enable --now ssh
sudo systemctl status ssh --no-pager
ip -br addr
sudo ufw status
scp -r ~/AICS204 trainee@172.105.135.225:~/
ssh trainee@172.105.135.225
cd ~/AICS204 && python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
python3 labtools/status_server.py
# workstation:
ssh -L 8765:127.0.0.1:8765 trainee@172.105.135.225
curl http://127.0.0.1:8765/health
```

## Lab 2 — Images
```bash
exiftool casefiles/image_reference.png casefiles/image_edited.png
exiftool casefiles/image_clean_recompressed.jpg casefiles/image_benign_adjustment.png
python3 labtools/image_triage.py --reference casefiles/image_reference.png --query casefiles/image_edited.png --output results/image
python3 labtools/image_triage.py --reference casefiles/image_reference.png --query casefiles/image_clean_recompressed.jpg --output results/recompressed_control
python3 labtools/image_triage.py --reference casefiles/image_reference.png --query casefiles/image_benign_adjustment.png --output results/contrast_control
```

## Lab 3 — Audio / video / validation
```bash
ffprobe -v error -show_streams casefiles/audio_spliced.wav
python3 labtools/audio_triage.py --reference casefiles/audio_reference.wav --query casefiles/audio_spliced.wav
ffprobe -v error -show_format -show_streams casefiles/video_reference.mp4
ffprobe -v error -show_format -show_streams casefiles/video_temporal_edit.mp4
python3 labtools/video_triage.py --reference casefiles/video_reference.mp4 --query casefiles/video_temporal_edit.mp4
ffmpeg -v error -i casefiles/video_temporal_edit.mp4 -f framemd5 - | grep -v '^#' | awk -F', ' '{print NR-1, $6}' | sort -k2 | uniq -f1 -D
python3 labtools/validation_metrics.py --threshold 0.50 --output results/validation_metrics.json
python3 labtools/validation_metrics.py --threshold 0.75 --output results/threshold075.json
python3 labtools/validation_metrics.py --threshold 0.30 --output results/threshold030.json
```

## Lab 4 — Provenance / tests
```bash
python3 labtools/provenance_check.py
sha256sum casefiles/image_reference.png
mkdir -p /tmp/tamper && cp casefiles/image_reference.png /tmp/tamper/copy.png
sha256sum /tmp/tamper/copy.png
python3 -c "from PIL import Image; p='/tmp/tamper/copy.png'; im=Image.open(p); im.putpixel((100,100),(255,0,0)); im.save(p)"
sha256sum /tmp/tamper/copy.png
sha256sum casefiles/image_reference.png
python3 -m unittest discover -s tests -v
# after tests, re-run hash_inventory, provenance and all triage commands
```
