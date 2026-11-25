// Cores: faceted geometric blocks, each its own shape, with brass weights set where the dice land (the weight sits on the
// side the core favours, like a lump of lead drilled into a die). Blue-grey for the neutral cores, teal for the alignment
// ones (as in the game's rarity-free core icons). Drawn from kit.js; build.js puts them on their own contact sheet.
const { P, mix, shade, light, OUTLINE } = require('./kit');

// a weight on corner i of the block (weights always sit where the facet lines meet, never loose on a face)
const at = (pts, i, r) => [pts[i][0], pts[i][1], r];
const NEUTRAL = mix(P.block, P.slate, 0.38);
const TEAL = P.heal;

// a regular polygon (n sides, radii rx and ry, first corner at angle rot) round (cx, cy)
function rp(n, rx, ry, rot = -90, cx = 128, cy = 120) {
	const pts = [];
	for (let i = 0; i < n; i++) { const a = (rot + 360 * i / n) * Math.PI / 180; pts.push([+(cx + Math.cos(a) * rx).toFixed(1), +(cy + Math.sin(a) * ry).toFixed(1)]); }
	return pts;
}

// a faceted block: a triangle per edge from the middle, lit from the top left, then one outline; weights are brass lumps
function gem(k, pts, base, weights = []) {
	if (k.sil) k.poly(pts, base, { shade: false });
	else {
		const n = pts.length;
		const c = [pts.reduce((s, p) => s + p[0], 0) / n, pts.reduce((s, p) => s + p[1], 0) / n];
		for (let i = 0; i < n; i++) {
			const p = pts[i], q = pts[(i + 1) % n];
			let mx = (p[0] + q[0]) / 2 - c[0], my = (p[1] + q[1]) / 2 - c[1];
			const l = Math.hypot(mx, my) || 1;
			const d = (mx * -0.7 + my * -0.7) / l; // 1 facing the light (top left), -1 away
			const tone = d > 0.3 ? light(base) : (d < -0.3 ? shade(base) : base);
			k.raw(`<polygon points="${c.join(',')} ${p.join(',')} ${q.join(',')}" fill="${tone}" stroke="${P.ink_soft}" stroke-width="4" stroke-linejoin="round"/>`);
		}
		k.raw(`<polygon points="${pts.map(p => p.join(',')).join(' ')}" fill="none" stroke="${P.ink}" stroke-width="${OUTLINE}" stroke-linejoin="round"/>`);
	}
	for (const [x, y, r] of weights) k.circle(x, y, r, P.brass);
}

module.exports = {
	core_weighted(k) { const p = rp(6, 82, 74, -60); gem(k, p, NEUTRAL, [at(p, 2, 22)]); k.ground(128, 214, 76, 10); },
	core_loaded(k) { const p = rp(8, 82, 82, -67.5); gem(k, p, TEAL, [at(p, 1, 20), at(p, 2, 26)]); k.ground(128, 214, 76, 10); },
	core_edge(k) { const p = rp(6, 96, 58, 0); gem(k, p, NEUTRAL, [at(p, 0, 20), at(p, 3, 20)]); k.ground(128, 190, 80, 10); },
	core_binary(k) { const p = [[128, 30], [192, 120], [128, 210], [64, 120]]; gem(k, p, TEAL, [at(p, 1, 18), at(p, 3, 18)]); k.ground(128, 224, 62, 10); },
	core_bell(k) { gem(k, [[128, 36], [160, 68], [174, 138], [204, 190], [52, 190], [82, 138], [96, 68]], NEUTRAL, [[128, 176, 24]]); k.ground(128, 216, 80, 10); },
	core_dome(k) { gem(k, [[52, 178], [52, 128], [68, 84], [128, 50], [188, 84], [204, 128], [204, 178]], TEAL, [[128, 118, 26]]); k.ground(128, 206, 80, 10); },
	core_odd(k) { const p = rp(3, 92, 92, -90, 128, 136); gem(k, p, NEUTRAL, [at(p, 0, 15), at(p, 1, 15), at(p, 2, 15)]); k.ground(128, 214, 80, 10); },
	core_even(k) { const p = rp(4, 76, 76, -45); gem(k, p, TEAL, [at(p, 1, 15), at(p, 2, 15), at(p, 3, 15)]); k.ground(128, 208, 70, 10); },
	core_dual(k) { const p = rp(5, 82, 78, -90); gem(k, p, NEUTRAL, [at(p, 4, 18), at(p, 1, 18)]); k.ground(128, 208, 74, 10); },
	core_tower(k) { const p = [[88, 30], [168, 30], [182, 46], [182, 200], [168, 214], [88, 214], [74, 200], [74, 46]]; gem(k, p, TEAL, [at(p, 2, 16), at(p, 6, 16)]); k.ground(128, 226, 60, 10); },
	core_lodestone(k) {
		gem(k, rp(7, 84, 84, -90), TEAL);
		k.line('M100,88 L100,126 A28,28 0 0 0 156,126 L156,88', P.attack, 14);
		k.rect(90, 74, 20, 18, 3, P.paper_hi, { shade: false });
		k.rect(146, 74, 20, 18, 3, P.paper_hi, { shade: false });
		k.ground(128, 214, 76, 10);
	},
	core_compass(k) {
		const star = [];
		for (let i = 0; i < 16; i++) { const a = (-90 + 22.5 * i) * Math.PI / 180, r = (i % 2 === 0) ? 90 : 56; star.push([+(128 + Math.cos(a) * r).toFixed(1), +(120 + Math.sin(a) * r).toFixed(1)]); }
		gem(k, star, NEUTRAL);
		k.poly([[128, 62], [146, 120], [110, 120]], P.attack, { shade: false });
		k.poly([[110, 120], [146, 120], [128, 178]], P.paper_hi, { shade: false });
		k.ground(128, 214, 76, 10);
	},
};
