#!/bin/bash
# =============================================================================
# Step 7: Antimicrobial Resistance (AMR) Gene Detection
# =============================================================================
# Screens genomes for AMR genes using ABRicate with the CARD database.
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

abricate --version

# --- Run ABRicate with CARD database ---
echo "Running ABRicate AMR detection (CARD database)..."
abricate --db card ${INPUT_DIR}/*.gff > ${INPUT_DIR}/amr_card_results.tsv

echo "AMR hits found: $(wc -l < ${INPUT_DIR}/amr_card_results.tsv) lines"

# --- Generate summary matrix ---
echo "Generating AMR summary..."
abricate --summary ${INPUT_DIR}/amr_card_results.tsv > ${INPUT_DIR}/amr_summary.tsv

echo ""
echo "AMR detection complete."
echo "  Full results:  ${INPUT_DIR}/amr_card_results.tsv"
echo "  Summary table: ${INPUT_DIR}/amr_summary.tsv"

conda deactivate
