#!/bin/bash
# =============================================================================
# Step 6: Pan-genome Analysis with Panaroo
# =============================================================================
# Runs Panaroo on Prokka GFF files to identify core and accessory genes.
#
# NOTE: Panaroo requires GFF3 files with embedded FASTA sequences
# (the ##FASTA section). If Prokka produced GFF files without this section,
# the GFF files must be prepared correctly before running Panaroo.
#
# Requires: conda environment "panaroo_env"
# =============================================================================

set -euo pipefail

DATA_DIR="${1:-.}"  # Pass genome data directory as argument, or use current dir

# --- Activate Panaroo environment ---
eval "$(conda shell.bash hook)"
conda activate panaroo_env

panaroo --version

# --- Prepare GFF input directory ---
# Copy GFF files to a clean input directory for Panaroo
mkdir -p "${DATA_DIR}/panaroo_input"

for gff in ${DATA_DIR}/prokka_results/*/*.gff; do
    cp "$gff" "${DATA_DIR}/panaroo_input/$(basename "$gff")"
done

echo "Input GFF files:"
ls "${DATA_DIR}/panaroo_input/"*.gff

# --- Run Panaroo ---
echo ""
echo "Running Panaroo pan-genome analysis..."
panaroo \
    -i ${DATA_DIR}/panaroo_input/*.gff \
    -o ${DATA_DIR}/panaroo_output \
    --clean-mode moderate \
    -t 2

echo ""
echo "Pan-genome analysis complete. Results in ${DATA_DIR}/panaroo_output/"
echo ""
echo "Key output files:"
echo "  - gene_presence_absence.csv : gene presence/absence matrix"
echo "  - summary_statistics.txt    : core/accessory gene counts"

conda deactivate
