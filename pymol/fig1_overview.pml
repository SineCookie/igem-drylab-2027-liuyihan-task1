load prep/receptor_3PTB.pdb, receptor_3PTB
load prep/ligand_BEN.pdb, ligand_BEN

bg_color white
hide everything
show cartoon, receptor_3PTB
color grey80, receptor_3PTB
show surface, receptor_3PTB
set transparency, 0.6, receptor_3PTB
show sticks, ligand_BEN
color yellow, ligand_BEN
zoom ligand_BEN, 12

ray 2400, 1800
set_view (\
     0.643683016,    0.155667633,   -0.749291539,\
     0.328433186,    0.828153372,    0.454193026,\
     0.691233099,   -0.538448930,    0.481942505,\
     0.000000000,    0.000000000,  -81.806983948,\
    -1.759110928,   14.461000443,   16.915779114,\
    64.497253418,   99.116714478,  -20.000000000 )

png figures/fig1_overview.png
