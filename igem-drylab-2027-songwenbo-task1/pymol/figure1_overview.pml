reinitialize
load receptor_chainA.pdb, receptor
load E20_crystal_chainA.pdb, ligand
hide everything
show cartoon, receptor
color gray70, receptor
show sticks, ligand
color tv_orange, ligand
set stick_radius, 0.22
bg_color white
set ray_opaque_background, on
set antialias, 2
set ray_shadows, off
set orthoscopic, on
orient receptor
zoom receptor, 4
png figures/01_overview.png, 2400, 1800, ray=1
quit