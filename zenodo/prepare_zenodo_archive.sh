#!/usr/bin/env bash
# ==============================================================================
# Prepare Curated Zenodo/OSF Trajectory Archives for AtCNGC5 CG-MD
# ==============================================================================
# This script packages ONLY the curated equilibration and production MD files
# (~26.75 GB total across 5 tar.gz bundles, fitting comfortably within Zenodo's
# 50 GB per-record limit) while explicitly excluding:
#   - xtc_parts_old/        (redundant pre-concatenation fragments)
#   - old_200bar_nm/        (superseded test run)
#   - toppar/ duplicates    (already versioned in system_setup/gromacs/toppar/)
#   - GROMACS backup files  (#*#) and lock files (*.lock)
#
# Usage:
#   ./prepare_zenodo_archive.sh /path/to/local/CNGC5_CG [output_dir]
# ==============================================================================

set -euo pipefail

SRC_ROOT="${1:-}"
OUT_DIR="${2:-./archives}"

if [[ -z "$SRC_ROOT" || ! -d "$SRC_ROOT" ]]; then
  echo "Usage: $0 /path/to/local/CNGC5_CG [output_dir]"
  echo "Example: $0 /content/drive/MyDrive/CNGC5_CG ./zenodo/archives"
  exit 1
fi

mkdir -p "$OUT_DIR"

COMMON_EXCLUDES=(
  --exclude='xtc_parts_old'
  --exclude='old_200bar_nm'
  --exclude='toppar'
  --exclude='#*#'
  --exclude='*.lock'
  --exclude='.DS_Store'
)

echo "[1/5] Packaging equilibration -> ${OUT_DIR}/equilibration.tar.gz"
tar -czf "${OUT_DIR}/equilibration.tar.gz" "${COMMON_EXCLUDES[@]}" \
  -C "$SRC_ROOT" "equilibrio"

for COND in V_0_0 V_2_5 V_10_0 V_30_0; do
  OUT_TAR="${OUT_DIR}/production_${COND}_mN_m.tar.gz"
  echo "Packaging ${COND} -> ${OUT_TAR}"
  tar -czf "$OUT_TAR" "${COMMON_EXCLUDES[@]}" \
    -C "${SRC_ROOT}/Produccion" "$COND"
done

echo "Generating SHA-256 checksums..."
(cd "$OUT_DIR" && sha256sum *.tar.gz > SHA256SUMS.txt)

echo "Done! Archives and SHA256SUMS.txt are ready in: ${OUT_DIR}"
ls -lh "$OUT_DIR"
