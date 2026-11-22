shader_type canvas_item;
render_mode unshaded, skip_vertex_transform;

global uniform float curvature;
global uniform float vignette_multiplier;

uniform sampler2D screen_texture: hint_screen_texture, filter_nearest, repeat_disable;

void fragment() {
	vec2 centered_uv = SCREEN_UV * 2.0 - 1.0;
	vec2 uv_offset = centered_uv.yx / curvature;
	vec2 warped_uv = centered_uv + (centered_uv * uv_offset * uv_offset);
	//vec2 warped_uv = centered_uv;
	vec3 cutoff = vec3(step(abs(warped_uv.x), 1.0) * step(abs(warped_uv.y), 1.0));

	vec3 scanlines = vec3(sin(2.0 * warped_uv.y * 135.0 - (TIME * 10.0)) * 0.05 + 1.0);
	
	vec3 vignette = vec3(length(pow(abs(centered_uv), vec2(4.0)) / 3.0));
	
	vec3 screen_color = texture(screen_texture,(warped_uv + 1.0) / 2.0).rgb * cutoff * scanlines;
	screen_color -= vignette * vignette_multiplier;
	
	COLOR = vec4(screen_color, 1.0);
}
