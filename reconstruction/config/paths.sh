# ───────────────────────── reconstruction pipeline paths ─────────────────────────
# Sourced by run_pipeline.sh; the Python scripts read these via os.environ

# Root of this extracted project 
RECON_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export RECON_ROOT

# ── Modules ──
export SAM3D_DIR="$RECON_ROOT/modules/sam-3d-objects"
export FASTSAM3D_DIR="$RECON_ROOT/modules/Fast-SAM3D"
export HAWOR_DIR="$RECON_ROOT/modules/HaWoR"
export TAPNET_DIR="$RECON_ROOT/modules/tapnet"
export SAM3_PKG_DIR="$RECON_ROOT/modules/sam3"

export SCRIPTS_DIR="$RECON_ROOT/scripts"

# ── Which repo root the MoGe pointmap script imports from ──
export SAM3D_REPO_ROOT="$FASTSAM3D_DIR"         

# ── Weights (populated by setup/02_fetch_weights.sh) ──
export WEIGHTS_DIR="$RECON_ROOT/weights"
export TAPNET_CKPT="$WEIGHTS_DIR/tapnet/bootstapir_checkpoint_v2.pt"

# ── Conda env names (4 separate environments) ──
# Defaults match what `setup/01_create_envs.sh` creates. If you are reusing the
# pre-existing local envs, your sam3d env may be named differently
# (sam3 / hawor / tapnet already match) — set ENV_SAM3D accordingly.
RECONSTRUCTION_DIR="/media/ducthan/376b23a1-5a02-4960-b3ca-24b2fcef8f891/FAME/do-as-i-do/reconstruction"
export ENV_SAM3=$RECONSTRUCTION_DIR/modules/sam3/.conda_envs/sam3
export ENV_SAM3D=$RECONSTRUCTION_DIR/modules/sam-3d-objects/.conda_envs/sam3d_obj
export ENV_HAWOR=$RECONSTRUCTION_DIR/modules/HaWoR/.conda_envs/hawor
export ENV_TAPNET=$RECONSTRUCTION_DIR/modules/tapnet/.conda_envs/tapnet

# ── Host / GPU ──
export CUDA_VISIBLE_DEVICES=0
# X display used by the click-based SAM3 segmentation UI (Stage 1).
export SAM3_DISPLAY=:1
