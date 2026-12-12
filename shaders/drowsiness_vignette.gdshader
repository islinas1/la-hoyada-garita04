shader_type canvas_item;

uniform float intensity : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	vec2 centered = SCREEN_UV - vec2(0.5);
	float d = length(centered) * 1.6;
	float edge = smoothstep(1.0 - intensity, 1.2 - intensity * 0.6, d);
	float dark = max(edge, intensity * intensity * 0.85);
	COLOR = vec4(0.0, 0.0, 0.0, dark);
}