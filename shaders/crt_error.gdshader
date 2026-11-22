shader_type canvas_item;
render_mode unshaded, skip_vertex_transform;

/*
	Glitch Effect Shader by Yui Kinomoto @arlez80
	Heavily modified by Grumelkeks
*/

uniform bool active = false;
uniform float shake_fps : hint_range(0.1, 60.0) = 15.0;

// 振動の強さ
uniform float shake_power = 0.03;
// 振動ブロックサイズ
uniform float shake_block_size = 30.5;
// 色の分離率
uniform float shake_color_rate : hint_range( 0.0, 1.0 ) = 0.01;

uniform float curvature : hint_range(0.1, 8.0, 0.1) = 2.5;

uniform float vignette_start : hint_range(0.0, 1.0, 0.01) = 0.8;
uniform float vignette_strength : hint_range(0.0, 4.0, 0.05) = 1.0;
uniform float corner_radius : hint_range(0.0, 0.5, 0.01) = 0.2;

uniform sampler2D SCREEN_TEXTURE: hint_screen_texture, filter_nearest, repeat_disable;

float random( float seed )
{
	return fract( 543.2543 * sin( dot( vec2( seed, seed ), vec2( 3525.46, -54.3415 ) ) ) );
}

void fragment() {
	vec2 centered_uv = SCREEN_UV * 2.0 - 1.0;
	vec2 uv_offset = centered_uv.yx / curvature;
	vec2 warped_uv = centered_uv + (centered_uv * uv_offset * uv_offset);
	vec2 sample_uv = (warped_uv + 1.0) / 2.0;
	
	float aspect = SCREEN_PIXEL_SIZE.y / SCREEN_PIXEL_SIZE.x;
	vec2 half_size = vec2(aspect, 1.0);
	vec2 q = abs(warped_uv) * vec2(aspect, 1.0) - half_size + corner_radius;
	float sdf = length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - corner_radius;
	
	float cutoff = step(sdf, 0.0);
	
	float width = max(1.0 - vignette_start, 0.001);
	float t = clamp(1.0 + sdf / width, 0.0, 1.0);
	float vignette = smoothstep(0.0, 1.0, clamp(t * vignette_strength, 0.0, 1.0));
	
	float scanlines = sin(2.0 * warped_uv.y * 135.0 - (TIME * 10.0)) * 0.05 + 1.0;

	vec3 screen_color;

	if (active) {
		float stepped_time = floor(TIME * shake_fps) / shake_fps;
		sample_uv.x += (
			random(trunc(SCREEN_UV.y * shake_block_size) / shake_block_size + stepped_time) - 0.5
		) * shake_power;

		screen_color = vec3(
			texture(SCREEN_TEXTURE, sample_uv + vec2(shake_color_rate, 0.0)).r,
			texture(SCREEN_TEXTURE, sample_uv).g,
			texture(SCREEN_TEXTURE, sample_uv - vec2(shake_color_rate, 0.0)).b
		);
	} else {
		screen_color = texture(SCREEN_TEXTURE, sample_uv).rgb;
	}

	screen_color *= cutoff * scanlines * (1.0 - vignette);

	COLOR = vec4(screen_color, 1.0);
}
