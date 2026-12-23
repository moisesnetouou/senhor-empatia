/// @description Configuração

var distancia = point_distance (x,y, obj_player.x, obj_player.y);
 
if (distancia <= visao && !instance_place(x, y, obj_colision))
{
	direction = point_direction (x,y, obj_player.x, obj_player.y);
	speed = 2;
	if (obj_pontos.monster == 0)
	{
		sprite_index = atacando;
	}else
	{
		sprite_index = spr_inimigo_true;	
	}
	
	if (espera == 0){
		audio_play_sound(grunido,1, false);
		espera = 1;
	}
	else
	{
			
		audio_destroy_stream(snd_roar_1);
		
	}

}
else
{
	speed = 0
	espera = 0;
}

if (distancia > visao)
{	
	if (obj_pontos.monster == 0)
	{
		sprite_index = parado;	
	}
	else
	{
		sprite_index = spr_inimigo_true;	
	}
}


///Morrendo ao levar tiro
var tiro = instance_place (x,y, obj_tiro);
if (tiro)
{	
	vida--;
	
	instance_destroy(tiro);
	if (vida <= 0)
	{
		instance_destroy();	
	}
}