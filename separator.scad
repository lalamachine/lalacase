use <common.scad>

$fn=64;

module separator() {
    difference() {
        union() {
            linear_extrude(1)
                board();
            linear_extrude(5)
                intersection() {
                    offset(0.8)
                        card_cutout();
                    board();
                }
            linear_extrude(8.8)
                difference() {
                    translate([29,-5])
                        square([14,19.8+2*0.2+1.6],center=true);
                    offset(0.8)
                        card_cutout();
                }
            linear_extrude(6.6+1)
                translate([(86-5.8)/2-3,18])
                    difference() {
                        square([5.8+1.6,16+1.6],center=true);
                        square([5.8,16],center=true);
                        translate([(5.8+1.6)/2,0])
                            square([1.6,10],center=true);
                        translate([-(5.8+1.6)/2,0])
                            square([1.6,13.4],center=true);
                    }
            screw_pos()
                cylinder(d=3.2+3.2,h=5);
        }
        linear_extrude(2)
            union() {
                translate([-82/2+18,68/2-4])
                    square([18,5],center=true);
                translate([82/2-15,68/2-2.5])
                    square([10,2.5],center=true);
                for(p=[[-82/2+3.5,-68/2+33.5],[-82/2+3.5,-68/2+23.5],[82/2-2.5,-68/2+12]])
                    translate(p)
                        square([2.5,5],center=true);
                for(p=[[-82/2+13,-68/2+16],[-82/2+48,-68/2+16]])
                    translate(p)
                        square([2,4],center=true);
            }
        linear_extrude(3)
            translate([-5,-(43+20)/2+7])
                square([12,20],center=true);
        translate([-5,0,0]) {
            linear_extrude(3)
                square([41-10,43],center=true);
            lift(3)
                linear_extrude(2)
                    square([41,43],center=true);
        }
        lift(3.4)
            linear_extrude(6.6)
                switch_cutout();
        screw_pos()
                cylinder(d=3.2,h=5);
    }
}

separator();
