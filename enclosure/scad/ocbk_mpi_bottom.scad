$fn = 128;

tol = 0.1;

height = 8.5;
width = 109;
box_height = 42;
wall = 2;
lowered = 6.8;				// height of indented wall at bottom of cartridge

board_x = 17.3;
board_y = -25;

conn_width = 88.7;
conn_height = 8.6;
conn_depth = 10;

fixation1_x = board_x - 7.7;
fixation_y = board_y + 41.2;
fixation_d = 87.3;

abutment_size = 7;

module base()
{
	cube([width, box_height, wall]);
}

module wall()
{
	cube([wall, box_height, height]);
}

module abutment(height=lowered)
{
	cube([abutment_size, wall, height]);
}


module top()
{
	translate([0, box_height-wall, 0])
		cube([width, wall, height]);
}

module bottom()
{
	cube([15.5, wall, height]);
	translate([width-5.5, 0,0])
		cube([5.5, wall, height]);
}

module fixations()
{
    translate([fixation1_x, fixation_y,0])
		cylinder(h=lowered, r=3.5);
    translate([fixation1_x+fixation_d, fixation_y, 0])
		cylinder(h=lowered, r=3.5);
}

module fixations_holes()
{
    translate([fixation1_x,fixation_y,-1])
	{
		cylinder(h=height-3+1, r=2.75);
		cylinder(h=height+1, r=1.5);
	}
	translate([fixation1_x+fixation_d,fixation_y, -1])
	{
		cylinder(h=height-3+1, r=2.75);
		cylinder(h=height+1, r=1.5);
	}
}

module indent_wall()
{
    translate([0, 15, 0])
        cube([21, wall, lowered]);
    translate([24.6, 11.8, 0])
        rotate([0, 0, 125])
            cube([6.3, wall, lowered]);
    translate([23, 10.6, 0])
        cube([71.6,wall,lowered]);
    translate([width-14.4, 10.8, 0])
        rotate([0, 0, 55])
            cube([8.3, wall, lowered]);
    translate([width-12, 15, 0])
        cube([12, wall, lowered]);

	fixations();
}

module marker_wall()
{
	translate([13-wall, 0, 0])
		cube([wall, 18, lowered]);
}

module reinforcements()
{
//	translate([0, 25, 0])
//		abutment();
//	translate([width-abutment_size, 25, 0])
//		abutment();
    translate([31.7, box_height-abutment_size, 0])
		rotate([0, 0, 90])
			abutment();
    translate([76.7, box_height-abutment_size, 0])
		rotate([0, 0, 90])
			abutment();
}

module block()
{
	base();
	wall();
	reinforcements();
	translate([width-wall, 0, 0])
		wall();
	top();
	bottom();
	indent_wall();
}

module holes()
{
	fixations_holes();
}

module connector()
{
	translate([board_x-8.5, box_height-conn_depth+tol, lowered-tol])
		cube([conn_width, conn_depth, conn_height]);
}

module grip()
{
	translate([5, box_height-2, 0])
    rotate([0, 90, 0])
	{
		cylinder(h=width-10, r=1.0);
	}
}

module model()
{
    translate([board_x, board_y, lowered+tol])
        import("ocbk_mpi.stl");
}

difference()
{
	block();
	holes();
	connector();
	grip();
	//#model();
}
