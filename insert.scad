use <common.scad>

$fn=64;

module insert() {
    difference() {
        union() {
            linear_extrude(1)
                intersection() {
                    offset(0.8)
                        card_cutout();
                    offset(-1.6-0.2)
                        base();
                }
            linear_extrude(2)
                difference() {
                    union() {
                        board();
                        intersection() {
                            offset(0.8)
                                card_cutout();
                            offset(-1.6-0.2)
                                base();
                        }
                    }
                    card_cutout();
                    translate([(82-17.2)/2,0])
                        square([17.2,54],center=true);
                    screw_pos()
                        circle(d=3.2);
                }
            lift(1) {
                linear_extrude(3)
                    intersection() {
                        difference() {
                            offset(0.8)
                                card_cutout();
                            card_cutout();
                        }
                        offset(-1.6-0.2)
                            base();
                    }
                linear_extrude(2.2)
                    polygon([[-33,-13],[-32,-15],[-32,-25],[-33,-27]]);
                intersection() {
                    rotate([0,-90,0])
                        linear_extrude(86,center=true)
                            polygon([[0,-86/2],[0,86/2-10],[0.8,86/2-12],[0.8,-86/2]]);
                    linear_extrude(2)
                        card_cutout();
                }
            }
        }
        linear_extrude(4)
            switch_cutout();
    }
}

insert();
