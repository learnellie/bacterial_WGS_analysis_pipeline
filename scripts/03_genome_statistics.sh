#!/bin/bash
# =============================================================================
# Step 3: Genome Assembly Statistics
# =============================================================================
# Generates basic assembly statistics (length, GC content, N50) for all
# downloaded genomes using SeqKit.
# =============================================================================

set -euo pipefail

DATA_DIR="${1:-.}"  # Pass genome data directory as argument, or use current dir

# --- Run SeqKit stats on all genome FASTA files ---
echo "Calculating assembly statistics..."
seqkit stats ${DATA_DIR}/GCF_*/*.fna

echo ""
echo "Assembly statistics complete."
