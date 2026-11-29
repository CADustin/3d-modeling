/* [Plate] */
plateWidth = 110;
plateHeight = 85;
plateThickness = 2;
cornerSideLength = 25;

/* [Mounting Holes] */
mountingHoleDiameter = 5;
mountingHoleSpacing = 95;

/* [Drum] */
drumPerimeter = 1180;

{ }

$fn = 128;

drumRadius = drumPerimeter / (2 * PI);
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
}
