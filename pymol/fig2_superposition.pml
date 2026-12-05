load prep/receptor_3PTB.pdb, rec
load prep/ligand_BEN.pdb, crystal
load docking/top_pose.pdb, pred
bg_color white
set ray_opaque_background, on
color grey80, rec
set cartoon_transparency, 0.6, rec

color cyan, crystal
color magenta, pred

ray 2400, 1800
png figures/fig2_superposition.png
