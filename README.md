# Bacterial Whole-Genome Sequencing (WGS) Analysis Pipeline

A reproducible pipeline for comparative genomic analysis of *Escherichia coli* strains, covering genome download, annotation, pan-genome analysis, antimicrobial resistance (AMR) detection, virulence factor screening, and visualization.

## Table of Contents

- [Overview](#overview)
- [Genomes Analyzed](#genomes-analyzed)
- [Pipeline Steps](#pipeline-steps)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [Output](#output)
- [License](#license)

## Overview

This pipeline performs a comparative analysis of 5 *E. coli* genome assemblies downloaded from NCBI. It includes:

- Average Nucleotide Identity (ANI) for species-level confirmation
- Genome annotation with Prokka
- Pan-genome analysis with Panaroo
- AMR gene detection using ABRicate (CARD database)
- Virulence factor detection using ABRicate (VFDB database)
- Visualization: PCA, heatmaps, bar plots, scatter plots, and dendrogram-based clustering

## Genomes Analyzed

| Accession | Strain | Description |
|-----------|--------|-------------|
| GCF_000005845.2 | K-12 MG1655 | Reference laboratory strain |
| GCF_000026345.1 | O157:H7 Sakai | Enterohemorrhagic (EHEC) |
| GCF_000026265.1 | O127:H6 E2348/69 | Enteropathogenic (EPEC) |
| GCF_003697165.2 | ST131 | Extraintestinal pathogenic |
| GCF_002949675.1 | Clinical isolate | Clinical isolate |

## Pipeline Steps

The pipeline is organized as numbered scripts in the `scripts/` directory:

### Shell Scripts (Bioinformatics)

| Script | Description |
|--------|-------------|
| `01_setup_environment.sh` | Install Miniconda, create conda environments, install tools |
| `02_download_genomes.sh` | Download genomes from NCBI using datasets CLI |
| `03_genome_statistics.sh` | Assembly statistics with SeqKit |
| `04_ani_analysis.sh` | Pairwise ANI with FastANI and whole-genome alignment with MUMmer |
| `05_genome_annotation.sh` | Genome annotation with Prokka |
| `06_pangenome_analysis.sh` | Pan-genome analysis with Panaroo |
| `07_amr_detection.sh` | AMR gene detection with ABRicate (CARD) |
| `08_virulence_detection.sh` | Virulence factor detection with ABRicate (VFDB) |

### Python Scripts (Visualization)

| Script | Output Figure | Description |
|--------|---------------|-------------|
| `09_figure_pca.py` | `FigureA_PCA.png` | PCA of combined AMR + virulence profiles |
| `10_figure_amr_heatmap.py` | `FigureB_AMR_heatmap.png` | AMR gene presence/absence heatmap |
| `11_figure_vf_heatmap.py` | `FigureC_Virulence_heatmap.png` | Virulence factor presence/absence heatmap |
| `12_figure_phylogeny.py` | `phylogeny_tree.png` | Hierarchical clustering dendrogram |
| `13_figure_amr_barplot.py` | `amr_burden.png` | AMR gene count per genome |
| `14_figure_vf_barplot.py` | `virulence_burden.png` | Virulence gene count per genome |
| `15_figure_amr_vs_virulence.py` | `amr_vs_virulence.png` | AMR vs virulence scatter plot |

## Requirements

### System

- Linux (tested on Ubuntu/WSL2)
- Miniconda or Anaconda
- Python 3.10+

### Bioinformatics Tools

- [Prokka](https://github.com/tseemann/prokka) - genome annotation
- [Panaroo](https://github.com/gtonkinhill/panaroo) - pan-genome analysis
- [ABRicate](https://github.com/tseemann/abricate) - AMR and virulence screening
- [FastANI](https://github.com/ParBLiSS/FastANI) - average nucleotide identity
- [SeqKit](https://bioinf.shenwei.me/seqkit/) - sequence statistics
- [MUMmer](https://mummer4.github.io/) - whole-genome alignment
- [NCBI datasets CLI](https://www.ncbi.nlm.nih.gov/datasets/docs/v2/download-and-install/) - genome download

### Python Packages

- pandas
- matplotlib
- seaborn
- scikit-learn
- scipy

## Installation

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/bacterial_WGS_analysis.git
cd bacterial_WGS_analysis

# Run the environment setup script
bash scripts/01_setup_environment.sh
```

## Usage

Run the scripts in order. Each script is self-contained and can be run independently once its prerequisites are met.

```bash
# Step 1: Set up environments (one-time)
bash scripts/01_setup_environment.sh

# Step 2: Download genomes
bash scripts/02_download_genomes.sh

# Step 3: Assembly statistics
bash scripts/03_genome_statistics.sh

# Step 4: ANI analysis
bash scripts/04_ani_analysis.sh

# Step 5: Annotate genomes
bash scripts/05_genome_annotation.sh

# Step 6: Pan-genome analysis
bash scripts/06_pangenome_analysis.sh

# Step 7: AMR detection
bash scripts/07_amr_detection.sh

# Step 8: Virulence detection
bash scripts/08_virulence_detection.sh

# Steps 9-15: Generate figures (run from the directory containing ABRicate output)
mkdir -p figures
python scripts/09_figure_pca.py
python scripts/10_figure_amr_heatmap.py
python scripts/11_figure_vf_heatmap.py
python scripts/12_figure_phylogeny.py
python scripts/13_figure_amr_barplot.py
python scripts/14_figure_vf_barplot.py
python scripts/15_figure_amr_vs_virulence.py
```

## Output

### Key Output Files

- `prokka_results/` - Annotated genomes (GFF, GenBank, protein FASTA)
- `panaroo_output/` - Pan-genome results (gene presence/absence matrix)
- `amr_card_results.tsv` - Full AMR gene hits
- `vfdb_results.tsv` - Full virulence factor hits
- `figures/` - All generated figures (PNG, 300 DPI)

### Figures

| Figure | Description |
|--------|-------------|
| FigureA_PCA.png | Principal component analysis of genome resistance/virulence profiles |
| FigureB_AMR_heatmap.png | Heatmap of AMR gene presence/absence across genomes |
| FigureC_Virulence_heatmap.png | Heatmap of virulence factor presence/absence across genomes |
| phylogeny_tree.png | Dendrogram showing genome clustering based on gene content |
| amr_burden.png | Bar chart of total AMR genes per genome |
| virulence_burden.png | Bar chart of total virulence genes per genome |
| amr_vs_virulence.png | Scatter plot comparing AMR and virulence gene counts |

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
