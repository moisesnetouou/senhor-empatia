alvo = self; //pq eu posso querer mirar em outra coisa alem do player tipo um boss
spd = .1;
modo = "normal";

if (instance_exists(obj_player))
{
	x = obj_player.x;
	y = obj_player.y;
	
}

camera_w_inicio = camera_get_view_width(view_camera[0]);
camera_h_inicio = camera_get_view_height(view_camera[0]);

tam_cam = 1;