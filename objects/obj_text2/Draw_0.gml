 /// @description Insert description here
// You can write your code in this editor


var xx =		camera_get_view_x(view_camera[0]);
var yy =		camera_get_view_y (view_camera[0]);
var view_w =	camera_get_view_width(view_camera[0]);
var view_h =	camera_get_view_height(view_camera[0]);
var caixa_w = sprite_get_width(spr_text_box);
var caixa_h = sprite_get_height(spr_text_box);

var tam_w = tam_inicio/caixa_w;
var tam_h = tam_inicio/caixa_w;
tam_inicio = lerp(tam_inicio, caixa_w,0.05 );

//Desenhando a sprite
draw_sprite_ext(spr_text_box, 0, xx+25, yy +view_h - caixa_h, tam_w, tam_h, 0, c_white, 1);


//Configurando escrita do texto
texto_atual =	string_copy(text[pag], 1, ind);
texto_limite = string_length(text[pag]);
if (ind < texto_limite)
{
	ind++;		
}

//Separação
sep = string_height(text[pag]);

//Desenhando o texto
draw_set_font(fnt_texto);
draw_text_ext(xx + 400,yy + view_h - caixa_h + margem,texto_atual, sep, caixa_w  );



draw_set_font(-1);