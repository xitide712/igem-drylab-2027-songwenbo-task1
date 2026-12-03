# 4EY7–E20 Redocking

This project redocks donepezil (ligand E20) into human acetylcholinesterase (PDB ID: 4EY7) with AutoDock Vina. Chain A is used as the receptor. The top-ranked pose has a Vina score of -12.18 kcal/mol and a direct heavy-atom RMSD of 0.379 Å from the crystallographic E20 pose (28 matched heavy atoms), meeting the assessment's <2 Å success convention.

## Files

- `4EY7.pdb`: original RCSB legacy PDB structure.
- `receptor_chainA.pdb` / `.pdbqt`: prepared chain A receptor.
- `E20_crystal_chainA.pdb` / `.pdbqt`: experimental chain A ligand and Vina input.
- `config.txt`: Vina search settings.
- `E20_vina_out.pdbqt`: docked poses and score table.
- `E20_vina_top.pdb`: mode 1 converted for visualization.
- `rmsd.py`: direct heavy-atom RMSD calculation.
- `pymol/`: figure rendering scripts.
- `figures/`: rendered figures and captions.

## Software

- AutoDock Vina 1.2.7
- Open Babel 3.2.1
- PyMOL Open-Source 3.1.0
- Python 3.11

## Reproduction workflow (Windows)

Run commands from this project directory in a Miniforge Prompt with the `igem4ey7` environment activated.

### 1. Prepare the receptor and reference ligand

Download the legacy PDB-format file for 4EY7 from RCSB PDB and save it as `4EY7.pdb` in this directory. Open it in PyMOL and save the chain A E20 ligand and chain A protein separately:

```text
pymol 4EY7.pdb
```

In the PyMOL command line:

```text
save E20_crystal_chainA.pdb, chain A and resn E20
save receptor_chainA.pdb, chain A and polymer.protein
quit
```

The receptor selection contains only protein polymer atoms from chain A, so E20, water, NAG, EDO, and NO3 are excluded. The ligand selection explicitly takes E20 from chain A.

### 2. Convert to PDBQT

```text
obabel receptor_chainA.pdb -O receptor_chainA.pdbqt -h -xr --partialcharge gasteiger
obabel E20_crystal_chainA.pdb -O E20_crystal_chainA.pdbqt -p 7.4 --partialcharge gasteiger
```

`-h` adds receptor hydrogens; `-xr` writes a rigid receptor. `-p 7.4` adds ligand hydrogens using the specified pH model. Gasteiger partial charges are assigned during conversion.

### 3. Define the search box and dock

The E20 geometric center calculated from the 28 crystallographic heavy atoms is X=-14.108, Y=-43.833, Z=27.670 Å. `config.txt` uses a 26 × 26 × 26 Å box, exhaustiveness 32, up to 20 modes, an energy range of 4 kcal/mol, and random seed 2027.

```text
G:\iGEMtask\vina_1.2.7_win.exe --config config.txt --out E20_vina_out.pdbqt > vina_run.txt 2>&1
```

Extract mode 1 for visualization:

```text
obabel E20_vina_out.pdbqt -O E20_vina_top.pdb -f 1 -l 1
```

### 4. Calculate RMSD

```text
python rmsd.py
```

The script matches heavy atoms by atom name and calculates their coordinate RMSD directly in the unchanged receptor coordinate frame. It excludes hydrogen atoms. The Vina score-table RMSD columns describe differences among predicted modes; they are not the RMSD against the crystal pose.

### 5. Render figures

From the project directory:

```text
pymol -cq pymol\figure1_overview.pml
pymol -cq pymol\figure2_overlay.pml
pymol -cq pymol\figure3_pocket.pml
```

The scripts render white-background, ray-traced 2400 × 1800 PNG figures.

## Results

Mode 1 scored -12.18 kcal/mol in the initial run. The direct heavy-atom RMSD to the crystallographic E20 pose is 0.379 Å across 28 matched atoms, so the redocking is successful by the assessment's convention. The score is a Vina model score, not an experimentally measured binding energy or proof of drug efficacy.

### Repeatability across random seeds

To check whether the result depended on one random search, we repeated the docking twice with the same receptor, ligand, search box, and exhaustiveness, changing only the random seed. RMSD was calculated between each run's top-ranked pose and the crystallographic E20 pose.

| Random seed | Mode 1 score (kcal/mol) | Heavy-atom RMSD (Å) | Matched heavy atoms |
|---:|---:|---:|---:|
| 2027 | -12.18 | 0.379 | 28 |
| 2028 | -12.16 | 0.374 | 28 |
| 2029 | -12.20 | 0.374 | 28 |

Across these three runs, the reported mode 1 scores span 0.04 kcal/mol and the RMSDs span 0.005 Å. The results are therefore consistent across these seeds for this particular receptor, ligand, and search setup. This is a limited repeatability check; it is not independent experimental validation.

### Figure captions

1. Overall view of human acetylcholinesterase chain A with the crystallographic E20 ligand shown in orange.
2. Overlay of the experimental E20 pose (blue) and Vina's top-ranked pose (orange), with a direct heavy-atom RMSD of 0.379 Å.
3. Close-up of the E20 binding pocket showing Tyr72, Phe295, and Trp86; the cyan dashed line marks a hydrogen-bond candidate.

## Assessment questions

### 1. What does redocking validate?

We first record the crystallographic pose of E20, then remove the ligand and use the remaining protein structure as the receptor. AutoDock Vina predicts a new binding pose for E20 in the receptor pocket. We calculate the heavy-atom RMSD between the predicted pose and the crystallographic pose to measure their difference. This tests whether the docking workflow can reproduce the known pose for the 4EY7–E20 system.

### 2. What RMSD did you obtain? Was it successful?

The direct heavy-atom RMSD was 0.379 Å for 28 matched atoms. Since this is below 2 Å, the pose reproduction was successful by the stated convention.

### 3. Which step took the longest to resolve, and how?

The most time-consuming step was refining the binding-pocket figure. I adjusted the labels and view in PyMOL so the key residues remained readable without covering E20, then rendered the final image.

