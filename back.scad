use <common.scad>

$fn=64;

module back() {
    difference() {
        union() {
            hull() {
                linear_extrude(2)
                    offset(-1)
                        base();
                lift(1)
                    linear_extrude(1)
                        base();
            }
            lift(2) {
                linear_extrude(2)
                    difference() {
                        offset(-1.6-0.2)
                            base();
                        offset(-1.6-0.2-1.6)
                            base();
                        offset(0.1)
                            ribs();
                        scale([1,-1])
                            offset(0.8)
                                card_cutout();
                    }
                linear_extrude(0.4)
                    intersection() {
                        offset(-1.6-0.2)
                            base();
                        offset(0.1)
                            ribs();
                    }
                intersection() {
                    rotate([0,-90,0])
                        linear_extrude(86,center=true)
                            polygon([[0,86/2],[0,10-86/2],[0.8,12-86/2],[0.8,86/2]]);
                    linear_extrude(2)
                        scale([1,-1])
                            card_cutout();
                }
                linear_extrude(8-6.6-0.2)
                    scale([1,-1])
                        translate([(86-5.8)/2-3,18])
                            square([5.8+1.6,16+1.6],center=true);
                screw_pos()
                    cylinder(d=3.2+3.2,h=2);
            }
        }
        lift(10-6.6-0.2)
            linear_extrude(6.6)
                scale([1,-1])
                    offset(0.2)
                        translate([(86-5.8)/2-3,18])
                            square([5.8+1.6,16+1.6],center=true);
        screw_pos()
            screw_hole(4);
        lift(1)
            linear_extrude(4)
                scale([1,-1])
                    switch_cutout();
    }
}

back();
