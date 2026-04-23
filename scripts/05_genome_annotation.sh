#!/bin/bash
# =============================================================================
# Step 5: Genome Annotation with Prokka
# =============================================================================
# Annotates each E. coli genome using Prokka to produce GFF3, GenBank,
# protein FASTA, and other annotation files.
#
# Requires: conda environment "prokka_env"
# =============================================================================

set -euo pipefail

DATA_DIR="${1:-.}"  # Pass genome data directory as argument, or use current dir

# --- Activate Prokka environment ---
eval "$(conda shell.bash hook)"
conda activate prokka_env

prokka --version

# --- Create output directory ---
mkdir -p "${DATA_DIR}/prokka_results"

# --- Annotate each genome ---
for acc in GCF_000005845.2 GCF_000026265.1 GCF_000026345.1 GCF_002949675.1 GCF_003697165.2; do
    echo "=== Processing $acc ==="

    fna=$(find "${DATA_DIR}/${acc}" -name "*genomic.fna" | head -n 1)

    if [ -z "$fna" ]; then
        echo "WARNING: No FASTA found for $acc, skipping."
        continue
    fi

    echo "Using: $fna"

    prokka \
        --outdir "${DATA_DIR}/prokka_results/${acc}" \
        --prefix "${acc}" \
        --genus Escherichia \
        --species coli \
        --kingdom Bacteria \
        --cpus 2 \
        --force \
        "$fna"
done

# --- Verify GFF files contain embedded FASTA (required by Panaroo) ---
echo ""
echo "Verifying GFF files have embedded FASTA sections..."
for gff in ${DATA_DIR}/prokka_results/*/*.gff; do
    count=$(grep -c "##FASTA" "$gff")
    echo "$(basename $gff) : $count FASTA section(s)"
done

# --- Check CDS counts ---
echo ""
echo "CDS counts per genome:"
grep -c "CDS" ${DATA_DIR}/prokka_results/*/*.gff

conda deactivate

echo ""
echo "Annotation complete. Results in ${DATA_DIR}/prokka_results/"
