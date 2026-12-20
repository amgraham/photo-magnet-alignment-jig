# Parametric Photo Magnet Alignment Jig

An OpenSCAD alignment jig for assembling peel-and-stick photo magnet kits cleanly without crooked layers.

![Magnet jig in use](photo.jpg)

## Default Dimensions
- **Layer size:** 50.2 mm × 50.2 mm
- **Total clearance:** 0.35 mm
- **Pocket depth:** 7.0 mm (taller walls for better vertical guidance)
- **Top inner chamfer:** 1.0 mm (45° lead-in funnel)

## Customization
Open `jig.scad` in OpenSCAD and adjust the parameters at the top of the file (or use the Customizer panel). Measure your largest magnet/photo layer with calipers before exporting.

## Printing Notes
- Prints flat with **no supports**.
- **0.2 mm layer height**, 3 walls, 15% infill.
- Place the **Z-seam on an outer corner** so internal walls stay smooth.

## License
MIT
