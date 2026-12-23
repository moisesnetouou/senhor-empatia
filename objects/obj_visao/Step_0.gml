surface_set_target(surf); //Desenhar na minha superficie
draw_set_color(c_black);
draw_set_alpha (.9);
draw_rectangle (0,0, w, h, false);
draw_set_alpha (1);	
draw_set_color(c_white);
surface_reset_target();