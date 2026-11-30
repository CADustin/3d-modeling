/* [Adapter] */
adapterWidth = 50;
adapterHeight = 65;
adapterThickness = 27;
fitClearance = 1;

/* [Cradle] */
wallThickness = 3;
frontLipWidth = 8;
bottomSupportWidth = 10;
backThickness = 5;

/* [Drum] */
curveBack = true;
drumPerimeter = 1180;

/* [Magnets] */
magnetDiameter = 20;
magnetThickness = 3;
magnetFitClearance = 0.1;
magnetRecess = 0.1;
magnetRim = 1.5;
magnetPushHoleDiameter = 4;

{ }

$fn = 128;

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
