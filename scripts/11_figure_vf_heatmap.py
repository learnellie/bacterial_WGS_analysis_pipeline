#!/usr/bin/env python3
"""
Step 11: Virulence Factor Presence/Absence Heatmap
===================================================
Generates a heatmap showing the presence/absence of virulence factor
genes across all E. coli genomes.

Input:  vfdb_results.tsv (from ABRicate VFDB)
Output: figures/FigureC_Virulence_heatmap.png
"""

import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

# Load virulence results
vf = pd.read_csv("vfdb_results.tsv", sep="\t")

vf["Presence"] = 1

matrix = vf.pivot_table(
    index="#FILE",
    columns="GENE",
    values="Presence",
    fill_value=0
)

# Plot heatmap
plt.figure(figsize=(10, 5))
sns.heatmap(matrix, cmap="Greens")

plt.title("Virulence Factor Heatmap")
plt.xlabel("Virulence Genes")
plt.ylabel("Genomes")

plt.tight_layout()
plt.savefig("figures/FigureC_Virulence_heatmap.png", dpi=300)
plt.close()

print("Saved figures/FigureC_Virulence_heatmap.png")
