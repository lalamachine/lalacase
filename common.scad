$fn=64;

base_width=86;
base_height=86;
base_radius=5;

function halves(a) = [-a/2,a/2];

module lift(z) {
    translate([0,0,z])
        children();
}

module screw_pos_x() {
    for(x=halves(75))
        translate([x,0,0])
            children();
}

module screw_pos_y() {
    for(y=halves(61))
        translate([0,y,0])
            children();
}

module screw_pos() {
    screw_pos_x()
        screw_pos_y()
            children();
}

module base() {
    offset(base_radius)
        offset(-base_radius)
            square([base_width,base_height],center=true);
}

module ribs() {
    for(x=halves(72))
        translate([x,0])
            difference() {
                square([2,base_height],center=true);
                square([2,base_height-10],center=true);
            }
}

module screw_hole(h) {
    union() {
        cylinder(d=6,h=1);
        translate([0,0,1])
            cylinder(d1=6,d2=3.2,h=1);
        cylinder(d=3.2,h=h);
    }
}

module board() {
    offset(1)
        offset(-1)
            square([82,68],center=true);
}

module card() {
    offset(2)
        offset(-2)
            square([85.5,54],center=true);
}

module card_cutout() {
    translate([-5,15])
        rotate(90)
            offset(1)
                card();
}

module switch_cutout() {
    translate([29-0.25,-5])
        union() {
            offset(0.2)
                union() {
                    square([9.5,19.8],center=true);
                    translate([(9.5-10.2)/2,19.8/4])
                        square([10.2,19.8/2],center=true);
                    for(y=[19.8/2-5.15,19.8/2-5.15-9.5])
                        translate([(9.5-2.5)/2,y])
                            square([2.9,4],center=true);
                }
            for(y=[19.8/2-1.85,19.8/2-1.85-8.8,19.8/2-1.85-8.8-7.3])
                translate([9.5/2+4/2,y])
                    square([4,2],center=true);
            translate([-9.5/2,19.8/2-2])
                polygon([[0,0],[0,-9],[-1,-9],[-1,-28],[-6,-28],[-2,0]]);
        }
}
