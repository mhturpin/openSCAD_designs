$fn = $preview ? 50 : 200;
$vpd = 200;
$vpr = [45, 0, 30];
$vpt = [20, -30, 30];


// Constants, base measurement is mm
1_inch = 25.4;
clearance = 0.2;

// Setings
dowel_diameter = 1_inch/4;
dowel_radius = dowel_diameter/2;
stock_radius = (dowel_radius + 1_inch/8)*sqrt(2);
stock_taper_length = (stock_radius - dowel_radius);
shaving_gap = 1_inch/8;
shaving_gap_length = stock_taper_length*sqrt(2);
shaving_thickness = 1_inch/16;
wall_thickness = 1_inch/2;
blade_width = 55;
blade_height = 50;
blade_thickness = 2;
screw_radius = 1.5;
screw_length = 0.8*1_inch;
dowel_center = wall_thickness + dowel_radius;
body_width = blade_height + dowel_radius + 2*wall_thickness;
body_length = blade_width/sqrt(2) + max(3*dowel_diameter, 1_inch);
body_height = (2/3)*blade_width/sqrt(2) + dowel_diameter + wall_thickness;
screw_x = blade_height/2;
screw_y = -(blade_width/2)/sqrt(2) - shaving_thickness*sqrt(2);
screw_z = (blade_width/2)/sqrt(2) + dowel_radius;



difference() {
  // Body, place dowel axis on the y axis
  translate([-dowel_center, -blade_width/sqrt(2), -dowel_center]) cube([body_width, body_length, body_height]);

  translate([dowel_center, 0, -dowel_center - 1]) cube([body_width, body_length, body_height]);

  translate([0, -shaving_thickness*sqrt(2), dowel_radius]) rotate([45, 0, 0]) {
    // Slot for the blade
    cube([blade_height, body_length, blade_width]);
    // Slot for shavings
    translate([-shaving_gap + 0.01, 0, 0]) {
      cube([shaving_gap, body_length, shaving_gap_length]);
      translate([0, 0, shaving_gap_length]) rotate([-45, 0, 0]) cube([shaving_gap, shaving_gap_length, body_length]);
    }
  }

  // Remove excess wings
  *translate([-body_width, 0, dowel_center]) rotate([45, 0, 0]) cube([2*body_width, body_length, body_height]);

  // Remove excess on the back
  translate([-body_width, 0, dowel_center]) cube([2*body_width, body_length, body_height]);

  rotate([90, 0, 0]) {
    // Dowel
    translate([0, 0, -body_length]) cylinder(2*body_length, dowel_radius, dowel_radius);
    // Stock taper
    cylinder(stock_taper_length, dowel_radius, stock_radius);
    // Stock entry
    translate([0, 0, stock_taper_length - 0.01]) cylinder(body_length, stock_radius, stock_radius);
  }

  // Screw hole
  #translate([screw_x, screw_y + 0.01, screw_z]) rotate([135, 0, 0]) cylinder(screw_length, screw_radius, screw_radius);
  
  
  
}