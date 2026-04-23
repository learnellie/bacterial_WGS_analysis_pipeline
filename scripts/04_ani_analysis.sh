#!/bin/bash
# =============================================================================
# Step 4: Average Nucleotide Identity (ANI) Analysis
# =============================================================================
# Performs pairwise ANI comparisons between all genomes using FastANI
# and whole-genome alignment using MUMmer (nucmer).
#
# FastANI produces ANI values (>95% = same species).
# MUMmer produces detailed alignment coordinates.
# =============================================================================

set -euo pipefail

DATA_DIR="${1:-.}"  # Pass genome data directory as argument, or use current dir
OUTPUT_DIR="${DATA_DIR}/ani_results"

mkdir -p "${OUTPUT_DIR}"

# --- Prepare genome list for FastANI ---
# Create a text file listing paths to all genome FASTA files
find ${DATA_DIR}/GCF_* -name "*.fna" > "${OUTPUT_DIR}/genome_list.txt"

echo "Genome list:"
cat "${OUTPUT_DIR}/genome_list.txt"
echo ""

# --- Run FastANI (all-vs-all pairwise comparison) ---
echo "Running FastANI all-vs-all..."
fastANI \
    --ql "${OUTPUT_DIR}/genome_list.txt" \
    --rl "${OUTPUT_DIR}/genome_list.txt" \
    -o "${OUTPUT_DIR}/all_vs_all_ani.txt"

echo "FastANI results:"
cat "${OUTPUT_DIR}/all_vs_all_ani.txt"
echo ""

# --- Run MUMmer nucmer (pairwise whole-genome alignment) ---
echo "Running nucmer pairwise alignments..."
cd "${OUTPUT_DIR}"

GENOMES=($(find ${DATA_DIR}/GCF_* -name "*.fna"))

for ref in "${GENOMES[@]}"; do
    for qry in "${GENOMES[@]}"; do
        if [ "$ref" != "$qry" ]; then
            ref_base=$(basename "$ref" .fna)
            qry_base=$(basename "$qry" .fna)
            prefix="${ref_base}_vs_${qry_base}"
            echo "  Aligning: ${ref_base} vs ${qry_base}"
            nucmer --prefix="${prefix}" "$ref" "$qry"
        fi
    done
done

echo ""
echo "ANI analysis complete. Results in ${OUTPUT_DIR}/"
