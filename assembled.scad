use <common.scad>
use <front.scad>
use <holder.scad>
use <spacers.scad>
use <shell.scad>
use <separator.scad>
use <insert.scad>
use <back.scad>
use <grid.scad>
use <knob.scad>

union() {
    render()
        front();
    lift(6)
        rotate([180,0,0])
            render()
                holder();
    lift(6)
        render()
            spacers();
    lift(2.4)
        render()
            shell();
    lift(25)
        render()
            separator();
    lift(30)
        render()
            insert();
    lift(36)
        rotate([180,0,0])
            render()
                back();
    translate([-15,0,-1])
        render()
            grid();
    translate([25,0,-19])
        render()
            knob();
}
