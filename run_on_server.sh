#!/usr/bin/env bash
# Run on the Linode VM inside ~/AICS204. Regenerates casefiles and results.
set -euo pipefail
cd "$(dirname "$0")"
python3 -m venv .venv
# shellcheck disable=SC1091
source .venv/bin/activate
pip install -r requirements.txt
python3 labtools/generate_casefiles.py
python3 labtools/hash_inventory.py
python3 labtools/provenance_check.py
python3 labtools/image_triage.py --reference casefiles/image_reference.png --query casefiles/image_edited.png --output results/image
python3 labtools/image_triage.py --reference casefiles/image_reference.png --query casefiles/image_clean_recompressed.jpg --output results/recompressed_control
python3 labtools/image_triage.py --reference casefiles/image_reference.png --query casefiles/image_benign_adjustment.png --output results/contrast_control
python3 labtools/audio_triage.py --reference casefiles/audio_reference.wav --query casefiles/audio_spliced.wav
python3 labtools/video_triage.py --reference casefiles/video_reference.mp4 --query casefiles/video_temporal_edit.mp4
python3 labtools/validation_metrics.py --threshold 0.50 --output results/validation_metrics.json
python3 labtools/validation_metrics.py --threshold 0.75 --output results/threshold075.json
python3 labtools/validation_metrics.py --threshold 0.30 --output results/threshold030.json
python3 -m unittest discover -s tests -v | tee results/test_output.txt
# tests regenerate casefiles; restore consistent results
python3 labtools/hash_inventory.py
python3 labtools/provenance_check.py
python3 labtools/image_triage.py --reference casefiles/image_reference.png --query casefiles/image_edited.png --output results/image
python3 labtools/image_triage.py --reference casefiles/image_reference.png --query casefiles/image_clean_recompressed.jpg --output results/recompressed_control
python3 labtools/image_triage.py --reference casefiles/image_reference.png --query casefiles/image_benign_adjustment.png --output results/contrast_control
python3 labtools/audio_triage.py --reference casefiles/audio_reference.wav --query casefiles/audio_spliced.wav
python3 labtools/video_triage.py --reference casefiles/video_reference.mp4 --query casefiles/video_temporal_edit.mp4
python3 labtools/validation_metrics.py --threshold 0.50 --output results/validation_metrics.json
python3 labtools/validation_metrics.py --threshold 0.75 --output results/threshold075.json
python3 labtools/validation_metrics.py --threshold 0.30 --output results/threshold030.json
sha256sum casefiles/* > results/post_test_hashes.txt
echo "Done. Results are in results/."
