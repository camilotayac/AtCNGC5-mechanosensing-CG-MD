# *At*CNGC5 Mechanosensing — Coarse-Grained Molecular Dynamics (Martini 2.2)

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25756842.svg)](https://doi.org/10.5281/zenodo.25756842)
[![License: MIT](https://img.shields.io/badge/Code%20License-MIT-blue.svg)](LICENSE)
[![Data License: CC BY 4.0](https://img.shields.io/badge/Data%20%26%20Figures-CC%20BY%204.0-lightgrey.svg)](LICENSE)
[![Force Field: Martini 2.2](https://img.shields.io/badge/Force%20Field-Martini%202.2-green.svg)](system_setup/gromacs/toppar/)
[![Engine: GROMACS](https://img.shields.io/badge/MD%20Engine-GROMACS-orange.svg)](protocols/mdp/)

Reproducible simulation inputs, GROMACS protocols, English-translated Jupyter/Colab analysis notebooks, processed quantitative datasets, and publication figures for studying the conformational dynamics and membrane–protein mechanosensitive coupling of homotetrameric *Arabidopsis thaliana* cyclic nucleotide-gated channel 5 (*At*CNGC5, PDB: `9J35`, UniProt: `Q8RWS9`) embedded in a POPC lipid bilayer under lateral membrane tension.

> **Hybrid Data Architecture**: All code, topologies, `.mdp` parameters, processed CSV datasets, and final figures are versioned in this **GitHub** repository. Raw GROMACS trajectories (`.xtc`, `.tpr`, `.gro`, `.edr`, `.log`, `.cpt`; **26.75 GB** curated after removing 47.51 GB of obsolete fragments and backups) are staged for archival deposition on **Zenodo / OSF** (see [`DATA_AVAILABILITY.md`](DATA_AVAILABILITY.md) and [`zenodo/README.md`](zenodo/README.md)).

---

## Repository Structure

```text
AtCNGC5-mechanosensing-CG-MD/
├── README.md                                  # Project overview and quick-start guide
├── DATA_AVAILABILITY.md                       # Hybrid GitHub + Zenodo/OSF FAIR data statement
├── CITATION.cff                               # Citation metadata (GitHub / Zenodo)
├── LICENSE                                    # MIT (code) & CC BY 4.0 (data/figures)
├── environment/
│   ├── environment.yml                        # Conda/Mamba analysis environment
│   ├── pixi.toml                              # Pixi workspace definition (GROMACS / mamba)
│   └── pixi.lock
├── system_setup/
│   ├── initial_structure/
│   │   └── 9J35out.pdb                        # Cryo-EM homotetrameric AtCNGC5 (PDB: 9J35)
│   ├── charmm_gui_scripts/                    # martinize.py, charmm2cg3.0.sh, gen_gromacstop.sh
│   └── gromacs/                               # Assembled Martini 2.2 system, system.top, index.ndx,
│                                              # PROA_P..PROD_P.itp, toppar/
├── protocols/
│   ├── mdp/
│   │   ├── equilibration/                     # step6.0–6.1 minimization & step6.2–6.6 equilibration
│   │   └── production/                        # Base + 0, 2.5, 10, and 30 mN/m surface-tension MDPs
│   └── simulation_matrix.csv                  # Full 12-run matrix (ref_p, ld-seed, duration)
├── notebooks/
│   ├── 01_minimization_equilibration.ipynb    # System setup, minimization, 5-stage equilibration
│   ├── 02_production_md.ipynb                 # Production MD under lateral surface tension
│   ├── 03_trajectory_postprocessing_and_figures.ipynb  # trjcat, validation, analysis & Fig. 1–2
│   └── 04_analysis_and_statistics.ipynb       # Standalone analysis, pore HOLE2/cg2all & statistics
├── results/
│   ├── DATA_DICTIONARY.md                     # Observable definitions & folder mapping
│   └── analysis/                              # 433 processed time-series & statistical CSVs
│       ├── membrane_area/
│       ├── membrane_thickness/
│       ├── rmsd_tm_cnbd/
│       ├── rg_tm_cnbd/
│       ├── protein_lipid_contacts/
│       ├── leaflet_deformation_z/
│       ├── acyl_chain_tilt_z_angles/
│       ├── leaflet_interdigitation/
│       ├── tm_lipid_occupancy_turnover/
│       ├── lipid_order_scc/
│       └── statistics/                        # Consolidated ANOVA, Dunnett, Tukey, summary tables
├── figures/                                   # Deduplicated final manuscript figures (PDF + PNG)
│   ├── Figure_1_System_Hybrid.{pdf,png}
│   ├── Figure_2_Workflow_Methodology.{pdf,png}
│   ├── Figure_3_Global_Hybrid.{pdf,png}
│   ├── Figure_4_Local_Hybrid.{pdf,png}
│   └── Figure_5_Pore_Hybrid.{pdf,png}
└── zenodo/
    ├── README.md                              # Step-by-step Zenodo/OSF deposition instructions
    ├── zenodo_metadata.json                   # FAIR Zenodo deposit metadata
    ├── zenodo_manifest.csv                    # Curated inventory of 1,296 trajectory files (26.75 GB)
    └── prepare_zenodo_archive.sh              # Automated tarball packager + SHA-256 generator
```

---

## Simulation Design

- **Protein**: Homotetrameric *At*CNGC5 (PDB: `9J35`, UniProt: `Q8RWS9`), mapped to Martini 2.2 with an intra-subunit elastic network.
- **Membrane & Solvent**: POPC bilayer, Martini water, and neutralizing/physiological ions assembled via CHARMM-GUI Martini Maker.
- **MD Engine & Integrator**: GROMACS (`dt = 20 fs`, Verlet cutoff scheme, `rcoulomb = rvdw = 1.1 nm`, reaction-field electrostatics with `epsilon_r = 15`).
- **Thermostat & Barostat**: Velocity-rescaling (`v-rescale`, `303.15 K`, `tau_t = 1.0 ps`) and C-rescale surface-tension coupling (`Pcoupltype = surface-tension`, `tau_p = 12.0 ps`, `compressibility = 3e-4 bar^-1`).
- **Simulation Methodology & Replicate Matrix (4 tension regimes × 3 independent replicates = 12 production runs, 1000 ns each)**:

| Condition | Target Tension (mN/m) | Replicate | `ref_p` Lateral (bar·nm) | Normal Pressure (bar) | `ld-seed` | Duration (ns) | Production MDP File | Representative Protocol |
|---|---:|---:|---:|---:|---:|---:|---|---|
| `V_0_0` | 0.0 | 1 | 1 | 1.0 | `1837465` | 1000 | `step7_t0_rep1.mdp` | [`production_0mN_m.mdp`](protocols/mdp/production/production_0mN_m.mdp) |
| `V_0_0` | 0.0 | 2 | 1 | 1.0 | `90214` | 1000 | `step7_t0_rep2.mdp` | [`production_0mN_m.mdp`](protocols/mdp/production/production_0mN_m.mdp) |
| `V_0_0` | 0.0 | 3 | 1 | 1.0 | `7733120` | 1000 | `step7_t0_rep3.mdp` | [`production_0mN_m.mdp`](protocols/mdp/production/production_0mN_m.mdp) |
| `V_2_5` | 2.5 | 1 | 50 | 1.0 | `2947381` | 1000 | `step7_t2p5_rep1.mdp` | [`production_2.5mN_m.mdp`](protocols/mdp/production/production_2.5mN_m.mdp) |
| `V_2_5` | 2.5 | 2 | 50 | 1.0 | `8120976` | 1000 | `step7_t2p5_rep2.mdp` | [`production_2.5mN_m.mdp`](protocols/mdp/production/production_2.5mN_m.mdp) |
| `V_2_5` | 2.5 | 3 | 50 | 1.0 | `552718` | 1000 | `step7_t2p5_rep3.mdp` | [`production_2.5mN_m.mdp`](protocols/mdp/production/production_2.5mN_m.mdp) |
| `V_10_0` | 10.0 | 1 | 200 | 1.0 | `4869215` | 1000 | `step7_t10_rep1.mdp` | [`production_10mN_m.mdp`](protocols/mdp/production/production_10mN_m.mdp) |
| `V_10_0` | 10.0 | 2 | 200 | 1.0 | `205761` | 1000 | `step7_t10_rep2.mdp` | [`production_10mN_m.mdp`](protocols/mdp/production/production_10mN_m.mdp) |
| `V_10_0` | 10.0 | 3 | 200 | 1.0 | `9286430` | 1000 | `step7_t10_rep3.mdp` | [`production_10mN_m.mdp`](protocols/mdp/production/production_10mN_m.mdp) |
| `V_30_0` | 30.0 | 1 | 600 | 1.0 | `6194827` | 1000 | `step7_t30_rep1.mdp` | [`production_30mN_m.mdp`](protocols/mdp/production/production_30mN_m.mdp) |
| `V_30_0` | 30.0 | 2 | 600 | 1.0 | `1482903` | 1000 | `step7_t30_rep2.mdp` | [`production_30mN_m.mdp`](protocols/mdp/production/production_30mN_m.mdp) |
| `V_30_0` | 30.0 | 3 | 600 | 1.0 | `8531742` | 1000 | `step7_t30_rep3.mdp` | [`production_30mN_m.mdp`](protocols/mdp/production/production_30mN_m.mdp) |

Machine-readable CSV version: [`protocols/simulation_matrix.csv`](protocols/simulation_matrix.csv).

---

## Quick Start

### 1. Reproduce the Analysis Environment
```bash
mamba env create -f environment/environment.yml
mamba activate atcngc5-cg-md
```
Or open any notebook in `notebooks/` directly in **Google Colab** (configure `BASE_DIR` in Cell 0 to point to your local or Google Drive trajectory directory).

### 2. Run Analysis on Processed Results or Full Trajectories
- To inspect or re-plot statistical summaries without downloading raw trajectories, use the 433 CSV files in [`results/analysis/`](results/analysis/) (documented in [`results/DATA_DICTIONARY.md`](results/DATA_DICTIONARY.md)).
- To rerun trajectory-level calculations (RMSD, $R_g$, `lipyphilic` membrane thickness/area, local vs. bulk lipid remodeling, GROMOS clustering → `cg2all` backmapping → `HOLE2` pore radius, and PERMANOVA), download the curated trajectories from Zenodo (`10.5281/zenodo.25756842`) and run [`notebooks/04_analysis_and_statistics.ipynb`](notebooks/04_analysis_and_statistics.ipynb).

### 3. Prepare the Zenodo Trajectory Deposit
```bash
./zenodo/prepare_zenodo_archive.sh /path/to/CNGC5_CG ./zenodo/archives
```

---

## Citation

If you use this repository or dataset, please cite it using [`CITATION.cff`](CITATION.cff) (GitHub's **"Cite this repository"** button).
