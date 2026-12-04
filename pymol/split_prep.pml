load prep/3PTB.pdb, complex

remove solvent
remove resn CA
remove hydro

select lig, resn BEN
save prep/ligand_BEN.pdb, lig

select rec, polymer and not resn BEN
save prep/receptor_3PTB.pdb, rec
