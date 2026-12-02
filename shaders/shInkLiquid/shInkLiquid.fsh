// The ink pips (Jared, 2026-12-03): one rectangle over the row, and this draws every pill window in it: the glass, the ink
// behind it and the ring. The ink is "A. Warped ink" of docs/mockups/ink-liquid.html (domain-warped noise lit like a wet
// surface) kept to a narrow range of tones: the lightest part is only about 50% brighter than the darkest. The pips are
// solid, each exactly full or empty unless the ink is on its way; the noise is continuous across the whole bar.
#ifdef GL_ES
precision highp float; // the noise hashes large numbers: the web build must not drop to mediump
#endif
varying vec2 v_pos;
varying vec4 v_vColour;

uniform float u_left;     // x of the first pip's cell
uniform float u_cy;       // y of the row's middle
uniform float u_pitch;    // a pip's cell width
uniform float u_gap;      // extra gap after each group of u_per pips
uniform float u_per;      // pips per group (one intent rewrite's worth of ink)
uniform float u_w;        // a window's width and height, and its corner radius
uniform float u_h;
uniform float u_rc;
uniform float u_max;      // how many pips
uniform float u_fill;     // the ink level, eased (oCombat ink_bar_x): pip i is full when this is past i + 1
uniform float u_slosh;    // decoration: a tilt and ripple in the pip that is filling
uniform float u_time;     // seconds, kept small
uniform float u_amount;   // your ink, for the spend preview
uniform float u_preview;  // the last u_preview filled pips flicker (what a hovered action would spend)
uniform float u_blink;    // 0..1
uniform vec3 u_ring;      // the ring's colour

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
float sdBox(vec2 p, vec2 b, float r) {
	vec2 q = abs(p) - b + r;
	return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;
}

void main()
{
	vec2 x = v_pos;
	float stride = u_per * u_pitch + u_gap;
	float gx = x.x - u_left;
	if (gx < 0.0) discard;
	float grp = floor(gx / stride);
	float within = gx - grp * stride;
	float slot = floor(within / u_pitch);
	if (slot >= u_per) discard;                       // the gap between groups
	float idx = grp * u_per + slot;
	if (idx >= u_max) discard;
	float cx = u_left + grp * stride + (slot + 0.5) * u_pitch;
	vec2 loc = vec2(x.x - cx, x.y - u_cy);
	float sd = sdBox(loc, vec2(u_w * 0.5, u_h * 0.5), u_rc);
	float outer = sdBox(loc, vec2(u_w * 0.5 + 3.0, u_h * 0.5 + 3.0), u_rc + 3.0);
	if (outer > 1.0) discard;

	// a pip is empty or full unless the ink is on its way
	float f = clamp(u_fill - idx, 0.0, 1.0);
	if (f < 0.03) f = 0.0; else if (f > 0.97) f = 1.0;

	vec3 col = vec3(0.094, 0.11, 0.173);              // the glass
	float edgeLine = 0.0;
	if (f > 0.0) {
		float amp = (f < 1.0) ? (1.5 + min(5.0, abs(u_slosh) * 6.0)) * 4.0 * f * (1.0 - f) : 0.0; // the edge only waves while it moves
		float xe = (cx - u_w * 0.5) + f * u_w + amp * sin(x.y * 0.3 + u_time * 7.0) + u_slosh * loc.y * 0.6;
		float filled = (f >= 1.0) ? 1.0 : smoothstep(1.5, -1.5, x.x - xe);
		// A. warped ink: folds of noise, lit from the top left
		vec2 p = x / 70.0;
		p.x += u_slosh * 0.35 * sin(u_time * 3.1 + x.y * 0.05);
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
		vec3 light = dark * 1.5;                       // only about 50% between the darkest and lightest
		vec3 ink = mix(dark, light, s);
		if (idx < u_amount && idx >= u_amount - u_preview) ink = mix(ink, vec3(1.0), 0.65 * u_blink);   // what a hovered action would spend
		ink *= 0.8 + 0.2 * smoothstep(-12.0, -1.0, sd); // sits in its window
		col = mix(col, ink, filled);
		if (f < 1.0) edgeLine = smoothstep(2.5, 0.0, abs(x.x - xe)) * 0.5;
	}
	col += vec3(0.45, 0.47, 0.6) * edgeLine * smoothstep(0.5, -0.5, sd);
	float inside = smoothstep(0.8, -0.8, sd);
	col = mix(vec3(0.0), col, inside);                 // black round the window
	float ring = smoothstep(2.2, 0.0, abs(sd + 1.2));
	col = mix(col, u_ring, ring * ((f >= 1.0) ? 0.9 : 0.5));
	gl_FragColor = vec4(col, smoothstep(1.0, -0.5, outer));
}
