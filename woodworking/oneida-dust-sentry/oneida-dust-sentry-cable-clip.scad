/* [Cable] */
cableWidth = 5;
cableHeight = 3;
cableClearance = 0.3;
entryWidth = 1.5;

/* [Clip] */
clipLength = 10;
armThickness = 1.2;
springHeight = 8.5;
entryFlare = 0.7;
baseThickness = 4.5;

/* [Magnet] */
magnetDiameter = 6;
magnetThickness = 3;
magnetFitClearance = 0.2;
magnetRecess = 0.1;
magnetRim = 1.5;

{ }

$fn = 96;

channelWidth = cableWidth + cableClearance;
channelHeight = cableHeight + cableClearance;
hookDepth = (channelWidth - entryWidth) / 2;
baseWidth = max(channelWidth + 2 * armThickness,
    magnetDiameter + magnetFitClearance + 2 * magnetRim);
magnetPocketDepth = magnetThickness + magnetRecess;

assert(cableWidth > 0 && cableHeight > 0 && cableClearance >= 0);
assert(entryWidth > 0 && entryWidth < channelWidth);
assert(clipLength > 0 && armThickness > 0 && entryFlare > 0);
assert(entryWidth / 2 + entryFlare <= channelWidth / 2);
assert(springHeight - entryFlare - 0.5 - hookDepth >= channelHeight);
assert(magnetDiameter > 0 && magnetThickness > 0);
assert(magnetFitClearance >= 0 && magnetRecess >= 0 && magnetRim > 0);
assert(clipLength >= magnetDiameter + magnetFitClearance + 2 * magnetRim);
assert(baseThickness > magnetPocketDepth);

module clipArm(side) {
    translate([0, clipLength / 2, baseThickness])
        rotate([90, 0, 0])
            linear_extrude(height = clipLength)
                scale([side, 1])
                    polygon(points = [
                        [channelWidth / 2, 0],
                        [channelWidth / 2 + armThickness, 0],
                        [channelWidth / 2 + armThickness, springHeight],
                        [entryWidth / 2 + entryFlare, springHeight],
                        [entryWidth / 2, springHeight - entryFlare],
                        [entryWidth / 2, springHeight - entryFlare - 0.5],
                        [channelWidth / 2, springHeight - entryFlare - 0.5 - hookDepth]
                    ]);
}

difference() {
    union() {
        translate([-baseWidth / 2, -clipLength / 2, 0])
            cube([baseWidth, clipLength, baseThickness]);

        for (side = [-1, 1])
            clipArm(side);
    }

    translate([0, 0, -0.1])
        cylinder(d = magnetDiameter + magnetFitClearance, h = magnetPocketDepth + 0.1);
}
