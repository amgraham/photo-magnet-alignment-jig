// Parametric Photo Magnet Alignment Jig
$fn = 40;

chamfer = 1.0; // 1.0 mm gives a nice 45-degree lead-in funnel

// --- Measure your largest magnet layer and adjust ---
layer_w = 50.2;      // Width in mm (50.8 = 2 in, 63.5 = 2.5 in)
layer_h = 50.2;      // Height in mm (50.8 = 2 in, 88.9 = 3.5 in)
clearance = 0.35;    // Total wiggle room so sticky layers don't snag

// --- Jig geometry ---
wall_thick = 3.0;
base_thick = 2.0;
pocket_depth = 6.5;  // Taller than total stacked layer thickness
notch_r = 10.0;      // Side finger cutouts for pinching layers

inner_w = layer_w + clearance;
inner_h = layer_h + clearance;
outer_w = inner_w + (wall_thick * 2);
outer_h = inner_h + (wall_thick * 2);
total_z = base_thick + pocket_depth;

difference() {
    // Outer block
    cube([outer_w, outer_h, total_z], center = true);

    hull() {
        // Bottom of the chamfer (matches pocket opening)
        translate([0, 0, total_z / 2 - chamfer])
            cube([inner_w, inner_h, 0.01], center = true);

        // Top of the chamfer (flares outward by `chamfer` on all 4 sides)
        translate([0, 0, total_z / 2 + 0.01])
            cube([inner_w + chamfer * 2, inner_h + chamfer * 2, 0.01], center = true);
    }

    // Main alignment pocket
    translate([0, 0, base_thick / 2 + 0.01])
        cube([inner_w, inner_h, pocket_depth], center = true);

    // Bottom push-out hole
    cylinder(h = total_z + 2, r = min(inner_w, inner_h) * 0.28, center = true);

    // Left/right finger notches for lowering sticky layers flat
    for (x_side = [-1, 1]) {
        translate([x_side * (outer_w / 2), 0, base_thick / 2])
            cylinder(h = pocket_depth + 1, r = notch_r, center = true);
    }
}
