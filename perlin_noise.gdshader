shader_type canvas_item;

// Random direction (arrow of length 1) for each grid corner
vec2 random_gradient(vec2 corner) {
	float random = fract(sin(dot(corner, vec2(12.9898, 78.233))) * 43758.5453); // 0 to 1
	float angle = random * 6.2831853; // 0 to a full circle
	return vec2(cos(angle), sin(angle));
}

// 2D Perlin noise: smooth values around 0
float perlin(vec2 p) {
	vec2 cell = floor(p); // which grid cell we are in
	vec2 f = fract(p);    // position inside the cell (0 to 1)

	// each corner: dot(its random direction, vector from the corner to us)
	float a = dot(random_gradient(cell + vec2(0.0, 0.0)), f - vec2(0.0, 0.0));
	float b = dot(random_gradient(cell + vec2(1.0, 0.0)), f - vec2(1.0, 0.0));
	float c = dot(random_gradient(cell + vec2(0.0, 1.0)), f - vec2(0.0, 1.0));
	float d = dot(random_gradient(cell + vec2(1.0, 1.0)), f - vec2(1.0, 1.0));

	// blend the 4 corners smoothly
	vec2 u = smoothstep(0.0, 1.0, f);
	return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

void fragment() {
	float n = perlin(UV * vec2(8.0, 6.0)); // 8 x 6 noise cells (same 4:3 shape as the rect)
	n = n * 0.5 + 0.5;                     // move it into the 0 to 1 range
	n = floor(n * 4.0) / 4.0;              // quantize: snap to 4 gray levels
	COLOR = vec4(vec3(n), 1.0);
}
