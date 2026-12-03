reinitialize
load receptor_chainA.pdb, receptor
load E20_crystal_chainA.pdb, ligand
hide everything
show cartoon, receptor
color gray85, receptor
set cartoon_transparency, 0.28
select pocket, byres (receptor within 3.8 of ligand)
hide cartoon, receptor
show sticks, pocket
color slate, pocket
show sticks, ligand
color tv_orange, ligand
set stick_radius, 0.18
label (receptor and resi 295 and name CA), "Phe295"
label (receptor and resi 72 and name CA), "Tyr72"
label (receptor and resi 86 and name CA), "Trp86"
set label_position, [0, 4, 1], (receptor and resi 295 and name CA)
set label_position, [5, -7, 0], (receptor and resi 86 and name CA)
set label_color, black
set label_size, 11
set label_outline_color, white
distance hbonds, (ligand and elem N+O), (receptor and elem N+O), 3.6, 2
set dash_color, teal
set dash_width, 3
set dash_gap, 0.35
bg_color white
set ray_opaque_background, on
set antialias, 2
set ray_shadows, off
set orthoscopic, on
zoom (ligand or pocket), 4
png figures/03_pocket.png, 2400, 1800, ray=1
quit
