reinitialize
load receptor_chainA.pdb, receptor
load E20_crystal_chainA.pdb, crystal
load E20_vina_top.pdb, predicted
hide everything
show cartoon, receptor
color gray85, receptor
set cartoon_transparency, 0.20
show sticks, crystal
color marine, crystal
show sticks, predicted
color tv_orange, predicted
set stick_radius, 0.22
bg_color white
set ray_opaque_background, on
set antialias, 2
set ray_shadows, off
set orthoscopic, on
orient receptor
zoom (crystal or predicted), 12
png figures/02_overlay.png, 2400, 1800, ray=1
quit