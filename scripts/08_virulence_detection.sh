#!/bin/bash
# =============================================================================
# Step 8: Virulence Factor Detection
# =============================================================================
# Screens genomes for virulence factor genes using ABRicate with the VFDB
# (Virulence Factor Database).
# Produces per-genome hit tables and a summary matrix.
#
# Requires: conda environment "abricate_env"
# =============================================================================

set -euo pipefail

DATA_DIR="${1:-.}"  # Pass genome data directory as argument, or use current dir
INPUT_DIR="${DATA_DIR}/panaroo_input"

# --- Activate ABRicate environment ---
eval "$(conda shell.bash hook)"
conda activate abricate_env

# --- Run ABRicate with VFDB ---
echo "Running ABRicate virulence factor detection (VFDB)..."
abricate --db vfdb ${INPUT_DIR}/*.gff > ${INPUT_DIR}/vfdb_results.tsv

echo "Virulence hits found: $(wc -l < ${INPUT_DIR}/vfdb_results.tsv) lines"

# --- Generate summary matrix ---
echo "Generating virulence summary..."
abricate --summary ${INPUT_DIR}/vfdb_results.tsv > ${INPUT_DIR}/vfdb_summary.tsv

echo ""
echo "Virulence factor detection complete."
echo "  Full results:  ${INPUT_DIR}/vfdb_results.tsv"
echo "  Summary table: ${INPUT_DIR}/vfdb_summary.tsv"

conda deactivate
