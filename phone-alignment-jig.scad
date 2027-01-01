// Phone alignment jig on 2020 extrusion. Units: mm.
// x = along spine, z = away from wheel, y = up when measuring toe.
part     = "cradle";  // "cradle", "foot_single", "foot_twin"
standoff = 60;        // extrusion sleeve to tip; must clear tire bulge and center cap
spread   = 40;        // spacing of the two tips on the twin foot
slot     = 20.4;      // sleeve bore, tune to your printer
wall     = 4;
cradle_l = 100;       // phone's camera end overhangs this
shelf_d  = 75;        // toe shelf depth
face_h   = 75;        // camber face height
plate    = 5;
pad      = 2;         // raised strips the phone sits on
$fn = 48;
o = slot + 2*wall;

module sleeve(l) difference() {
  translate([0,-o/2,-o/2]) cube([l,o,o]);
  translate([-1,-slot/2,-slot/2]) cube([l+2,slot,slot]);
  for (x = l > 40 ? [15, l-15] : [l/2])      // M5 into T-nuts
    translate([x,0,0]) rotate([-90,0,0]) cylinder(d=5.3, h=o);
}

module tip(y) translate([15,y,-o/2]) {
  translate([0,0,-standoff+5]) cylinder(d1=10, d2=16, h=standoff-5);
  translate([0,0,-standoff+5]) sphere(d=10);
}

module foot(twin) {
  sleeve(30);
  if (twin) {
    translate([5,-spread/2-8,-o/2-6]) cube([20,spread+16,7]);
    for (y=[-spread/2, spread/2]) tip(y);
  } else tip(0);
}

module cradle() {
  y0 = -o/2 - plate;   // bottom of shelf
  z0 = o/2;            // back of camber face
  sleeve(cradle_l);
  difference() {
    union() {
      translate([0,y0,z0]) cube([cradle_l, face_h+plate, plate]);      // face
      translate([0,y0,-o/2]) cube([cradle_l, plate, o+plate+shelf_d]); // shelf
    }
    // rubber band notches
    for (x=[15, cradle_l-21]) {
      translate([x, y0+plate+face_h-5, z0-1]) cube([6,6,plate+2]);
      translate([x, y0-1, z0+plate+shelf_d-5]) cube([6,plate+2,6]);
    }
  }
  for (d=[20,55]) {
    translate([0, y0+plate+d, z0+plate]) cube([cradle_l,6,pad]);  // face pads
    translate([0, y0+plate, z0+plate+d]) cube([cradle_l,pad,6]);  // shelf pads
  }
  for (x=[0, cradle_l-4]) hull() {   // shelf ribs
    translate([x,y0,-o/2]) cube([4,1,o+plate+shelf_d]);
    translate([x,y0-18,-o/2]) cube([4,1,o]);
  }
}

if (part == "cradle") cradle();
else foot(part == "foot_twin");
