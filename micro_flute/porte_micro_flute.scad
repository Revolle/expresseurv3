$fn=100; // resolution 10 or 100

micro_d = 8 ; // diametre micro

//soprano yamaha
/*
flute_d = 27.8 ;
flute_tore_d = 4 ;
flute_tore_dz = 0 ;
flute_h=8; 
flute_e = flute_tore_d+ 3 ;
flute_micro_x = micro_d + 3 ;
flute_micro_y=micro_d + 3;
flute_micro_z = micro_d + 3 ;
flute_sifflet= 11 ;
flute_d_sifflet= 4 ;
*/

// sopranino Aullos
/*
flute_d = 25.3;
flute_tore_d = 4 ;
flute_tore_dz = 0 ;
flute_h=8; 
flute_e = flute_tore_d+ 3 ;
flute_micro_x = micro_d + 3 ;
flute_micro_y=micro_d + 3;
flute_micro_z = micro_d + 3 ;
flute_sifflet= 11 ;
flute_d_sifflet= 7 ;
*/

// alto Aullos
flute_d = 36; // diametre interne de la bague
flute_tore_d = 4.8 ; // diametre tore de decoration de la flute
flute_tore_dz = 3.5 ;
flute_h=8;  // hauteur de la bague
flute_e = flute_tore_d+ 3 ;  // epaisseur de la bague
flute_micro_x = micro_d + 3 ; // dimension porte micro
flute_micro_y=micro_d + 3;
flute_micro_z = micro_d + 3 ;
flute_sifflet= 13 ;  //largeur du sifflet
flute_d_sifflet= 7 ; // rajout a la alrgeur du sifflet pour l'evidement de la bague


flute_m();

module flute_m()
{
    difference()
    {
        hull()
        {
            // bague
            cylinder(d=flute_d+flute_e,h=flute_h);
            // porte-micro
            translate([-flute_micro_x/2 - (flute_sifflet+flute_d_sifflet)/2,flute_d/2+flute_micro_y/2-1.5,-micro_d])
                cube([flute_micro_x,flute_micro_y,flute_micro_z],center=true);
        }
        // trou flute
        cylinder(d=flute_d,h=800,center=true);
        // tore de decoration de la flute
        translate([0,0,flute_tore_dz])
            difference()
            {
                translate([0,0,flute_tore_d/2+0.5  ])
                    rotate_extrude(convexity = 10)
                        translate([flute_d/2, 0, 0])
                            circle(d = flute_tore_d);
                // taquet de positionnement anti rotation
                translate([0,-50,0])
                    cube([2,100,100],center=true);
            }
        // ouverture sifflet  
        translate([0,50,0])
            cube([flute_sifflet+flute_d_sifflet,100,100],center=true);
        // trou micro
        translate([-30/2 - (flute_sifflet+flute_d_sifflet)/2,flute_d/2 + micro_d/2,-micro_d])
            rotate([0,90,0])
                cylinder(d=micro_d,h=30,center=true);    
        translate([-8/2 - (flute_sifflet+flute_d_sifflet)/2,flute_d/2 + micro_d/2,-micro_d])
            rotate([0,90,0])
                cylinder(d=micro_d+0.2,h=8,center=true);    
     }
     // simulation flute
     *difference()
     {
        cylinder(d=flute_d,h=50,center=true);
        translate([0,flute_d/2,-flute_h-3])
            rotate([10,0,0])
                cube([flute_sifflet, 5,2*flute_sifflet],center = true);
     }


}
