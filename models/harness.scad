// Wiring envelopes for both builds. Coordinates [X, height above plate, Z], in mm.
// Boxes are mated envelopes, including latches. Replace with measured sizes.
// The service layer follows the roof, unlike the plate-mounted endpoints.
wire_h = base_inner_h - 9;
wall_h = pot_y - base_floor;
fuse_size = [32, 11, 12];
// ID, centre, XYZ size, colour
proto_packages = [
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
proto_routes = [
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

// ---------- Custom PCB build (39 mm base) ----------
// Two fuse bodies, a full 100 mm turn of slack for each lead that crosses from
// the plate to a wall, and every lead on its own path, kept off the BMS. The
// fan's 400 mm cable stays whole: the 230 mm it doesn't need is one flat turn
// under the roof, which sets the base's depth.
// Assumed, not measured: which edge of the BMS and charger each pad is on.
pcb_fuse_size = [30, 8, 8];
pcb_packages = [
    ["FL", [-26.4, 27, 7.5], pcb_fuse_size, "Tomato"],
    ["FC", [15, 27, 32.3], pcb_fuse_size, "Tomato"]
];
// Insulated widths: 2.4 = one 18 AWG lead, 4.8 = a pair of them.
pcb_routes = [
    ["pack-", 2.4, "FireBrick", [[-55.7,16.8,8.8],[-53.2,25.8,8.8],[-52.2,24.8,16.8]]],
    ["pack+", 2.4, "FireBrick", [[1.8,20.8,8.8],[-3.2,26.3,9.3],[-11.4,25.8,16],[-20.2,24.8,16.8]]],
    ["B2", 1.5, "Sienna", [[-25.2,16.8,9.3],[-44.7,21.8,8.3],[-45.2,24.9,10.8],[-41.7,25.8,15.3],[-34.2,24.8,17.3]]],
    ["B1", 1.5, "Sienna", [[-49.1,15.8,89.8],[-49.5,16.3,89.8],[-49.5,23.3,89.8],[-49.7,25.3,87.8],[-45.2,24.8,80.8]]],
    ["B3", 1.5, "Sienna", [[-4.2,16.8,89.8],[-4.2,23.3,89.8],[-4.2,24.3,88.8],[-9.2,27.3,84.3],[-28.2,24.8,80.8]]],
    ["P+ to FL", 2.4, "Red", [[-40.2,28.8,14.8],[-45.2,29.3,13.3],[-45.2,28.5,7.8],[-44.5,27.4,7.3]]],
    ["FL to loop", 2.4, "Red", [[-9.3,26.8,7.3],[-6.2,23.8,4.8],[-3.2,23.3,4.8],[-0.7,20.8,4.8],[0.3,19.3,4.8]]],
    ["loop to switch, pair", 4.8, "OrangeRed", [[2.8,12.8,5.8],[22.8,32.8,8.3],[36.8,28.8,19.3],[40.8,26.8,23.8]]],
    ["loop to J1+", 2.4, "OrangeRed", [[2.8,5.8,4.8],[21.3,13.3,9.3],[23.3,13.3,13.8],[28.3,13.3,14.3],[32.8,10.8,24.8]]],
    ["P- to J1-", 2.4, "DimGray", [[-15.7,25.8,21.8],[16,25.8,14.5],[26.3,24.8,11.8],[32.8,15.8,19.8]]],
    ["P+ to FC", 2.4, "Red", [[-15.7,25.8,34.3],[-2.2,26.8,32.3]]],
    ["FC to charger+", 2.4, "Crimson", [[32.3,26.8,32.3],[32.3,26.8,40.8],[15.3,25.8,38.8]]],
    ["charger- to BMS", 2.4, "DimGray", [[-4.2,25.8,37.8],[-14.7,25.8,37.8],[-15.7,25.8,47.8]]],
    ["charge loop to charger, pair", 4.8, "Crimson", [[22.8,30,77.8],[0.3,25.8,78.8],[-0.2,25.8,78.3]]],
    ["charge loop to socket, pair", 4.8, "Crimson", [[39.3,31.3,49.3],[49.3,24.8,45.8]]],
    ["dial loop to J3", 3, "Ivory", [[25.3,27.3,69.8],[22.3,24.3,68.3]]],
    ["dial loop to lugs", 3, "Ivory", [[36.8,24.8,50.3],[38.3,20.8,18.8],[41.8,23.3,6.8],[55.3,23.3,8.3]]],
    ["button loop to J5", 2.6, "SlateGray", [[53.2,24.1,79.8],[55.3,23.4,66.3]]],
    ["button loop to button", 2.6, "SlateGray", [[53.6,28,71.8],[56.8,28,65.8]]],
    ["OLED loop to pod", 3.2, "DarkViolet", [[-26.7,19.3,93.3],[-27.2,23.3,94.8]]],
    ["OLED loop to J4", 3.2, "DarkViolet", [[-0.8,15.8,90.8],[7.3,16.3,92.8],[18.8,26.8,90.3],[22.3,24.1,82.8],[22.3,24.1,80.3]]],
    ["fan", 5, "SeaGreen", [[17,38.9,20],[17.0,35.9,20.0],[17.0,35.9,30.0],[16.4,35.9,33.1],[14.7,35.9,35.7],[12.1,35.9,37.4],[9.0,35.9,38.0],[-4.0,35.9,38.0],[-7.1,35.9,38.6],[-9.7,35.9,40.3],[-11.4,35.9,42.9],[-12.0,35.9,46.0],[-12.0,35.9,72.0],[-11.4,35.9,75.1],[-9.7,35.9,77.7],[-7.1,35.9,79.4],[-4.0,35.9,80.0],[49.0,35.9,80.0],[52.1,35.9,79.4],[54.7,35.9,77.7],[56.4,35.9,75.1],[57.0,35.9,72.0],[57.0,35.9,46.0],[56.4,35.9,42.9],[54.7,35.9,40.3],[52.1,35.9,38.6],[49.0,35.9,38.0],[31.0,35.9,38.0],[27.9,35.9,37.4],[25.3,35.9,35.7],[23.6,35.9,33.1],[23.0,35.9,30.0],[23.0,35.9,20.0],[23,30,20],[22.2,27.2,21]]]
];
// ID, centre, upright (against a wall) or flat, bend radius, bundle width and thickness
loop_len = 100;
pcb_loops = [
    ["switch", [-24.0,11.3,4.3], true, 8, 4.8, 2.4],
    ["charge", [39.4,31.35,74.5], false, 10, 4.8, 2.4],
    ["dial", [39.4,27.85,74.5], false, 10, 3, 3],
    ["button", [39.4,24.1,74.5], false, 10, 2.6, 2.6],
    ["OLED", [-27.0,19.5,90.9], true, 11, 3.2, 3.2]
];

packages = prototype ? proto_packages : pcb_packages;
routes = prototype ? proto_routes : pcb_routes;
slack_n = prototype ? 5 : len(pcb_loops);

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

// Prototype service slack: a U with two straight legs and a semicircular bend.
// The two power pairs and three signal bundles each reserve 100 mm.
module proto_slack(i) {
    radius = 8;
    leg = (100 - PI*radius)/2;
    d = i < 2 ? 4 : 3;
    pts = concat([[0,0,0]], [for(a=[0:15:180]) [radius*(1-cos(a)),0,leg+radius*sin(a)]], [[2*radius,0,0]]);
    color(i < 2 ? "IndianRed" : "SteelBlue")
        translate([-61 + 22*floor(i/2),wire_h - 4 - 5*(i%2),13])
            for(j=[1:len(pts)-1]) hull() for(k=[j-1,j]) translate(pts[k]) cube(d,center=true);
}

// PCB service slack: one oval turn, loop_len round, lying against a wall or flat.
module pcb_slack(i) {
    l = pcb_loops[i]; r = l[3];
    half = (loop_len - 2*PI*r)/4;
    turn = [for (s = [1, -1], a = [-90:15:90]) s*[half + r*cos(a), r*sin(a)]];
    color("SteelBlue") for (j = [0:len(turn)-1]) hull() for (p = [turn[j], turn[(j+1)%len(turn)]])
        translate(l[1] + (l[2] ? [p[0], p[1], 0] : [p[1], 0, p[0]]))
            cube(l[2] ? [l[4], l[4], l[5]] : [l[4], l[5], l[4]], center=true);
}

module slack(i) { if (prototype) proto_slack(i); else pcb_slack(i); }

module harness(group="all") {
    translate([0,base_floor,0]) {
        if(group=="all" || group=="packages") for (i = [0:len(packages)-1]) package(i);
        if(group=="all" || group=="routes") for (i = [0:len(routes)-1]) bundle(i);
        if(group=="all" || group=="slack") for (i = [0:slack_n-1]) slack(i);
    }
}

// Exclude only the bodies a given corridor is meant to terminate at. The PCB
// build's leads stop just short of theirs, so they may touch nothing at all.
terminations = !prototype ? [for (r = routes) []] : [["FL"], ["FL","P1"], ["P1"], ["P1","SW+"], ["FC"], ["FC"], ["P2"], ["G","SW+"], ["G","SW+"],
                ["D12","F1"], ["F1"], ["PWM","F1"], ["F1"], ["D5","P3"], ["P3"], ["S1"], ["S1"], ["S2"], ["S2"], ["S3"], ["S3"], ["SW+","R1"]];
module harness_crossings() {
    assert(len(terminations)==len(routes));
    translate([0,base_floor,0]) for(i=[0:len(routes)-1], j=[0:len(packages)-1])
        if(len([for(id=terminations[i]) if(id==packages[j][0]) id])==0)
            intersection() { bundle(i); package(j); }
    // the prototype's corridors share trunks; the PCB build's leads are separate
    if (!prototype) translate([0,base_floor,0]) for(i=[0:len(routes)-2], j=[i+1:len(routes)-1])
        intersection() { bundle(i); bundle(j); }
}
