use <common.scad>

$fn=64;

repro_pos=[-15,0];

module holder() {
    difference() {
        union() {
            linear_extrude(2)
                difference() {
                    union() {
                        screw_pos_x()
                            hull()
                                screw_pos_y()
                                    circle(d=3.2+3.2);
                        difference() {
                            square([75,24],center=true);
                            square([75,14],center=true);
                        }
                        translate(repro_pos)
                            circle(d=37+6.4);
                    }
                    screw_pos()
                        circle(d=3.2);
                    translate(repro_pos)
                        circle(d=37);
                }
        }
        lift(1.6)
            translate(repro_pos)
                cylinder(d=40.2,h=0.4);
    }
}

holder();
