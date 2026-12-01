shader_type canvas_item;
// Recorta la imagen en un círculo con borde dorado. Se usa en las fotos de los créditos.

uniform float radius = 0.46;
uniform float border = 0.025;
uniform vec4 border_color : source_color = vec4(0.85, 0.7, 0.4, 1.0);

void fragment() {
	float d = distance(UV, vec2(0.5));
	float edge = fwidth(d);
	vec4 photo = texture(TEXTURE, UV);
	vec4 color = mix(photo, border_color, smoothstep(radius - border - edge, radius - border, d));
	color.a *= 1.0 - smoothstep(radius - edge, radius, d);
	COLOR = color;
}
