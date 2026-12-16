// Prototype only. Coordinates [X, height above plate, Z], in mm.
// Boxes are mated envelopes, including latches. Replace with measured sizes.
// The service layer follows the roof, unlike the plate-mounted endpoints.
wire_h = base_inner_h - 9;
wall_h = pot_y - base_floor;
fuse_size = [32, 11, 12];
// ID, centre, XYZ size, colour
packages = [
    ["P1", [32, 16, 40], [28, 10, 12], "FireBrick"],
    ["P2", [49, 5.5, 51], [10, 10, 26], "FireBrick"],
    ["P3", [54, 23, 72], [6, 6, 22], "HotPink"],
    ["S1", [30, 12, 20], [24, 8, 10], "DarkOrange"],
    ["S2", [57, 5, 76.5], [8, 8, 24], "DarkOrange"],
    ["S3", [-8, wire_h, 81], [25, 8, 12], "DarkOrange"],
    ["F1", [30, 14, 57], [24, 8, 13], "SeaGreen"],
    ["FL", [-43, wire_h-2, 67], fuse_size, "Tomato"],
    ["FC", [-43, wire_h-2, 80], fuse_size, "Tomato"],
    ["PWM", [26, 20, 12], [14, 6, 14], "Indigo"],
    ["SW+", [11, wire_h, 21], [6, 6, 16], "Red"],
    ["G", [4, wire_h, 21], [6, 6, 16], "DimGray"],
    ["D5", [41, 5, 21], [5, 5, 15], "HotPink"],
    ["D12", [10, wire_h, 58], [14, 5, 5], "Goldenrod"],
    ["R1", [15, wire_h, 44], [4, 4, 16], "Sienna"],
    // Insulating angle and mounting tape stay on the sled during service.
    ["fuse foot", [-43, sled_h+lid_t+5, 83], [30,10,6], "SlateGray"],
    ["fuse shelf", [-43, sled_h+lid_t+11, 73.5], [30,2,25], "SlateGray"]
];

// Bundle outside widths, including insulation. Each path is a routing
// corridor, not individual conductors. Branches can merge at a trunk.
routes = [
    ["FL", 4, "FireBrick", [[-62,33,64],[-63,wire_h,67],[-59,wire_h,67]]],
    ["P1", 4, "Red", [[-27,wire_h,67],[-16,wire_h,67],[7,wire_h,40],[19,24,40],[20,21,40]]],
    ["switch", 4, "Red", [[46,16,40],[48,16,36],[48,14,9],[49,wall_h,8],[52,wall_h,9]]],
    ["SW+", 4, "OrangeRed", [[20,19,36],[17,wire_h,32],[11,wire_h,29]]],
    ["FC", 4, "Crimson", [[-62,33,73],[-63,wire_h,80],[-59,wire_h,80]]],
    ["charge", 4, "Crimson", [[-27,wire_h,80],[-23,wire_h,72],[16,wire_h,68],[20,25,66],[22,22,65],[22,22,48.25],[22,11,48.25]]],
    ["P2", 4, "FireBrick", [[45,7,47],[49,7,47],[49,wall_h,47],[50,wall_h,46]]],
    ["bucks", 5, "DarkSlateGray", [[4,wire_h,13],[11,wire_h,8],[16,19,7],[17,6,7],[17.5,5,7]]],
    ["12V", 5, "Goldenrod", [[6,wire_h,29],[6,wire_h,45],[3,wire_h,51]]],
    ["F1", 4, "Goldenrod", [[5,wire_h,58],[20,wire_h,58],[21,20,58],[21,18,58]]],
    ["fan", 4, "SeaGreen", [[30,18,55],[30,wire_h,48],[30,wire_h,24],[21,wire_h,18],[21,base_inner_h,18]]],
    ["PWM", 3, "RoyalBlue", [[26,20,19],[26,24,25],[26,24,51],[26,18,57]]],
    ["logic", 4, "MediumPurple", [[42,14,57],[48,15,57],[49,15,74],[49,9,76]]],
    ["P3", 3, "HotPink", [[38.5,5,10],[41,5,14],[41,5,26],[49,6,28],[50,17,36],[49,24,58],[55,24,61]]],
    ["5V", 3, "HotPink", [[55,24,81],[54,14,82],[48,9,83]]],
    ["S1", 3, "Ivory", [[42,12,20],[42,12,9],[55,wall_h,9],[57,wall_h,9]]],
    ["dial", 3, "Ivory", [[19,16,22],[19,24,25],[19,26,65],[23,10,73]]],
    ["S2", 3, "SlateGray", [[57,5,69],[60,13,69],[60,wall_h-8,69],[57,wall_h-7,69],[57,wall_h,66]]],
    ["button", 3, "SlateGray", [[55,9,77],[50,10,78],[49,9,78]]],
    ["OLED", 4, "DarkViolet", [[-20,wire_h,84],[-25,wire_h,90],[pod_x,pod_y-base_floor,96]]],
    ["S3", 4, "DarkViolet", [[4,wire_h,81],[6,wire_h,92],[6,10,93],[17,9,93],[25,11,89]]],
    ["sense", 2, "Sienna", [[11,wire_h,29],[15,wire_h,36],[15,wire_h,52],[21,wire_h,54],[22,wire_h,66],[24,9,78]]]
];

module package(i) {
    p = packages[i];
    color(p[3]) translate(p[1] - p[2]/2) cube(p[2]);
}

module bundle(i) {
    r = routes[i];
    pts = r[3];
    color(r[2]) for (j = [1:len(pts)-1]) hull()
        for (k = [j-1,j]) translate(pts[k]) cube(r[1],center=true);
}

// Folded service slack: a U with two straight legs and a semicircular bend.
// The two power pairs and three signal bundles each reserve 100 mm.
module slack(i) {
    radius = 8;
    leg = (100 - PI*radius)/2;
    d = i < 2 ? 4 : 3;
    pts = concat([[0,0,0]], [for(a=[0:15:180]) [radius*(1-cos(a)),0,leg+radius*sin(a)]], [[2*radius,0,0]]);
    color(i < 2 ? "IndianRed" : "SteelBlue")
        translate([-61 + 22*floor(i/2),wire_h - 4 - 5*(i%2),13])
            for(j=[1:len(pts)-1]) hull() for(k=[j-1,j]) translate(pts[k]) cube(d,center=true);
}

module harness(group="all") {
    if (prototype) translate([0,base_floor,0]) {
        if(group=="all" || group=="packages") for (i = [0:len(packages)-1]) package(i);
        if(group=="all" || group=="routes") for (i = [0:len(routes)-1]) bundle(i);
        if(group=="all" || group=="slack") for (i = [0:4]) slack(i);
    }
}

// Exclude only the bodies a given corridor is meant to terminate at.
terminations = [["FL"], ["FL","P1"], ["P1"], ["P1","SW+"], ["FC"], ["FC"], ["P2"], ["G","SW+"], ["G","SW+"],
                ["D12","F1"], ["F1"], ["PWM","F1"], ["F1"], ["D5","P3"], ["P3"], ["S1"], ["S1"], ["S2"], ["S2"], ["S3"], ["S3"], ["SW+","R1"]];
module harness_crossings() {
    assert(len(terminations)==len(routes));
    translate([0,base_floor,0]) for(i=[0:len(routes)-1], j=[0:len(packages)-1])
        if(len([for(id=terminations[i]) if(id==packages[j][0]) id])==0)
            intersection() { bundle(i); package(j); }
}
