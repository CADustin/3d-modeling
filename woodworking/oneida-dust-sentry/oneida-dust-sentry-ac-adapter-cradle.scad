// Oneida Dust Sentry AC adapter cradle
// Units: millimeters
// Measure the adapter body before setting the adapter dimensions. Slide the
// adapter in from the top and route wires through the open bottom.

/* [Adapter] */
// Width of the adapter body from side to side.
adapterWidth = 50; // [10:0.5:200]

// Height of the adapter body from top to bottom.
adapterHeight = 65; // [10:0.5:300]

// Depth of the adapter body, from the drum-facing side to the outer side.
adapterThickness = 27; // [5:0.5:100]

// Extra clearance around the adapter width, height, and depth.
fitClearance = 1; // [0:0.1:5]

/* [Cradle] */
// Thickness of the left and right side walls.
wallThickness = 3; // [1:0.1:10]

// Width of the retaining lip across the top of each side wall.
frontLipWidth = 8; // [1:0.5:30]

// Width of the support under each side of the adapter.
bottomSupportWidth = 10; // [1:0.5:30]

// Thickness of the plate behind the adapter.
backThickness = 5; // [1:0.1:20]

/* [Magnets] */
// Diameter of each magnet and its circular pocket.
magnetDiameter = 20; // [3:0.1:50]

// Thickness of each magnet.
magnetThickness = 3; // [1:0.1:20]

// Radial clearance between each magnet and its pocket.
magnetFitClearance = 0.1; // [0:0.05:2]

// Extra pocket depth behind the magnet so it may sit below the drum surface.
magnetRecess = 0.1; // [0:0.05:2]

// Material kept around the outside edge of each magnet pocket.
magnetRim = 1.5; // [0.5:0.1:10]

// Diameter of the hole used to push a magnet out of its pocket.
magnetPushHoleDiameter = 4; // [1:0.5:20]

{ }

/* [Drum] */
// Match the cradle back to the curved drum surface.
curveBack = true;
// Circumference of the drum surface.
drumPerimeter = 1180; // [600:10:2000]

/* [Render] */
// Circle and curve segment count; higher values are smoother but render more slowly.
renderQuality = 128; // [24:8:256]

$fn = renderQuality;

innerWidth = adapterWidth + fitClearance;
innerHeight = adapterHeight + fitClearance;
innerDepth = adapterThickness + fitClearance;
drumRadius = drumPerimeter / (2 * PI);
magnetPocketDepth = magnetThickness + magnetRecess;
magnetEntryAllowance = 0.4;
magnetOffsetX = innerWidth / 2 + wallThickness + magnetDiameter / 2 + magnetRim;
plateWidth = 2 * (magnetOffsetX + magnetDiameter / 2 + magnetRim);
plateHeight = innerHeight + 2 * wallThickness;

assert(adapterWidth > 0 && adapterHeight > 0 && adapterThickness > 0);
assert(fitClearance >= 0 && wallThickness > 0 && backThickness > 0);
assert(frontLipWidth > 0 && frontLipWidth < innerWidth / 2);
assert(bottomSupportWidth > 0 && bottomSupportWidth < innerWidth / 2);
assert(magnetDiameter > 0 && magnetThickness > 0 && magnetRim > 0);
assert(magnetFitClearance >= 0 && magnetRecess >= 0 && magnetPushHoleDiameter > 0);
assert(backThickness > magnetPocketDepth);
assert(!curveBack || plateWidth / 2 < drumRadius);

module magnetPocket(magnetX) {
    magnetAngle = curveBack ? asin(magnetX / drumRadius) : 0;
    magnetSurfaceZ = curveBack
        ? -drumRadius + sqrt(drumRadius * drumRadius - magnetX * magnetX)
        : 0;
    pushHoleLength = (backThickness - magnetSurfaceZ
        + magnetPushHoleDiameter / 2 * abs(sin(magnetAngle))) / cos(magnetAngle) + 1;

    translate([magnetX, 0, magnetSurfaceZ])
        rotate([0, magnetAngle, 0]) {
            translate([0, 0, -magnetEntryAllowance])
                cylinder(d = magnetDiameter + magnetFitClearance,
                    h = magnetPocketDepth + magnetEntryAllowance);
            cylinder(d = magnetPushHoleDiameter, h = pushHoleLength);
        }
}

union() {
    difference() {
        translate([-plateWidth / 2, -plateHeight / 2, curveBack ? -drumRadius : 0])
            cube([plateWidth, plateHeight, curveBack ? drumRadius + backThickness : backThickness]);

        if (curveBack)
            translate([0, 0, -drumRadius])
                rotate([90, 0, 0])
                    cylinder(r = drumRadius, h = plateHeight + 2, center = true);

        for (magnetX = [-magnetOffsetX, magnetOffsetX])
            magnetPocket(magnetX);
    }

    for (side = [-1, 1]) {
        translate([side * (innerWidth / 2 + wallThickness / 2),
            -wallThickness / 2, backThickness + innerDepth / 2])
            cube([wallThickness, innerHeight + wallThickness, innerDepth], center = true);

        translate([side * (innerWidth / 2 + (wallThickness - frontLipWidth) / 2),
            -wallThickness / 2, backThickness + innerDepth + wallThickness / 2])
            cube([frontLipWidth + wallThickness, innerHeight + wallThickness, wallThickness], center = true);

        translate([side * (innerWidth / 2 - bottomSupportWidth / 2),
            -innerHeight / 2 - wallThickness / 2, backThickness + (innerDepth + wallThickness) / 2])
            cube([bottomSupportWidth, wallThickness, innerDepth + wallThickness], center = true);
    }
}
