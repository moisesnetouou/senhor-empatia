/// @description Insert description here
// You can write your code in this editor

keySpace = keyboard_check_pressed (vk_space);
pag_limite = array_length_1d(text) - 1;

if (keySpace)
{
	if(pag < pag_limite)
	{
		pag++;
	}
	else
	{
		instance_destroy();	
	}
}


