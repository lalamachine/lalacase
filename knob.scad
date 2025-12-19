use <common.scad>

$fn=64;

module knob() {
    difference() {
        union() {
            cylinder(d1=22,d2=24,h=1);
            lift(1)
                cylinder(d=24,h=17);
        }
        lift(3)
            linear_extrude(10)
                difference() {
                    circle(d=6);
                    translate([(6-1.5)/2,0])
                        square([1.5,4.5],center=true);
                }
        lift(13)
            cylinder(d=6.2,h=5);
        lift(15)
            cylinder(d=14,h=3);
    }
}

knob();
