shader_type canvas_item;

uniform float amount : hint_range(0.0, 1.0) = 1.0;

varying vec4 modulate_color;

void vertex() {
	modulate_color = COLOR;
}

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float gray = dot(tex.rgb, vec3(0.299, 0.587, 0.114));
	vec3 rgb = mix(tex.rgb, vec3(gray), amount);
	COLOR = vec4(rgb, tex.a) * modulate_color;
}