if (room == rm_fim)
{
	var enter = keyboard_check_released (vk_enter);

	if (enter && !escolha)
	{
		escolha = true;
		switch(sel)
		{
			case 0:
				alarm[0] = room_speed;
			
			break;
			
		}
	
	}
}

