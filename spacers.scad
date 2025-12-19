use <common.scad>

$fn=64;

module spacers() {
    union() {
        screw_pos()
            linear_extrude(2.4)
                difference() {
                    circle(d=3.2+3.2);
                    circle(d=3.2);
                }
    }
}

spacers();
