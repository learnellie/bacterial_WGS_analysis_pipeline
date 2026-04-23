#!/usr/bin/env python3
"""
Step 14: Virulence Factor Burden Bar Plot
==========================================
Generates a bar plot showing the total number of virulence factor genes
detected per genome.

Input:  vfdb_summary.tsv (from ABRicate --summary)
Output: figures/virulence_burden.png
"""

import pandas as pd
import matplotlib.pyplot as plt

# Extract genome name and total VF count from the summary file
df = pd.read_csv("vfdb_summary.tsv", sep="\t")

# Count non-zero gene columns per genome
gene_cols = [c for c in df.columns if c not in ["#FILE", "NUM_FOUND"]]
df["VF_count"] = (df[gene_cols] != ".").sum(axis=1)
df["Genome"] = df["#FILE"]

df = df.sort_values("VF_count", ascending=False)

# Plot
plt.figure(figsize=(8, 5))
plt.bar(df["Genome"], df["VF_count"], color="darkgreen")

plt.xticks(rotation=45, ha="right")
plt.ylabel("Number of virulence genes")
plt.title("Virulence gene burden across E. coli genomes")

plt.tight_layout()
plt.savefig("figures/virulence_burden.png", dpi=300)
plt.close()

print("Saved figures/virulence_burden.png")
