use <common.scad>

$fn=64;

module spacers() {
    union() {
        linear_extrude(2.4)
            union()
                screw_pos_x()
                    difference() {
                        hull()
                            screw_pos_y()
                                circle(d=3.2+3.2);
                        screw_pos_y()
                            circle(d=3.2);
                    }
         linear_extrude(7)
            union() {
                for(x=halves(75+3.2+3.2-1.6))
                    translate([x,0])
                        square([1.6,61-(+3.2+3.2)],center=true);
            }
    }
}

spacers();
