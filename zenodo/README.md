# Zenodo / OSF Trajectory Deposition Guide

This directory contains everything needed to deposit the raw GROMACS coarse-grained MD trajectories on **Zenodo** (or **OSF**) as the companion dataset to this GitHub repository.

## Why Separate Trajectories from GitHub?
- Raw GROMACS trajectories in Google Drive originally totaled **74.26 GB**.
- Removing obsolete fragments (`xtc_parts_old/`, `old_200bar_nm/`, GROMACS `#*#` backups, `.lock` files, and duplicated `toppar/` folders) eliminates **47.51 GB** of redundant data.
- The resulting curated dataset is **26.75 GB** across **1,296 files**, which fits cleanly inside a single **Zenodo** record (50 GB limit per deposit).

## Contents of This Folder
- `zenodo_manifest.csv` — Complete file-by-file inventory (archive name, condition, replicate, relative path, file size, and original Google Drive file ID).
- `zenodo_metadata.json` — FAIR-compliant Zenodo deposit metadata template (update `affiliation`, ORCID, and related publication DOI before publishing).
- `prepare_zenodo_archive.sh` — Reproducible shell script that bundles the curated trajectories into five `.tar.gz` archives and computes `SHA256SUMS.txt`.

## Step-by-Step Deposition Workflow
1. Mount or sync your Google Drive folder (`CNGC5_CG/`) locally (or in Google Colab / HPC).
2. Run the packaging script:
   ```bash
   chmod +x zenodo/prepare_zenodo_archive.sh
   ./zenodo/prepare_zenodo_archive.sh /path/to/CNGC5_CG ./zenodo/archives
   ```
3. Upload the five `.tar.gz` files plus `SHA256SUMS.txt` and `zenodo_manifest.csv` to a new Zenodo deposit using the metadata in `zenodo_metadata.json`.
4. Reserve or publish the Zenodo DOI, then replace `10.5281/zenodo.25756842` in `README.md`, `CITATION.cff`, and `DATA_AVAILABILITY.md`.
