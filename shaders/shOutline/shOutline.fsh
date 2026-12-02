varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec2  u_texel;   // texel size of the texture page (texture_get_texel_width / height)
uniform float u_radius;  // stroke width in texels (2 px on screen = 2 / draw scale)
uniform float u_flash;   // 1 = the figure is solid white (hit flash); the stroke stays black

const int MAX_R = 6;     // loop bounds must be constant; keep >= the largest u_radius

void main() {
    vec4 c = texture2D(gm_BaseTexture, v_vTexcoord);
    float oa = 0.0;
    float r2 = u_radius * u_radius;
    for (int x = -MAX_R; x <= MAX_R; x++) {
        for (int y = -MAX_R; y <= MAX_R; y++) {
            vec2 o = vec2(float(x), float(y));
            if (dot(o, o) > r2) continue;
            oa = max(oa, texture2D(gm_BaseTexture, v_vTexcoord + o * u_texel).a);
        }
    }
    vec3 body = (u_flash > 0.5) ? vec3(1.0) : c.rgb * v_vColour.rgb;
    // soft edges of the figure blend into the black stroke; outside the figure the stroke is solid black
    gl_FragColor = vec4(mix(vec3(0.0), body, c.a), max(c.a, oa) * v_vColour.a);
}
