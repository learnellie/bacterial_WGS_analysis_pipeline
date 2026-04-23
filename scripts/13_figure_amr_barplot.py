#!/usr/bin/env python3
"""
Step 13: AMR Gene Burden Bar Plot
==================================
Generates a bar plot showing the total number of AMR genes detected
per genome.

Input:  amr_summary.tsv (from ABRicate --summary)
Output: figures/amr_burden.png
"""

import pandas as pd
import matplotlib.pyplot as plt

# Extract genome name and total AMR count from the summary file
# The last column of abricate --summary output contains the total count
df = pd.read_csv("amr_summary.tsv", sep="\t")

# Count non-zero gene columns per genome (excluding #FILE and NUM_FOUND)
gene_cols = [c for c in df.columns if c not in ["#FILE", "NUM_FOUND"]]
df["AMR_count"] = (df[gene_cols] != ".").sum(axis=1)
df["Genome"] = df["#FILE"]

df = df.sort_values("AMR_count", ascending=False)

# Plot
plt.figure(figsize=(8, 5))
plt.bar(df["Genome"], df["AMR_count"], color="crimson")

plt.xticks(rotation=45, ha="right")
plt.ylabel("Number of AMR genes")
plt.title("AMR burden across E. coli genomes")

plt.tight_layout()
plt.savefig("figures/amr_burden.png", dpi=300)
plt.close()

print("Saved figures/amr_burden.png")
