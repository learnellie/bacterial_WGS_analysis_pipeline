#!/usr/bin/env python3
"""
Step 10: AMR Gene Presence/Absence Heatmap
===========================================
Generates a heatmap showing the presence/absence of antimicrobial resistance
genes across all E. coli genomes.

Input:  amr_card_results.tsv (from ABRicate CARD)
Output: figures/FigureB_AMR_heatmap.png
"""

import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

# Load AMR results
amr = pd.read_csv("amr_card_results.tsv", sep="\t")

amr["Presence"] = 1

matrix = amr.pivot_table(
    index="#FILE",
    columns="GENE",
    values="Presence",
    fill_value=0
)

# Plot heatmap
plt.figure(figsize=(10, 5))
sns.heatmap(matrix, cmap="Reds")

plt.title("AMR Gene Heatmap")
plt.xlabel("AMR Genes")
plt.ylabel("Genomes")

plt.tight_layout()
plt.savefig("figures/FigureB_AMR_heatmap.png", dpi=300)
plt.close()

print("Saved figures/FigureB_AMR_heatmap.png")
