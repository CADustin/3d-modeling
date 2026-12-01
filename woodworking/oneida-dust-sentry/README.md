# Oneida Dust Sentry mounts

The light mount and AC adapter cradle default to a drum with a 1180 mm perimeter.
The light mount uses four 19.5 mm diameter, 2.8 mm thick magnets; the cradle uses
two 20 mm diameter, 3 mm thick magnets.

Magnet pockets are sized directly from `magnetDiameter` and `magnetThickness`
for a press fit without glue. Test the fit on your printer and adjust those
dimensions if necessary to account for printing tolerances.

The adapter cradle fits an approximately 50 x 65 x 27 mm adapter with 1 mm
clearance. Slide the adapter in from the top, with its wires at the bottom.
The bottom has a 10 mm support on each side and a 31 mm opening in the center,
so either side can face the wire exit. Wires centered 10 mm from the adapter's
edge may overlap the supports; check their diameter and reduce
`bottomSupportWidth` if needed. The dimensions can be adjusted in OpenSCAD.

The cradle's `curveBack` setting is enabled by default to match the drum. Disable
it for a flat back and flat-facing magnet pockets. Printing the curved version
back-down requires supports beneath the curved back. Check the slicer preview
and support the magnet pockets as needed.

The cable clip has a flat back and a pocket for one 6 mm diameter, 3 mm thick
magnet. The snap-in channel is sized for cables from
approximately 2 x 2 mm to 5 x 3 mm, with a 1.5 mm entry. It retains rather than
clamps the cable, and cables narrower than the entry can come out. Print
back-down; a brim may help with the small footprint. PETG is preferable to
brittle PLA for the flexing arms. Test the snap fit and magnetic hold with the
actual cables, and use additional clips or separate strain relief if a cable
pulls on the magnet.
