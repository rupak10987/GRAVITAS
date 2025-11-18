shader_type canvas_item;

// radius in UV units (0.0 to 0.5 fits inside the sprite)
uniform float radius = 0.3;
uniform float fade = 1;
// thickness of the ring outline
uniform float thickness = 0.02;
uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;

void fragment() {
    // distance from UV center (0.5, 0.5)
    float dist = length(UV - vec2(0.5));
	vec2 center = vec2(0.5);
    // draw ring using smooth steps
    float inner = radius - thickness;
    float outer = radius + thickness;

    float ring = smoothstep(inner, radius, dist) * (1.0 - smoothstep(radius, outer, dist)) *fade;
	float distortion_strength = 0.009;
	vec4 col = vec4(vec3(1,1,1), ring);
    COLOR = col;
}
