#!/usr/bin/env python3
"""
Step 15: AMR vs Virulence Scatter Plot
=======================================
Generates a scatter plot comparing the AMR gene count vs virulence gene
count for each genome, to identify strains with high pathogenic potential.

Input:  amr_card_results.tsv, vfdb_results.tsv (from ABRicate)
Output: figures/amr_vs_virulence.png
"""

import pandas as pd
import matplotlib.pyplot as plt

# Count AMR genes per genome
amr = pd.read_csv("amr_card_results.tsv", sep="\t")
amr_counts = amr.groupby("#FILE").size().reset_index(name="AMR")

# Count VF genes per genome
vf = pd.read_csv("vfdb_results.tsv", sep="\t")
vf_counts = vf.groupby("#FILE").size().reset_index(name="Virulence")

# Merge
df = pd.merge(amr_counts, vf_counts, on="#FILE", how="outer").fillna(0)
df.rename(columns={"#FILE": "Genome"}, inplace=True)

# Plot
plt.figure(figsize=(6, 5))
plt.scatter(df["AMR"], df["Virulence"], s=100)

for i, row in df.iterrows():
    plt.text(row["AMR"], row["Virulence"], row["Genome"], fontsize=8)

plt.xlabel("AMR gene count")
plt.ylabel("Virulence gene count")
plt.title("AMR vs Virulence profile")

plt.tight_layout()
plt.savefig("figures/amr_vs_virulence.png", dpi=300)
plt.close()

print("Saved figures/amr_vs_virulence.png")
