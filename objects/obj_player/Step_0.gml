 /// @description Configurações gerais

//---------------------------SETANDO OS CONTROLES------------------//
keyUp		= keyboard_check(ord("W"));
keyDown		= keyboard_check(ord("S"));
keyLeft		= keyboard_check(ord("A"));
keyRight	= keyboard_check(ord("D"));
keyShoot = mouse_check_button(mb_left)

dir = point_direction (0,0, keyRight - keyLeft, keyDown - keyUp);
dir_mouse = point_direction(x, y, mouse_x, mouse_y);
magnitude = (keyRight - keyLeft != 0) || (keyDown - keyUp != 0);
var vel_h, vel_v;
	//Movimento 
			vel_h = lengthdir_x(magnitude * spd, dir);
			vel_v = lengthdir_y(magnitude * spd, dir);



//-----------------------Tiro----------------
//Acrescimo na espera
delay++;
if (keyShoot)
{
	if (delay >= limite/3)
	{
	var tiro = instance_create_layer (x, y-30, "Arma", obj_tiro);
	tiro.direction = dir_mouse;
	audio_play_sound(snd_tiro, 3, false);
	//tiro.image_angle = dir;
	delay = 0;
	}
}


if (dir_mouse >= 90)
{
	image_xscale = -1;	
}
if (dir_mouse > 270 || dir_mouse < 90)
{
	image_xscale = 1;	
}



	
	switch(estado)
	{
		case "parado":
			hspd = 0;
			vspd = 0;
			
				if (obj_pontos.monster == 0){
				sprite_index = spr_player_parado;
			}else
			{
				sprite_index = spr_player_true;	
			}
			image_speed = 0;
			
			if (vel_h != 0 || vel_v != 0)	estado = "movendo";	
			
				
			
		break;
		
		case "movendo":
			hspd = lengthdir_x(magnitude * spd, dir);
			vspd = lengthdir_y(magnitude * spd, dir);
			if (obj_pontos.monster == 0){
				sprite_index = spr_player_andando;
			}else
			{
				sprite_index = spr_player_true;	
			}
		
		image_speed = 4;
			if (vel_h == 0 && vel_v == 0)
			{
				estado = "parado";	
			}
			
			
		break;
		
	}

	

// ------------- COLISÃO ------------------- ///
	//Colisão Horizontal
	if (place_meeting(x + hspd, y, obj_colision))
	{
		//Se estou colidindo 
		while (!place_meeting (x + sign(hspd), y, obj_colision))
		{
			x += sign (hspd);	
		}
		//terminei meu laço de repetição, estou parado
		hspd = 0;
	}

	//Colisao Vertical
	if (place_meeting (x, y+vspd, obj_colision))
	{
		//Se estou colidindo 
		while (!place_meeting (x, y + sign (vspd), obj_colision))
		{
			y += sign (vspd);	
		}
		vspd = 0;
	}
	
	if (place_meeting(x + hspd, y, obj_lock))
	{
		//Se estou colidindo 
		while (!place_meeting (x + sign(hspd), y, obj_lock))
		{
			x += sign (hspd);	
		}
		//terminei meu laço de repetição, estou parado
		hspd = 0;
	}

	//Colisao Vertical
	if (place_meeting (x, y+vspd, obj_lock))
	{
		//Se estou colidindo 
		while (!place_meeting (x, y + sign (vspd), obj_lock))
		{
			y += sign (vspd);	
		}
		vspd = 0;
	}


	//x / y adicionado a suas respectivas direções.
	x += hspd;
	y += vspd;
	
	if (instance_place(x, y, obj_change))
	{
		parado = spr_player_true;
		andando = spr_player_true;
	}
	