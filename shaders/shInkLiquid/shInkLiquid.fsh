// The inkwell (F403): draw_ink_pot draws one rectangle over the pot, and this paints it as clear glass (draw_inkwell's
// body and neck, a dark rim) with the ink inside the body, so the only blue is the ink (Jared,
// 2026-12-03). The ink is "A. Warped ink" of docs/mockups/ink-liquid.html (domain-warped noise lit like a wet surface)
// kept to a narrow range of tones. The level rises with your ink in equal steps of height; the surface tips and ripples
// only while it moves (u_slosh).
#ifdef GL_ES
precision highp float; // the noise hashes large numbers: the web build must not drop to mediump
#endif
varying vec2 v_pos;
varying vec4 v_vColour;

uniform float u_cx;       // the pot's middle and scale, as draw_inkwell takes them
uniform float u_cy;
uniform float u_s;
uniform float u_max;      // the most ink it holds
uniform float u_fill;     // the ink level, eased (oCombat ink_bar_x), 0 to u_max
uniform float u_slosh;    // decoration: a tilt and ripple while the level moves
uniform float u_time;     // seconds, kept small
uniform float u_amount;   // your ink, for the spend preview
uniform float u_preview;  // ink a hovered action would spend: that much at the top of the ink flickers
uniform float u_blink;    // 0..1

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
// the height (y) the ink reaches at a level v, inside the body's glass
float levelY(float v) {
	float bottom = u_cy + 21.0 * u_s, top = u_cy - 5.0 * u_s;
	return bottom - (bottom - top) * clamp(v / u_max, 0.0, 1.0);
}

void main()
{
	vec2 x = v_pos;
	vec2 c = vec2(u_cx, u_cy);
	// draw_inkwell's shapes: the body (x +-25, y -8..24, corners 14) and the neck (x +-12, y -20..-4, corners 5)
	float body = sdBox(x - (c + vec2(0.0, 8.0 * u_s)), vec2(25.0, 16.0) * u_s, 14.0 * u_s);
	float neck = sdBox(x - (c + vec2(0.0, -12.0 * u_s)), vec2(12.0, 8.0) * u_s, 5.0 * u_s);
	float sd = min(body, neck);
	if (sd > 1.5) discard;
	float inner = body + 3.0 * u_s; // the ink stays inside the body's glass

	// clear glass: a faint tint inside
	vec3 col = vec3(1.0);
	float a = 0.12 * smoothstep(0.8, -0.8, sd);

	// the ink
	float tilt = u_slosh * 0.14 * sin(u_time * 4.0);
	float ys = levelY(u_fill) + (x.x - u_cx) * tilt + u_slosh * 4.0 * sin((x.x - u_cx) * 0.08 + u_time * 6.0) + 0.8 * sin((x.x - u_cx) * 0.05 + u_time * 1.3);
	float filled = (u_fill <= 0.01) ? 0.0 : smoothstep(-1.0, 1.0, x.y - ys) * smoothstep(0.8, -0.8, inner);
	if (filled > 0.0) {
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
		// what a hovered action would spend: the top of the ink flickers toward parchment
		if (u_preview > 0.0) {
			float ya = levelY(u_amount), yb = levelY(u_amount - u_preview);
			if (x.y > ya && x.y < yb) ink = mix(ink, vec3(0.93, 0.88, 0.74), 0.7 * u_blink);
		}
		ink *= 0.8 + 0.2 * smoothstep(-14.0, -1.0, inner); // deeper toward the glass
		float hl = smoothstep(2.5, 0.0, abs(x.y - ys)) * step(u_fill, u_max - 0.01);
		ink += hl * vec3(0.16, 0.18, 0.34);
		col = mix(col, ink, filled);
		a = mix(a, 0.95, filled);
	}

	// a shine down the left of the body, and a dark rim round the whole pot (Jared, 2026-12-03: dark, not white)
	float shine = smoothstep(1.0, -1.0, sdBox(x - (c + vec2(-15.0 * u_s, 5.0 * u_s)), vec2(2.5, 7.0) * u_s, 2.5 * u_s));
	col = mix(col, vec3(1.0), shine * 0.6);
	a = max(a, shine * 0.35);
	float rim = smoothstep(3.4, 2.4, abs(sd + 2.2));   // about 2.5x as thick as it was (Jared, 2026-12-03)
	col = mix(col, vec3(0.11, 0.08, 0.06), rim);
	a = max(a, rim * 0.95);
	gl_FragColor = vec4(col, a);
}
