shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_linear_mipmap;
uniform vec2 blur_velocity = vec2(0.0, 0.0);
uniform int samples = 8;

void fragment() {
	vec2 uv = SCREEN_UV;
	vec4 col = vec4(0.0);
	float f_samples = float(samples);
	for (int i = 0; i < samples; i++) {
		float t = (float(i) / (f_samples - 1.0)) - 0.5;
		col += texture(screen_texture, clamp(uv + blur_velocity * t, vec2(0.001), vec2(0.999)));
	}
	COLOR = col / f_samples;
}
