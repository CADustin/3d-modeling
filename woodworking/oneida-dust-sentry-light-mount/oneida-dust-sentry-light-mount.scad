/* [Plate] */
plateWidth = 110;
plateHeight = 85;
plateThickness = 2.5;
cornerSideLength = 25;

/* [Mounting Holes] */
mountingHoleDiameter = 2;
mountingHoleSpacing = 95;

/* [Drum] */
drumPerimeter = 1180;

/* [Magnets] */
magnetDiameter = 20;
magnetThickness = 3;
magnetFitClearance = 0.3;
magnetRecess = 0.2;
magnetOffsetX = 30;
magnetOffsetY = 25;
magnetPushHoleDiameter = 4;

{ }

$fn = 128;

drumRadius = drumPerimeter / (2 * PI);
magnetPocketDepth = magnetThickness + magnetRecess;
magnetEntryAllowance = 0.4;
magnetPositions = [
    [-magnetOffsetX, -magnetOffsetY],
    [magnetOffsetX, magnetOffsetY]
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
