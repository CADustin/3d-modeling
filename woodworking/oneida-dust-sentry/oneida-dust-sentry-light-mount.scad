/* [Plate] */
// Overall plate width, in millimeters.
plateWidth = 110;

// Overall plate height, in millimeters.
plateHeight = 85;

// Thickness of the plate, in millimeters.
plateThickness = 2.5;

// Length of each diagonal corner cut, in millimeters.
cornerSideLength = 25;

/* [Mounting Holes] */
// Diameter of each mounting hole, in millimeters.
mountingHoleDiameter = 2;

// Center-to-center spacing of the mounting holes, in millimeters.
mountingHoleSpacing = 95;

/* [Magnets] */
// Diameter of each magnet pocket and magnet, in millimeters.
magnetDiameter = 19.5;

// Thickness of each magnet, in millimeters.
magnetThickness = 2.8;

// Radial clearance between the magnet and pocket, in millimeters.
magnetFitClearance = 0.1;

// Extra pocket depth behind the magnet, in millimeters.
magnetRecess = 0.1;

// Horizontal distance from center to each magnet, in millimeters.
magnetOffsetX = 30;

// Vertical distance from center to each magnet, in millimeters.
magnetOffsetY = 25;

// Diameter of the hole used to push out each magnet, in millimeters.
magnetPushHoleDiameter = 4;

{} 

/* [Drum] */
// Circumference of the drum surface, in millimeters.
drumPerimeter = 1180;

/* [Render] */
// Circle and curve segment count; higher values are smoother but render more slowly.
renderQuality = 128;

$fn = renderQuality;

drumRadius = drumPerimeter / (2 * PI);
magnetPocketDepth = magnetThickness + magnetRecess;
magnetEntryAllowance = 0.4;
magnetPositions = [
    [-magnetOffsetX, -magnetOffsetY],
    [magnetOffsetX, magnetOffsetY],
    [-magnetOffsetX, magnetOffsetY],
    [magnetOffsetX, -magnetOffsetY]
];
cornerOffset = cornerSideLength / sqrt(2);
platePoints = [
    [-plateWidth / 2 + cornerOffset, -plateHeight / 2],
    [ plateWidth / 2 - cornerOffset, -plateHeight / 2],
    [ plateWidth / 2, -plateHeight / 2 + cornerOffset],
    [ plateWidth / 2,  plateHeight / 2 - cornerOffset],
    [ plateWidth / 2 - cornerOffset,  plateHeight / 2],
    [-plateWidth / 2 + cornerOffset,  plateHeight / 2],
    [-plateWidth / 2,  plateHeight / 2 - cornerOffset],
    [-plateWidth / 2, -plateHeight / 2 + cornerOffset]
];

module magnetPocket(magnetX, magnetY) {
    magnetAngle = asin(magnetX / drumRadius);
    magnetSurfaceZ = -drumRadius + sqrt(drumRadius * drumRadius - magnetX * magnetX);
    pushHoleLength = (plateThickness - magnetSurfaceZ
        + magnetPushHoleDiameter / 2 * abs(sin(magnetAngle))) / cos(magnetAngle) + 1;

    translate([magnetX, magnetY, magnetSurfaceZ])
        rotate([0, magnetAngle, 0]) {
            translate([0, 0, -magnetEntryAllowance])
                cylinder(
                    d = magnetDiameter + magnetFitClearance,
                    h = magnetPocketDepth + magnetEntryAllowance
                );
            cylinder(d = magnetPushHoleDiameter, h = pushHoleLength);
        }
}

translate([0, 0, plateThickness])
rotate([180, 0, 0])
difference() {
    translate([0, 0, -drumRadius])
        linear_extrude(height = drumRadius + plateThickness)
            difference() {
                polygon(points = platePoints);

                for (holeX = [-mountingHoleSpacing / 2, mountingHoleSpacing / 2])
                    translate([holeX, 0])
                        circle(d = mountingHoleDiameter);
            }

    translate([0, 0, -drumRadius])
        rotate([90, 0, 0])
            cylinder(r = drumRadius, h = plateHeight + 2, center = true);

    for (magnetPosition = magnetPositions)
        magnetPocket(magnetPosition[0], magnetPosition[1]);
}
