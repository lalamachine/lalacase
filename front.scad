use <common.scad>

$fn=64;

repro_pos=[-15,0];
rotary_pos=[25,0];
light_pos=[82/2-21,20-68/2];

module front() {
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
                    }
                linear_extrude(0.4)
                    intersection() {
                        offset(-1.6-0.2)
                            base();
                        offset(0.1)
                            ribs();
                    }
                screw_pos()
                    cylinder(d=3.2+3.2,h=2);
            }
            translate(repro_pos)
                linear_extrude(4)
                    difference() {
                        circle(d=40.2+1.6);
                        circle(d=40.2);
                    }
            translate(rotary_pos)
                linear_extrude(4)
                    difference() {
                        square([12,12],center=true);
                        translate([0,-6])
                            circle(d=2);
                    }
            translate(light_pos)
                linear_extrude(4)
                    difference() {
                        circle(d=4.2+3.2);
                        circle(d=4.2);
                    }
        }
        screw_pos()
            screw_hole(4);
        translate(repro_pos)
            cylinder(d=36,h=2);
        translate(rotary_pos)
            cylinder(d=7,h=9.4);
        translate(light_pos)
            cylinder(d=2.2,h=2);
    }
}

front();
