#!/usr/bin/env python3
"""
Step 9: PCA of AMR + Virulence Profiles
========================================
Performs Principal Component Analysis on the combined AMR and virulence
gene presence/absence matrix to visualize genome similarity.

Input:  amr_card_results.tsv, vfdb_results.tsv (from ABRicate)
Output: figures/FigureA_PCA.png
"""

import pandas as pd
from sklearn.decomposition import PCA
import matplotlib.pyplot as plt

# Load AMR results
amr = pd.read_csv("amr_card_results.tsv", sep="\t")
amr["GENE"] = "AMR_" + amr["GENE"].astype(str)
amr["Presence"] = 1
amr_m = amr.pivot_table(index="#FILE", columns="GENE", values="Presence", fill_value=0)

# Load virulence results
vf = pd.read_csv("vfdb_results.tsv", sep="\t")
vf["GENE"] = "VF_" + vf["GENE"].astype(str)
vf["Presence"] = 1
vf_m = vf.pivot_table(index="#FILE", columns="GENE", values="Presence", fill_value=0)

# Combine into a single presence/absence matrix
X = pd.concat([amr_m, vf_m], axis=1).fillna(0)

# Run PCA
pca = PCA(n_components=2)
coords = pca.fit_transform(X)

# Plot
plt.figure(figsize=(6, 5))
plt.scatter(coords[:, 0], coords[:, 1], s=100)

for i, g in enumerate(X.index):
    plt.text(coords[i, 0], coords[i, 1], g, fontsize=8)

plt.xlabel("PC1")
plt.ylabel("PC2")
plt.title("PCA: AMR + Virulence profiles")

plt.tight_layout()
plt.savefig("figures/FigureA_PCA.png", dpi=300)
plt.close()

print("Saved figures/FigureA_PCA.png")
