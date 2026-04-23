#!/usr/bin/env python3
"""
Step 12: Phylogenetic Clustering Dendrogram
============================================
Builds a distance-based dendrogram from the combined AMR + virulence
gene presence/absence matrix using hierarchical clustering.

Input:  amr_card_results.tsv, vfdb_results.tsv (from ABRicate)
Output: figures/phylogeny_tree.png
"""

import pandas as pd
import matplotlib.pyplot as plt
from scipy.cluster.hierarchy import linkage, dendrogram

# Load AMR + VF matrices
amr = pd.read_csv("amr_card_results.tsv", sep="\t")
amr["GENE"] = "AMR_" + amr["GENE"].astype(str)
amr["Presence"] = 1
amr_m = amr.pivot_table(index="#FILE", columns="GENE", values="Presence", fill_value=0)

vf = pd.read_csv("vfdb_results.tsv", sep="\t")
vf["GENE"] = "VF_" + vf["GENE"].astype(str)
vf["Presence"] = 1
vf_m = vf.pivot_table(index="#FILE", columns="GENE", values="Presence", fill_value=0)

# Combine
X = pd.concat([amr_m, vf_m], axis=1).fillna(0)

# Hierarchical clustering
Z = linkage(X, method="average", metric="euclidean")

# Plot dendrogram
plt.figure(figsize=(8, 5))
dendrogram(Z, labels=X.index, leaf_rotation=45)

plt.title("Phylogeny (AMR + Virulence profiles)")
plt.tight_layout()
plt.savefig("figures/phylogeny_tree.png", dpi=300)
plt.close()

print("Saved figures/phylogeny_tree.png")
