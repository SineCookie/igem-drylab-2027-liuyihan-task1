load prep/ligand_BEN.pdb, crystal
load docking/top_pose.pdb, pred

print("Crystal heavy atoms:", cmd.count_atoms("crystal and not hydro"))
print("Predicted heavy atoms:", cmd.count_atoms("pred and not hydro"))
print("RMSD (no superposition):", cmd.rms_cur("crystal and not hydro", "pred and not hydro"))
