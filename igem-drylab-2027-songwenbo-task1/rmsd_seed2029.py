from pathlib import Path
from math import sqrt

def read_atoms(filename):
    atoms = {}
    for line in Path(filename).read_text().splitlines():
        if line.startswith(("ATOM  ", "HETATM")):
            element = line[76:78].strip().upper()
            if element in {"H", "D"}:
                continue
            name = line[12:16].strip()
            xyz = tuple(float(line[i:i+8]) for i in (30, 38, 46))
            atoms[name] = xyz
    return atoms

crystal = read_atoms("E20_crystal_chainA.pdb")
predicted = read_atoms("E20_vina_seed2029_top.pdb")
names = sorted(crystal.keys() & predicted.keys())

if not names:
    raise ValueError("没有匹配到原子名称，请检查两个配体文件。")

sum_sq = 0.0
for name in names:
    for axis in range(3):
        difference = crystal[name][axis] - predicted[name][axis]
        sum_sq += difference ** 2

rmsd = sqrt(sum_sq / len(names))
print(f"匹配的重原子数：{len(names)}")
print(f"重原子 RMSD：{rmsd:.3f} Å")