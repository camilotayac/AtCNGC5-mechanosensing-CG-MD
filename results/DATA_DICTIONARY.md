# Processed Results Data Dictionary

All time-series and summary statistical CSV files in `results/analysis/` were generated from the 12 coarse-grained Martini 2.2 production trajectories of *Arabidopsis thaliana* CNGC5 (*At*CNGC5, PDB: `9J35`) embedded in a POPC bilayer under four lateral membrane tensions:
- `V_0_0`: 0.0 mN/m (tensionless control; `ref_p = 1 bar·nm`)
- `V_2_5`: 2.5 mN/m (low physiological tension; `ref_p = 50 bar·nm`)
- `V_10_0`: 10.0 mN/m (moderate tension; `ref_p = 200 bar·nm`)
- `V_30_0`: 30.0 mN/m (high mechanosensing tension; `ref_p = 600 bar·nm`)

Each condition consists of three independent replicates (`rep_1`, `rep_2`, `rep_3`) with distinct Langevin/velocity seeds (`protocols/simulation_matrix.csv`).

## Directory Mapping (English ↔ Original Working Names)

| English Folder (`results/analysis/`) | Original Spanish Folder | Observable Description |
|---|---|---|
| `membrane_area/` | `Area_membrana` | Area per lipid (2D Voronoi tessellation via `lipyphilic`) |
| `membrane_thickness/` | `Grosor_de_membrana` | Bilayer hydrophobic/PO4–PO4 thickness (`lipyphilic`) |
| `rmsd_tm_cnbd/` | `RMSD_TM_CNBD` | Backbone (`BB`) RMSD of the transmembrane (TM) and CNBD domains |
| `rg_tm_cnbd/` | `Radio_de_giro_TM_CNBD` | Radius of gyration ($R_g$) of the TM and CNBD domains |
| `protein_lipid_contacts/` | `Contactos_Proteina_Lipido` | Protein–lipid headgroup and acyl-chain contact counts |
| `leaflet_deformation_z/` | `Deformacion_Monocapas_ZPositions` | Upper/lower leaflet $z$-position deformation around the channel (local vs. bulk) |
| `acyl_chain_tilt_z_angles/` | `Inclinacion_Colas_ZAngles` | POPC acyl-chain tilt angles relative to the bilayer normal (local vs. bulk) |
| `leaflet_interdigitation/` | `Interdigitacion_Contactos` | Inter-leaflet acyl-chain interdigitation contacts (local vs. bulk) |
| `tm_lipid_occupancy_turnover/` | `Ocupacion_Turnover_TM` | Annular lipid occupancy and residence/turnover near the TM helices |
| `lipid_order_scc/` | `Orden_Lipidico_SCC` | Coarse-grained lipid tail order parameter ($S_{CC}$, local vs. bulk) |
| `statistics/rmsd/` | `estadistica_RMSD` | Consolidated ANOVA, Dunnett, Tukey, and summary statistics for RMSD |
| `statistics/rg/` | `estadistica_Rg` | Consolidated ANOVA, Dunnett, Tukey, and summary statistics for $R_g$ |
| `statistics/membrane_thickness/` | `estadistica_grosor` | Consolidated ANOVA, Dunnett, Tukey, and summary statistics for membrane thickness |

> **Note on CSV file prefixes**: Individual CSV filenames preserve their original simulation output prefixes (e.g., `grosor_V_0_0_rep_1.csv`, `area_V_10_0_rep_2.csv`) so downstream scripts remain traceable to the original Drive archives.
