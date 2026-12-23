/// @description Lampada

	if (instance_exists(obj_visao))
	{
		surface_set_target(obj_visao.surf);
		//Desenhar circulo
		gpu_set_blendmode(bm_subtract);
		draw_circle(x,y,100, false);
		gpu_set_blendmode(bm_normal);
		surface_reset_target();
	}