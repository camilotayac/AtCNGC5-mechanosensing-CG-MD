# Data Availability Statement

To comply with FAIR (Findable, Accessible, Interoperable, Reusable) open-science principles and GitHub storage limits, this study uses a **hybrid GitHub + Zenodo/OSF** data deposition model:

## 1. GitHub Repository (Code, Protocols, Topologies, Processed Data & Figures)
This repository contains all lightweight, version-controlled assets required to reproduce the system assembly, GROMACS simulations, statistical analyses, and manuscript figures:
- **System setup & topologies (`system_setup/`)**: Initial cryo-EM structure of *Arabidopsis thaliana* CNGC5 (`9J35out.pdb`, PDB: `9J35`), CHARMM-GUI / `martinize.py` scripts, assembled Martini 2.2 system (`step5_charmm2gmx.pdb`), `system.top`, `index.ndx`, subunit topologies (`PROA_P.itp`–`PROD_P.itp`), and force-field parameters (`toppar/`).
- **Simulation protocols (`protocols/`)**: Energy minimization and 6-stage equilibration `.mdp` files (`step6.0`–`step6.6`), representative surface-tension production `.mdp` files (`0`, `2.5`, `10`, and `30 mN/m`), and the full 12-run simulation matrix (`simulation_matrix.csv`) with exact `ref_p` and `ld-seed` values.
- **Analysis & simulation notebooks (`notebooks/`)**: Four English-translated, output-stripped Jupyter/Colab notebooks covering minimization/equilibration, production MD, trajectory post-processing/figure generation, and consolidated statistical analysis.
- **Processed observables (`results/analysis/`)**: Time-series CSV datasets and summary statistical tables (ANOVA, Dunnett, Tukey, Kruskal–Wallis, FDR) for all global, local lipid, and protein conformational observables across the 4 tension conditions × 3 independent replicates.
- **Publication figures (`figures/`)**: Final deduplicated vector (`.pdf`) and high-resolution raster (`.png`) manuscript figures (`Figure_1_System_Hybrid` through `Figure_5_Pore_Hybrid`).

## 2. Zenodo / OSF Deposit (Raw Trajectories & Binary Checkpoints)
Raw GROMACS trajectory and run-input files (`.xtc`, `.tpr`, `.gro`, `.edr`, `.log`, `.cpt`) total **26.75 GB** after removing obsolete intermediate fragments (`xtc_parts_old/`, `old_200bar_nm/`, and GROMACS `#*#` backups, which saved **47.51 GB**). Because these binary files exceed GitHub's file-size limits, they are staged for archival deposition on **Zenodo** (within Zenodo's 50 GB per-record limit):

| Zenodo Archive | Contents | Curated Files | Size |
|---|---|---:|---:|
| `equilibration.tar.gz` | Energy minimization (`step6.0`–`6.1`) & 5-stage equilibration (`step6.2`–`6.6`) | 68 | 0.25 GB |
| `production_V_0_0_mN_m.tar.gz` | Production MD at 0.0 mN/m (`rep_1`, `rep_2`, `rep_3`) | 401 | 6.69 GB |
| `production_V_2_5_mN_m.tar.gz` | Production MD at 2.5 mN/m (`rep_1`, `rep_2`, `rep_3`) | 205 | 6.54 GB |
| `production_V_10_0_mN_m.tar.gz` | Production MD at 10.0 mN/m (`rep_1`, `rep_2`, `rep_3`) | 303 | 6.63 GB |
| `production_V_30_0_mN_m.tar.gz` | Production MD at 30.0 mN/m (`rep_1`, `rep_2`, `rep_3`) | 319 | 6.63 GB |
| **Total** | **All curated equilibration + 12 production runs** | **1,296** | **26.75 GB** |

> **DOI placeholder**: Once uploaded to Zenodo/OSF, replace `10.5281/zenodo.25756842` in `README.md`, `CITATION.cff`, and `DATA_AVAILABILITY.md` with the minted DOI.
