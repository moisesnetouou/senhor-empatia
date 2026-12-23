switch(modo)
{
	case "normal":
	tam_cam = lerp (tam_cam, 1, .05);
	camera_set_view_size(view_camera[0], camera_w_inicio * tam_cam	,camera_h_inicio);	
		x = lerp(x, alvo.x, spd);
		y = lerp(y, alvo.y, spd);

		if (instance_exists(obj_player))
		{
			alvo = obj_player;	
		}
}
