# Create dedicated conda env (Python 3.8 is what the README targets, 3.10 often works too)
conda create -y -n rvcspace python=3.8
conda activate rvcspace

# System-equivalent bits from run.sh, but via conda (cross-platform)
conda install -y -c conda-forge ffmpeg aria2

# Upgrade pip tooling (matches run.sh)
pip install --upgrade pip setuptools wheel

# Core deps from the project
pip install -r requirements.txt

# Optional but recommended: avoid CPU onnxruntime issues/SSE problems by using GPU build
pip uninstall -y onnxruntime onnxruntime-gpu || true
pip install onnxruntime-gpu

# Run the app (same as the last line of run.sh)
python app.py
