from pathlib import Path

pdb = Path("prep/ligand_BEN.pdb")
xs, ys, zs = [], [], []

for line in pdb.read_text().splitlines():
    if not line.startswith(("ATOM", "HETATM")):
        continue
    atom_name = line[12:16].strip()
    element = line[76:78].strip().upper()
    if element == "H" or (not element and atom_name.startswith("H")):
        continue
    xs.append(float(line[30:38]))
    ys.append(float(line[38:46]))
    zs.append(float(line[46:54]))

if not xs:
    raise SystemExit("No heavy atoms found")

cx = sum(xs) / len(xs)
cy = sum(ys) / len(ys)
cz = sum(zs) / len(zs)

span_x = max(xs) - min(xs)
span_y = max(ys) - min(ys)
span_z = max(zs) - min(zs)

print(f"heavy_atoms = {len(xs)}")
print(f"center_x = {cx:.3f}")
print(f"center_y = {cy:.3f}")
print(f"center_z = {cz:.3f}")
print(f"span_x = {span_x:.3f}")
print(f"span_y = {span_y:.3f}")
print(f"span_z = {span_z:.3f}")
print(f"max_span = {max(span_x, span_y, span_z):.3f}")
