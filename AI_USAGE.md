# AI Usage

## AI Tool
- **AI Tool**: DeepSeek Flash (Web Chat)

## AI-Assisted Parts
- **Environment setup**: AI provided the Ubuntu `apt` package installation and verification commands for PyMOL, Open Babel, and AutoDock Vina.
- **Scripts drafting**: AI drafted the initial command templates for structure splitting (`split_prep.pml`) and figure generation scripts.
- **Docking configuration**: AI provided the Python snippet for calculating the grid center and the parameter template for `config.txt`.
- **RMSD calculation**: AI suggested using `cmd.rms_cur` for a non-superposed RMSD comparison.
- **Documentation**: AI helped structure the README, explain the biological concepts (re-docking), and draft the troubleshooting explanations.

## What I Verified and Modified
I ran all commands locally and visually inspected the generated files. I adjusted paths, parameters, and colors where necessary. All final docking scores, the RMSD value (1.13 Å), and the figures were generated from my own runs. AI did not fabricate any experimental results.

## Figure Generation and Camera Angle
- For Figure 1, I used PyMOL's `get_view` command to capture the camera angle and pasted the `set_view` matrix into the `.pml` script to ensure reproducibility.
- For Figures 2 and 3, instead of manually adjusting the camera matrix, I used the `zoom` command to focus on the target regions and generate the final views.
- All final `.pml` scripts were executed directly via `pymol` to verify they generate the output images exactly as presented.

## Troubleshooting
- AI correctly identified that `pymol -cq` producing no output is normal (silent mode).
- AI diagnosed the `--log` parameter error in Vina 1.2.7 and provided the shell redirection solution.
- AI also identified that relative paths in PyMOL scripts fail if the working directory is not set to the repository root.
