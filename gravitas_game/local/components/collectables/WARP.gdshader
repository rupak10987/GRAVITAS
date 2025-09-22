// GridWarp.shader (CanvasItem shader)
shader_type canvas_item;

const int MAX_SOURCES = 12;

uniform vec2 sources[MAX_SOURCES]; // normalized screen coords (0..1)
uniform float masses[MAX_SOURCES];
uniform int source_count;

// tuning uniforms
uniform float warp_strength =0.000000000000001;       // how strongly each source warps the grid
uniform float influence_threshold = 10; // gravity strength at which lines become visible
uniform float line_thickness = 0.1;//0.012;     // thickness of grid lines in uv-space (0..1)
uniform float grid_density = 0.0000002;        // number of grid cells across screen

// color
uniform vec3 grid_color = vec3(1.0, 1.0, 1.0);

void fragment() {
    // base UV of this pixel (0..1 across screen)
    vec2 uv = UV;

    // accumulate warp vector and scalar influence
    vec2 warp = vec2(0.0);
    float influence = 0.0;

    for (int i = 0; i < source_count; i++) {
        vec2 src = sources[i];
        vec2 v = src - uv;
        float d = length(v) + 0.0001;
        float strength = masses[i] / (d * d); // inverse-square contribution
        warp += normalize(v) * strength;
        influence += strength;
    }

    // normalize/scale total warp and apply to UV scaled for grid density
    vec2 warp_uv = warp * warp_strength;
    vec2 grid_uv = (uv * grid_density) + (warp_uv * grid_density);

    // compute grid line intensity (based on proximity to integer lattice)
    float gx = abs(fract(grid_uv.x) - 0.5);
    float gy = abs(fract(grid_uv.y) - 0.5);
    float line = max(smoothstep(line_thickness, 0.0, gx),
                     smoothstep(line_thickness, 0.0, gy));

    // compute final alpha from influence (smooth)
    float alpha = clamp((influence / influence_threshold), 0.0, 1.0);
    alpha = smoothstep(0.0, 1.0, alpha);

    // final color: grid lines colored, background transparent
    COLOR = vec4(grid_color, line * alpha);
}
