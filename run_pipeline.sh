#!/usr/bin/env bash
# Run from PPP/ folder:  bash run_pipeline.sh
set -e
echo "=== Installing dependencies ==="
pip install -r requirements.txt --quiet

echo "=== Launching notebook ==="
jupyter nbconvert \
  --to notebook \
  --execute \
  --ExecutePreprocessor.timeout=7200 \
  --ExecutePreprocessor.kernel_name=python3 \
  --inplace \
  eeg_alzheimer_pipeline_v3.ipynb
echo "=== Done. Open eeg_alzheimer_pipeline_v3.ipynb to see results ==="
