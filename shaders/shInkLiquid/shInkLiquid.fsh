// The ink flask's bowl (F395, docs/mockups/ink-hud-options.html option 1): draw_ink_flask draws one rectangle over the
// bowl, and this paints the glass, the ink in it and the rim. The ink is "A. Warped ink" of docs/mockups/ink-liquid.html
// (domain-warped noise lit like a wet surface) kept to a narrow range of tones. The level rises with your ink in equal
// steps of height; the surface tilts and ripples only while it moves (u_slosh).
#ifdef GL_ES
precision highp float; // the noise hashes large numbers: the web build must not drop to mediump
#endif
varying vec2 v_pos;
varying vec4 v_vColour;

uniform float u_cx;       // the bowl's centre and radius, in GUI pixels
uniform float u_cy;
uniform float u_r;
uniform float u_max;      // the most ink the flask holds
uniform float u_fill;     // the ink level, eased (oCombat ink_bar_x), 0 to u_max
uniform float u_slosh;    // decoration: a tilt and ripple while the level moves
uniform float u_time;     // seconds, kept small
uniform float u_amount;   // your ink, for the spend preview
uniform float u_preview;  // ink a hovered action would spend: that much at the top of the ink flickers
uniform float u_blink;    // 0..1
uniform float u_glow;     // 0..1: the ink view is open, the ink a touch brighter
uniform vec3 u_ring;      // the rim's colour

float hash(vec2 p) { p = fract(p * vec2(123.34, 456.21)); p += dot(p, p + 45.32); return fract(p.x * p.y); }
float vnoise(vec2 p) {
	vec2 i = floor(p), f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
}
float fbm(vec2 p) {
	float a = 0.5, s = 0.0;
	for (int i = 0; i < 4; i++) { s += a * vnoise(p); p = p * 2.03 + vec2(17.1, 9.7); a *= 0.5; }
	return s;
}
// the height (y) the ink reaches at a level v
float levelY(float v) { return u_cy + u_r - 2.0 * u_r * clamp(v / u_max, 0.0, 1.0); }

void main()
{
	vec2 x = v_pos;
	vec2 d = x - vec2(u_cx, u_cy);
	float sd = length(d) - u_r;                    // inside the glass below 0
	float outer = sd - 5.0;                        // the rim is 5 px of glass round it
	if (outer > 1.0) discard;

	// the surface: flat at rest, tipped and rippling while the level moves
	float tilt = u_slosh * 0.16 * sin(u_time * 4.0);
	float ys = levelY(u_fill) + d.x * tilt + u_slosh * 5.0 * sin(d.x * 0.06 + u_time * 6.0) + 1.2 * sin(d.x * 0.03 + u_time * 1.3);
	float filled = (u_fill <= 0.01) ? 0.0 : smoothstep(-1.0, 1.0, x.y - ys);

	// empty glass, darker toward its edge
	vec3 glass = vec3(0.17, 0.14, 0.13) * (0.85 + 0.15 * smoothstep(-30.0, -2.0, sd));

	// A. warped ink: folds of noise, lit from the top left
	vec2 p = x / 70.0;
	float t = u_time;
	vec2 q = vec2(fbm(p * 2.0 + t * 0.08), fbm(p * 2.0 + vec2(5.2, 1.3) - t * 0.10));
	vec2 r = vec2(fbm(p * 2.0 + 3.0 * q + vec2(1.7, 9.2) + t * 0.13), fbm(p * 2.0 + 3.0 * q + vec2(8.3, 2.8) - t * 0.11));
	float h = fbm(p * 2.0 + 3.0 * r);
	float e = 0.02;
	vec2 q2 = vec2(fbm((p + vec2(e, 0.0)) * 2.0 + 3.0 * r), fbm((p + vec2(0.0, e)) * 2.0 + 3.0 * r));
	vec2 n = normalize(vec2(h - q2.x, h - q2.y) + 1e-4);
	float spec = pow(max(dot(n, normalize(vec2(-0.6, 0.8))), 0.0) * smoothstep(0.25, 0.7, h), 3.0);
	float s = clamp(smoothstep(0.2, 0.85, h) * 0.85 + spec * 0.45, 0.0, 1.0);
	vec3 dark = vec3(0.15, 0.17, 0.40);
	vec3 ink = mix(dark, dark * 1.6, s);
	ink += u_glow * vec3(0.04, 0.05, 0.12);

	// what a hovered action would spend: the top of the ink flickers toward parchment
	if (u_preview > 0.0) {
		float ya = levelY(u_amount), yb = levelY(u_amount - u_preview);
		if (x.y > ya && x.y < yb) ink = mix(ink, vec3(0.93, 0.88, 0.74), 0.7 * u_blink);
	}
	ink *= 0.75 + 0.25 * smoothstep(-26.0, -2.0, sd); // deeper toward the glass
	// a bright line where the surface meets the air
	float hl = smoothstep(3.0, 0.0, abs(x.y - ys)) * step(0.01, u_fill) * step(u_fill, u_max - 0.01);
	ink += hl * vec3(0.16, 0.18, 0.34);

	vec3 col = mix(glass, ink, filled);
	float inside = smoothstep(0.8, -0.8, sd);
	col = mix(u_ring, col, inside);
	gl_FragColor = vec4(col, smoothstep(1.0, -0.5, outer));
}
