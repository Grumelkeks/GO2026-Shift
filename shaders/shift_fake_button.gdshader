shader_type canvas_item;

uniform sampler2D target: hint_default_black, filter_nearest;
uniform float tiles: hint_range(1.0, 20.0, 1.0) = 10.0;
uniform float phase: hint_range(0.0, 1.0, 0.01) = 0.0;
uniform vec4 back_color: source_color = vec4(0.3, 0.3, 0.3, 1.0);

uniform sampler2D screen_texture: hint_screen_texture;

vec2 rotate_y(vec2 uv, float angle) {
	vec3 result = inverse(mat3(
		vec3(cos(angle), 0.0, -sin(angle)),
		vec3(0.0, 1.0, 0.0),
		vec3(0.0, 0.0, 8.0)
	)) * vec3(uv - 0.5, 8.0);
	return result.xy / result.z + 0.5;
}

void fragment() {
	vec2 uv = UV;
	uv.x *= tiles;
	float tile_id = floor(uv.x) / tiles;
	float angle = clamp(phase - tile_id * 0.5, 0.0, 1.0) * TAU;
	angle = clamp(angle, 0.0, PI);
	float flip = 0.0;
	uv = rotate_y(fract(uv), angle);
	if (angle > PI / 2.0) {
		flip = 1.0;
		uv.x = 1.0 - uv.x;
	}
	vec4 color = back_color;
	if (uv.x >= 0.0 && uv.x <= 1.0 && uv.y >= 0.0 && uv.y <= 1.0) {
		uv.x /= tiles;
		uv.x += tile_id;
		color = mix(texture(TEXTURE, uv), texture(target, uv), flip);
	}
	COLOR = color;
}