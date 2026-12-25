$fn = 128;

tol = 0.1;

height = 8.5;
width = 109;
box_height = 42;
wall = 2;
lowered = 8.5;				// height of indented wall at bottom of cartridge

board_x = 17.3;
board_y = -25;
board_thickness = 1.6;

conn_width = 88.7;
conn_full_width = 95;
conn_height = 8.6;
conn_depth = 11;

fixation1_x = board_x - 7.7;
fixation_y = board_y + 41.2;
fixation_d = 87.3;

abutment_size = 8;

module base()
{
	cube([width, box_height, wall]);
}

module wall()
{
	cube([wall,box_height,height]);
}

module abutment(height=lowered)
{
	cube([abutment_size,wall, height]);
}


module top()
{
	translate([0,box_height-wall,0])
		cube([width, wall, height]);
}

module close_top()
{
	translate([2*wall,box_height-2*wall,0])
		cube([width-4*wall, wall, height+1]);
}

module bottom()
{
	cube([15.5, wall, height]);
	translate([width-5.5, 0,0])
		cube([5.5, wall, height]);
}

module close_bottom()
{
	translate([2*wall,wall,0])
		cube([13.5-wall, wall, height+1]);
	translate([width-wall-3.5, wall,0])
		cube([3.5-wall, wall, height+1]);
}

module close_corners()
{
	translate([wall,wall,0])
	{
		intersection()
		{
			translate([wall,wall,0])
				cylinder(h=height+1, r=wall);
			cube([wall,wall,height+1]);
		}
		cube([wall,wall,height]);
	}
	translate([wall,box_height-2*wall,0])
	{
		intersection()
		{
			translate([wall,0,0])
				cylinder(h=height+1, r=wall);
			cube([wall,wall,height+1]);
		}
		cube([wall,wall,height]);
	}
	translate([width-2*wall,box_height-2*wall,0])
	{
		intersection()
		{
			cylinder(h=height+1, r=wall);
			cube([wall,wall,height+1]);
		}
		cube([wall,wall,height]);
	}
	translate([width-2*wall,wall,0])
	{
		intersection()
		{
			translate([0,wall,0])
				cylinder(h=height+1, r=wall);
			cube([wall,wall,height+1]);
		}
		cube([wall,wall,height]);
	}
}


module fixations()
{
	translate([fixation1_x, fixation_y]) {
		cylinder(h=height, r=3.5);
        cylinder(h=height+board_thickness, r=1.8);
    }
	translate([fixation1_x+fixation_d, fixation_y, 0])
	{
		cylinder(h=height, r=3.5);
        cylinder(h=height+board_thickness, r=1.8);
	}
}

module fixations_holes()
{
	translate([fixation1_x, fixation_y, 1])
	{
		cylinder(h=height+1, r=1);
	}
	translate([fixation1_x+fixation_d, fixation_y, 1])
	{
		cylinder(h=height+1, r=1);
	}
}

module indent_wall()
{
	translate([0, 15, 0])
		cube([21, wall,height]);
	translate([24.6, 11.8, 0])
		rotate([0, 0, 125])
			cube([6.3, wall, height]);
	translate([23, 10.6, 0])
		cube([71.6, wall, height]);
	translate([width-14.4, 10.8, 0])
		rotate([0, 0, 55])
			cube([8.3, wall, height]);
	translate([width-12, 15, 0])
		cube([12, wall, height]);
	fixations();
}

module reinforcements()
{
	translate([0, 32, 0])
		abutment();
	translate([0, 54, 0])
		abutment();
	translate([width-abutment_size, 32, 0])
		abutment();
	translate([width-abutment_size, 54, 0])
		abutment();
	translate([28 ,box_height-abutment_size, 0])
		rotate([0, 0, 90])
			abutment();
	translate([width-28, box_height-abutment_size, 0])
		rotate([0,0,90])
			abutment();
	translate([width/2+1, box_height-abutment_size, 0])
		rotate([0, 0, 90])
			abutment();
	translate([40, 11.8, 0])
		rotate([0, 0, 90])
			abutment();
	translate([80, 11.8, 0])
		rotate([0, 0, 90])
			abutment();
}

module support_pin()
{
		cylinder(h=height, r=6.5/2);
		cylinder(h=height+height-wall, r=4.0/2);
}

module support_pins()
{
	translate([31,fixation_y+5,0])
		support_pin();
	translate([31+56,fixation_y, 0])
		support_pin();
}

module close_wall()
{
	translate([0,wall,0])
		cube([wall,box_height-4*wall,height+1]);
}

module block()
{
	base();
	wall();
	translate([wall,wall,0])
		close_wall();
	translate([width-2*wall,wall,0])
		close_wall();
	//reinforcements();
	translate([width-wall,0,0])
		wall();
	top();
	close_top();
	bottom();
	close_bottom();
	close_corners();
	indent_wall();
	//support_pins();
}

module holes()
{
	fixations_holes();
}

module connector()
{
	translate([board_x-8.5, box_height-conn_depth+tol, board_thickness-tol])
		cube([conn_width, conn_depth, conn_height]);
	translate([board_x-11.5, box_height-conn_depth+tol+1.2, board_thickness-tol])
        cube([conn_full_width, conn_depth/2, conn_height]);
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
    translate([board_x, board_y, lowered+board_thickness]) 
    mirror([0, 0, 1])
        import("ocbk_mpi.stl");
}

mirror([1,0,0])
{
	difference()
	{
		block();
		holes();
        connector();
        grip();
        //#model();
	}
}
