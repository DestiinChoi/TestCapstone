shader_type canvas_item;

uniform sampler2D emission_texture;
uniform vec4 glow_color = vec4(1.0);

void fragment() {
	vec4 current_color = texture(TEXTURE,UV);
	vec4 emmision_color = texture(emission_texture, UV);
	
	if(emmision_color.r > 0.00)
	{
		COLOR = (emmision_color + glow_color);
	}
	else
	{
		COLOR = current_color;
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
