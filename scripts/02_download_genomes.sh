#!/bin/bash
# =============================================================================
# Step 2: Download E. coli Genomes from NCBI
# =============================================================================
# Downloads 5 E. coli genome assemblies from NCBI using the datasets CLI.
#
# Genomes:
#   GCF_000005845.2 - E. coli K-12 MG1655 (reference)
#   GCF_000026345.1 - E. coli O157:H7 str. Sakai
#   GCF_000026265.1 - E. coli O127:H6 str. E2348/69 (EPEC)
#   GCF_003697165.2 - E. coli ST131
#   GCF_002949675.1 - E. coli clinical isolate
# =============================================================================

set -euo pipefail

WORKDIR=$(pwd)

# --- Install NCBI datasets CLI (if not already available) ---
if ! command -v datasets &> /dev/null; then
    curl -o datasets 'https://ftp.ncbi.nlm.nih.gov/pub/datasets/command-line/LATEST/linux-amd64/datasets'
    chmod +x datasets
    sudo mv datasets /usr/local/bin/
fi

# --- Download genomes ---
datasets download genome accession \
    GCF_000005845.2 \
    GCF_000026345.1 \
    GCF_000026265.1 \
    GCF_003697165.2 \
    GCF_002949675.1 \
    --include genome \
    --filename ecoli_5.zip

# --- Extract ---
unzip ecoli_5.zip -d ecoli_5

echo "Download complete. Genomes are in ecoli_5/ncbi_dataset/data/"
echo "Each genome is in its own GCF_* subdirectory as a .fna file."

# --- Verify ---
ls ecoli_5/ncbi_dataset/data/GCF_*/*.fna
