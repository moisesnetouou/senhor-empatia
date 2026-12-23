
if (!escuro)
{
	alpha += .005;	
}
else
{
	alpha -= .005;	
	
}


if (alpha >= 1 && !escuro) //maior que 1 e nao troquei de room
{
	room_goto(destino);
}


