use <common.scad>

$fn=64;

module shell() {
    difference() {
        linear_extrude(36-2*2.4)
            difference() {
                base();
                difference() {
                    offset(-1.6)
                        base();
                    ribs();
                }
            }
        lift(36-2.4-6-5)
            rotate([0,180,0])
                union() {
                    translate([-82/2,0,0])
                        rotate([0,-90,0])
                            linear_extrude(2)
                                union() {
                                    translate([3,68/2-15.3])
                                        square([1.6,12],center=true);
                                    translate([2.8,68/2-30.9])
                                        square([3,8],center=true);
                                    translate([-4.4,18])
                                        square([4,11],center=true);
                                }
                    for(y=[13.5,23.8])
                        translate([82/2,68/2-y,1.6+2.5])
                            rotate([0,90,0])
                                union() {
                                    cylinder(d=5.8,h=2);
                                }
                }
        lift(36-2*2.4-(3-0.4))
            linear_extrude(3)
                offset(0.2)
                    card_cutout();
    }
}

union() {
    shell();
    for(x=halves(72))
        for(y=halves(68))
            translate([x,y,0])
                cylinder(d=10,h=0.2);
}
