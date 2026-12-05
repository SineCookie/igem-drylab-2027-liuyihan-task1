# iGEM Dry Lab 2027 - Task 1: Molecular Docking

## Environment
For the specific device used in this assessment, all computations were performed on a standard Ubuntu laptop without a GPU.
- **OS**: Ubuntu 26.04.1 LTS
- **PyMOL**: 3.1.0
- **Open Babel**: 3.1.1
- **AutoDock Vina**: 1.2.7

## Reproduction Instructions

1. **Structure Preparation**:
   Downloaded the PDB structure `3PTB` from RCSB PDB. Used PyMOL to remove water molecules and calcium ions, then split the complex into receptor (`receptor_3PTB.pdb`) and ligand (`ligand_BEN.pdb`).
   Run: `pymol pymol/split_prep.pml`

2. **Format Conversion**:
   Converted the receptor and ligand into Vina-compatible PDBQT format using Open Babel.
   - Receptor: `obabel prep/receptor_3PTB.pdb -O prep/receptor_3PTB.pdbqt -xr`
   - Ligand: `obabel prep/ligand_BEN.pdb -O prep/ligand_BEN.pdbqt -h -p 7.4 --partialcharge gasteiger`

3. **Docking**:
   Calculated the geometric center of the ligand and defined a 22x22x22 Å grid box. Ran AutoDock Vina with an exhaustiveness of 32.
   Run: `vina --config docking/config.txt --out docking/vina_out.pdbqt > docking/vina_log.txt 2>&1`

4. **Extraction & RMSD**:
   Extracted the top-ranked pose and compared it with the crystal structure using PyMOL (without superposition).
   Run: `pymol pymol/rmsd.pml`

5. **Visualization**:
   Rendered three publication-quality figures using PyMOL scripts (`.pml` files in the `pymol/` directory). The camera angle for Figure 1 was captured via `get_view`, while Figures 2 and 3 were adjusted using the `zoom` command.

## Answers to Questions

**1. In three to five sentences, explain what re-docking is actually validating.**
Re-docking validates the reliability of a computational docking workflow by testing whether it can reproduce the experimentally determined binding pose of a ligand. It checks the accuracy of receptor preparation, the search space definition, and the scoring function of the docking program. A successful reproduction (RMSD < 2 Å) indicates that the workflow is reliable for that specific protein-ligand system. It does not validate the actual drug efficacy or binding affinity.

**2. What RMSD did you obtain? Based on the 2 Å convention, was the reproduction successful?**
The RMSD obtained between the Vina top-ranked pose and the crystal pose is **1.13 Å**. Based on the 2 Å convention, the reproduction was **successful**.

**3. Which step took the longest to resolve, and how did you ultimately overcome it?**
The most time-consuming step was troubleshooting the AutoDock Vina configuration and execution. Specifically, Vina 1.2.7 removed the `--log` parameter, which caused an "unrecognised option" error. I resolved this by capturing the terminal output using shell redirection (`> docking/vina_log.txt 2>&1`). Additionally, resolving path issues for PyMOL script execution required ensuring commands were run from the repository root.

## Figures and Captions

- **Figure 1**: Overview of Bovine trypsin (grey cartoon and semi-transparent surface) with the ligand Benzamidine (BEN) shown in yellow sticks, highlighting the binding pocket.
- **Figure 2**: Superposition of the experimental crystal pose (cyan) and the Vina-predicted top-ranked pose (magenta). The RMSD is 1.13 Å.
- **Figure 3**: Close-up view of the binding pocket. Surrounding key amino acid residues are shown in palegreen sticks with labels, and potential hydrogen bonds are indicated by black dashed lines.
