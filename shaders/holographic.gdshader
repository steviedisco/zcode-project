shader_type spatial;

// Holographic shader experiment 01
// Renders a translucent scanline surface with a fresnel rim glow,
// tuned for a dark background so the emissive terms read clearly.

group_uniforms Scanlines;
uniform float scanline_density : hint_range(2.0, 200.0) = 50.0;
uniform float scanline_intensity : hint_range(0.0, 2.0) = 0.7;
uniform float scroll_speed = 1.5;

group_uniforms Color;
uniform vec4 base_color : source_color = vec4(0.1, 0.8, 1.0, 0.25);
uniform vec4 rim_color : source_color = vec4(0.3, 0.9, 1.0, 1.0);

group_uniforms Fresnel;
uniform float fresnel_power : hint_range(0.5, 8.0) = 2.5;
uniform float fresnel_intensity : hint_range(0.0, 3.0) = 1.5;

void fragment() {
	// Fresnel term: brighter toward grazing angles (the silhouette rim).
	float fresnel = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), fresnel_power);

	// Scrolling horizontal scanlines in screen space.
	float scan = sin(UV.y * scanline_density * 3.14159 + TIME * scroll_speed) * 0.5 + 0.5;
	scan = pow(scan, 2.0);

	vec3 color = base_color.rgb + rim_color.rgb * fresnel * fresnel_intensity;
	color += rim_color.rgb * scan * scanline_intensity * 0.5;

	ALBEDO = color;
	ALPHA = clamp(base_color.a + fresnel * fresnel_intensity * 0.3 + scan * scanline_intensity * 0.1, 0.0, 1.0);
	EMISSION = rim_color.rgb * (fresnel * fresnel_intensity + scan * scanline_intensity * 0.5);
}
