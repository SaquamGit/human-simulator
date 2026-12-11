shader_type canvas_item;

uniform float intensity : hint_range(0.0, 1.0) = 0.0;
uniform float grain_size = 10.0;
uniform float grain_speed = 24.0;

float rand(vec3 p) {
	return fract(sin(dot(p, vec3(12.9898, 78.233, 37.719))) * 43758.5453);
}

void fragment() {
	vec2 pixel = floor(FRAGCOORD.xy / grain_size);
	float frame = floor(TIME * grain_speed);
	float n = rand(vec3(pixel, frame));
	vec3 color = vec3(0.0);
	if (n < 0.2) {
		color = vec3(0.0, 1.0, 1.0);
	}
	else if (n < 0.4) {
		color = vec3(1.0, 0.0, 1.0);
	}
	else if (n < 0.6) {
		color = vec3(1.0, 1.0, 0.0);
	}
	else if (n < 0.8) {
		color = vec3(0.4, 0.0, 1.0);
	}
	else {
		color = vec3(0.0, 0.3, 1.0);
	}
	COLOR = vec4(color, intensity * 0.65);
}
