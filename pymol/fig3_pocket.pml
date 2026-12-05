load prep/receptor_3PTB.pdb, receptor_3PTB
load prep/ligand_BEN.pdb, ligand_BEN

bg_color white
hide everything
show cartoon, receptor_3PTB
color grey80, receptor_3PTB
set cartoon_transparency, 0.5

select pocket, byres (receptor_3PTB within 4.0 of ligand_BEN)
show sticks, pocket
color palegreen, pocket

show sticks, ligand_BEN
color yellow, ligand_BEN

label pocket and name CA, resn + resi
set label_size, 24
set label_color, black
set label_outline_color, white

distance hbonds, ligand_BEN, pocket, 3.5, mode=2
color black, hbonds
show dashes, hbonds

zoom ligand_BEN, 6
ray 2400, 1800
png figures/fig3_pocket.png
