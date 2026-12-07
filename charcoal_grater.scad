$fn = $preview ? 50 : 100;

1_inch = 25.4;
disk_thickness = 1_inch/4;
axel_r = 10;
flange_width = (3/8)*1_inch;
tooth_depth = 1_inch/2;
disk_r = axel_r + flange_width + tooth_depth;
root_r = axel_r + flange_width;
screw_r = (3/32)*1_inch - 0.2;
screw_head_r = 4.7;
screw_head_depth = 5.5;
num_screws = 4;
num_teeth = 6;
tooth_degrees = 360/num_teeth;


module disk() {
  difference() {
    union() {
      cylinder(disk_thickness, disk_r, disk_r);
      cylinder(2*disk_thickness, root_r, root_r);
    }
  
    translate([0, 0, -1]) {
      // Axel hole
      cylinder(1_inch, axel_r, axel_r);
      // Screw holes
      for (i = [0:num_screws-1]) {
        rotate((360/num_screws)*i) translate([axel_r + flange_width/2, 0, 0]) {
          cylinder(1_inch, screw_r, screw_r);
        }
      }
      // Tooth notches
      for (i = [0:num_teeth-1]) {
        rotate(tooth_degrees*i) {

          linear_extrude(3*disk_thickness) polygon([
            [root_r, 0],
            [2*disk_r, 0],
            [root_r, 2*disk_r]
          ]);
        }
      }
    }
  
    // Mark the first tooth
    translate([axel_r + flange_width, 0, 0]) sphere(1.5);
    translate([axel_r + flange_width, 0, disk_thickness]) sphere(1.5);
  }
}

module countersink() {
  for (i = [0:num_screws-1]) {
    rotate((360/num_screws)*i) translate([axel_r + flange_width/2, 0, 0]) {
      translate([0, 0, 2*disk_thickness + 1]) {
        translate([0, 0, -1.2]) cylinder(2, screw_head_r, screw_head_r);
        translate([0, 0, -screw_head_depth]) cylinder(screw_head_depth - 1.1, screw_r, screw_head_r);
      }
    }
  }
}

function distance(p1, p2) = sqrt((p1[0] - p2[0])^2 + (p1[1] - p2[1])^2);


difference() {
  disk();
  countersink();
}
