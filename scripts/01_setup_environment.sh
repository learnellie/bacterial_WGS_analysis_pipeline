#!/bin/bash
# =============================================================================
# Step 1: Environment Setup
# =============================================================================
# Install Miniconda (if not already installed), then create conda environments
# for each major tool used in this pipeline.
#
# Tools: prokka, panaroo, abricate, fastANI, seqkit, mummer
# Python packages: pandas, matplotlib, seaborn, scikit-learn, scipy
# =============================================================================

set -euo pipefail

# --- Install Miniconda (skip if already installed) ---
if ! command -v conda &> /dev/null; then
    wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh
    bash Miniconda3-latest-Linux-x86_64.sh -b
    source ~/.bashrc
fi

# --- Configure conda channels ---
conda config --add channels defaults
conda config --add channels bioconda
conda config --add channels conda-forge

# --- Create environment for genome annotation (Prokka) ---
conda create -n prokka_env -c conda-forge -c bioconda prokka -y

# --- Create environment for pan-genome analysis (Panaroo) ---
conda create -n panaroo_env -c conda-forge -c bioconda panaroo -y

# --- Create environment for AMR/virulence detection (ABRicate) ---
conda create -n abricate_env -c bioconda -c conda-forge abricate -y

# --- Install system-level tools ---
sudo apt install -y fastani seqkit mummer dos2unix

# --- Install Python visualization packages (in base or a dedicated env) ---
pip install pandas matplotlib seaborn scikit-learn scipy

echo "Environment setup complete."
echo "Available conda environments:"
conda env list
