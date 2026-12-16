// Prototype lid bracket, shelf face on bed. 0.5 mm mounting tape below foot.
// The harness reserves the solid envelope including tape and tie slots.
cube([30,25,2]);
difference() {
    translate([0,19,1.5]) cube([30,6,10]);
    for (x = [6,24]) translate([x-1.75,18,1.9]) cube([3.5,8,1.6]);
}
