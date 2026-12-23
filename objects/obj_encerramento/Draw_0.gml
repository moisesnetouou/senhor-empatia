
keyUpS = keyboard_check_pressed (vk_up);
keyDownS = keyboard_check_pressed (vk_down);

//So quero mostar as opções na room inicio
if (room == rm_inicio){


//Desenhar o texto
//Numero de opções
		var n = array_length_1d(opcoes);
		var h = string_height(opcoes[0]) * 1.5;

		//Alternando entre as opções
		if (keyUpS)
		{
			if (sel > 0)
			{
				sel--;	
			}else
			{
				sel = n - 1;	
			}
			
		}
		
		if (keyDownS)
		{
			if (sel < n-1)
			{
				sel++;	
			}else
			{
				sel = 0;	
			}
			
		}


		for (var i = 0; i < n; i++)
		{
			
			//Mudando as cores
			if (sel == i)
			{
				cor = c_red;
				cor2 = c_green;
				espaco =  -10;
			}else
			{
				cor = c_white;
				cor2 = c_black;
				espaco = 0;
			}
			
			draw_set_font(fnt_inicio);
	
			draw_set_halign(fa_center);
	
			//Desenhando as opções - sombras
			draw_set_color(cor2);
			draw_text (room_width/2 + 2 + espaco,room_height/ 2 + 2 +  i * h, opcoes[i]);
		
			
			//Desenhando as opções - frente
			draw_set_color (cor);
			draw_text (room_width/2 + espaco,room_height / 2 +  i * h, opcoes[i]);
		
	
	
		}
		
}