/// @description Desenhar circulo de visao

//Desenhar ele mesmo primeiro
draw_self();

surface_set_target(obj_visao.surf);
	//Desenhar circulo
	
	gpu_set_blendmode(bm_subtract);
	draw_circle(x,y,145, false);
	gpu_set_blendmode(bm_normal);
surface_reset_target();