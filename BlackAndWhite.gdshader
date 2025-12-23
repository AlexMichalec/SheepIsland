shader_type canvas_item;

uniform sampler2D screen_texture: hint_screen_texture;

uniform int rand_choose = 3;

void fragment() {
	vec4 screen_color = texture(screen_texture, SCREEN_UV);
	COLOR = screen_color;
	float ave_color = (screen_color.r + screen_color.g + screen_color.b)/3.0;
	//COLOR.rgb = vec3(ave_color,ave_color,ave_color);
	if (rand_choose == 0){
		COLOR.rgb = screen_color.rrr;
	}
	if(rand_choose == 1){
		COLOR.rgb = screen_color.ggg;
	}
	if(rand_choose == 2){
		COLOR.rgb = screen_color.bbb;
	}
	if(rand_choose == 3){
		COLOR.rgb = vec3(ave_color,ave_color,ave_color);
	}
}
