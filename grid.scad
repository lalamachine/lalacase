use <common.scad>

$fn=64;

module grid() {
    union() {
        linear_extrude(1)
            difference() {
                circle(d=44);
                intersection() {
                    circle(d=34);
                    for(x=[-18:6:18])
                        translate([x,0])
                            rotate(60)
                                for(x=[-18:6:18])
                                    translate([x,0])
                                        rotate(90)
                                            union() {
                                                circle(d=(6-1.6)*2/sqrt(3),$fn=6);
                                                for(a=[0:60:300])
                                                    rotate(a)
                                                        translate([(6-1.6)*2/sqrt(3)/2,0])
                                                            circle(d=0.2,$fn=3);
                                            }
                }
            }
        linear_extrude(3)
            difference() {
                circle(d=36-0.2);
                circle(d=36-0.2-1.6);
            }
    }
}

grid();
