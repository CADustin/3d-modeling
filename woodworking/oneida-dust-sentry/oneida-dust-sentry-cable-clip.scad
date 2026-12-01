// Oneida Dust Sentry cable clip
// Units: millimeters
// The cable clearance should include the measured cable size and the
// manufacturing tolerance needed for an easy, secure fit.

/* [Cable] */
// Width of the cable across the flat side of the clip channel, in millimeters.
cableWidth = 5; // [1:0.1:30]

// Height of the cable through the clip channel, in millimeters.
cableHeight = 3; // [1:0.1:20]

// Extra space around the cable for fit and printing tolerance, in millimeters.
cableClearance = 0.3; // [0:0.05:2]

// Width of the opening between the flexible clip arms, in millimeters.
entryWidth = 1.5; // [1:0.1:30]

/* [Clip] */
// Length of the clip along the cable, in millimeters.
clipLength = 10; // [5:0.5:100]

// Radial thickness of each flexible arm, in millimeters.
armThickness = 1.2; // [0.6:0.1:5]

// Height of the clip arms above the base, in millimeters.
springHeight = 8.5; // [3:0.5:30]

// Outward flare at the cable entry to make insertion easier, in millimeters.
entryFlare = 0.7; // [0.1:0.1:5]

// Thickness of the mounting base and roof above the magnet pocket, in millimeters.
baseThickness = 4.5; // [1:0.1:20]

/* [Magnet] */
// Diameter of the magnet and its circular pocket, in millimeters.
magnetDiameter = 6; // [3:0.1:50]

// Thickness of the magnet, in millimeters.
magnetThickness = 3; // [1:0.1:20]

// Radial clearance between the magnet and pocket, in millimeters.
magnetFitClearance = 0.2; // [0:0.05:2]

// Extra pocket depth behind the magnet so it is not exposed at the base, in millimeters.
magnetRecess = 0.1; // [0:0.05:2]

// Material around the magnet pocket, measured from the pocket edge, in millimeters.
magnetRim = 1.5; // [0.5:0.1:10]

{}

/* [Render] */
// Circle and curve segment count; higher values are smoother but render more slowly.
renderQuality = 96; // [24:8:192]

$fn = renderQuality;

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
