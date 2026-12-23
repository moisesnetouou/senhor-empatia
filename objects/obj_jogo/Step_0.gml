if (room == rm_inicio){
	var enter = keyboard_check_released (vk_enter);

	if (enter && !escolha)
	{
		escolha = true;
		switch(sel)
		{
			case 0:
				var trans = instance_create_layer(0,0, "Tran", obj_tran);
				trans.destino = rm_game;
			
			break;
			
			case 1:
				alarm[0] = room_speed;
			break;
		}
	
	}
}

if (room == rm_game)
{
	if (obj_pontos.inimigos <= 0)
	{	
		var trans = instance_create_layer(0,0, "Tran", obj_tran);
				trans.destino = rm_fim;
		
	}
}

