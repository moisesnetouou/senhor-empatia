/// @description Controla o funcionamento da sprite real
if (instance_place(x, y, obj_player) && sumir == 0)
{
	instance_create_layer (0,0, "Tran", obj_text2);
	sumir = 1;
}