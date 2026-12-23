/// @description Lidamos com a Surface

//Precisa checar se ela existe
if (!surface_exists(surf)) //Se nao existe
{		
	//Cria denovo
	surf = surface_create(w, h);
	//Definir que quero desenhar n a superficie
	surface_set_target(surf); //Vou desenhar na superficie
	//Limpa a superficie //nao obrigatorio
	draw_clear_alpha(c_black, 0); 
	//Terminei de desenhar, nao precisa mais
	surface_reset_target(); //Voltando à superficie	padrão
}
else //Já existe a superficie criada
{
	//Desenhar nela
	draw_surface(surf, 0,0); //Desenha no começo da room
	//SUPERFICIES OCUPAM MEMORIA
}