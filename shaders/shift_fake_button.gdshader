shader_type canvas_item;

uniform sampler2D target: hint_default_black, filter_nearest;
uniform float tiles_x: hint_range(1.0, 20.0, 1.0) = 10.0;
uniform float phase_x: hint_range(0.0, 1.0, 0.01) = 0.0;
uniform float tiles_y: hint_range(1.0, 20.0, 1.0) = 4.0;
uniform float phase_y: hint_range(0.0, 1.0, 0.01) = 0.0;
uniform vec4 back_color: source_color = vec4(0.3, 0.3, 0.3, 1.0);

uniform sampler2D screen_texture: hint_screen_texture;

vec2 rotate_xy(vec2 uv, float angle_x, float angle_y) {
	vec3 result = inverse(mat3(
		vec3(cos(angle_y), 0.0, -sin(angle_y)),
		vec3(0.0, cos(angle_x), -sin(angle_x)),
		vec3(0.0, 0.0, 8.0)
	)) * vec3(uv - 0.5, 8.0);
	return result.xy / result.z + 0.5;
}

void fragment() {
	vec2 uv = UV;
	uv.x *= tiles_x;
	uv.y *= tiles_y;
	float tile_id_x = floor(uv.x) / tiles_x;
	float tile_id_y = floor(uv.y) / tiles_y;

	float angle_x = clamp(phase_x - tile_id_x * 0.5, 0.0, 1.0) * TAU;
	float angle_y = clamp(phase_y - tile_id_y * 0.5, 0.0, 1.0) * TAU;
	angle_x = clamp(angle_x, 0.0, PI);
	angle_y = clamp(angle_y, 0.0, PI);

	uv = rotate_xy(fract(uv), angle_y, angle_x);

	bool flipped_x = angle_x > PI / 2.0;
	bool flipped_y = angle_y > PI / 2.0;
	if (flipped_x) uv.x = 1.0 - uv.x;
	if (flipped_y) uv.y = 1.0 - uv.y;

	float flip = (flipped_x != flipped_y) ? 1.0 : 0.0;

	vec4 color = back_color;
	if (uv.x >= 0.0 && uv.x <= 1.0 && uv.y >= 0.0 && uv.y <= 1.0) {
		uv.x /= tiles_x;
		uv.x += tile_id_x;
		uv.y /= tiles_y;
		uv.y += tile_id_y;
		color = mix(texture(TEXTURE, uv), texture(target, uv), flip);
	}
	COLOR = color;
}