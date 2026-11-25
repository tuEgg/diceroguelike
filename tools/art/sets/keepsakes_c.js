// Keepsake set C: fifteen more keepsakes, drawn from the kit. Each function takes a Kit and draws into it.
const { P, mix, light } = require('../kit');

// a rope stroke with the twist dashes the other rope icons use
function rope(k, d, w = 20) {
	k.line(d, P.rope, w);
	if (!k.sil) k.raw(`<path d="${d}" fill="none" stroke="${P.ink_soft}" stroke-width="${w}" stroke-dasharray="3 14" stroke-linecap="butt"/>`);
}
const circ = (cx, cy, r) => `M${cx - r},${cy} a${r},${r} 0 1,0 ${2 * r},0 a${r},${r} 0 1,0 ${-2 * r},0`;
const ring = (cx, cy, r1, r2) => `${circ(cx, cy, r1)} Z ${circ(cx, cy, r2)} Z`;

// catmull-rom through points, sampled
function smooth(pts, n = 12) {
	const out = [];
	const p = [pts[0], ...pts, pts[pts.length - 1]];
	for (let i = 1; i < p.length - 2; i++) {
		for (let j = 0; j < n; j++) {
			const t = j / n, t2 = t * t, t3 = t2 * t;
			out.push([0, 1].map(a => 0.5 * ((2 * p[i][a]) + (-p[i - 1][a] + p[i + 1][a]) * t + (2 * p[i - 1][a] - 5 * p[i][a] + 4 * p[i + 1][a] - p[i + 2][a]) * t2 + (-p[i - 1][a] + 3 * p[i][a] - 3 * p[i + 1][a] + p[i + 2][a]) * t3)));
		}
	}
	out.push(pts[pts.length - 1]);
	return out;
}
// a tapered ribbon along a centreline
function taper(c, w0, w1) {
	const L = [], R = [];
	c.forEach((p, i) => {
		const a = c[Math.max(0, i - 1)], b = c[Math.min(c.length - 1, i + 1)];
		let dx = b[0] - a[0], dy = b[1] - a[1]; const l = Math.hypot(dx, dy) || 1; dx /= l; dy /= l;
		const w = (w0 + (w1 - w0) * i / (c.length - 1)) / 2;
		L.push([p[0] - dy * w, p[1] + dx * w]); R.push([p[0] + dy * w, p[1] - dx * w]);
	});
	return 'M' + L.concat(R.reverse()).map(p => p[0].toFixed(1) + ',' + p[1].toFixed(1)).join(' L') + ' Z';
}

module.exports = {
	protective_rigging(k) { // a coil of rope with a block and tackle hanging off it
		rope(k, circ(104, 150, 54), 24);
		rope(k, circ(104, 150, 24), 16);
		k.line('M146,116 C170,100 170,90 176,80', P.rope, 12);
		k.rect(150, 22, 52, 74, 18, P.wood, { transform: 'rotate(14 176 60)' });
		k.circle(176, 52, 14, P.brass, { transform: 'rotate(14 176 60)' });
		k.mark('M176,52 l0.1,0', 11, P.ink, { transform: 'rotate(14 176 60)' });
		k.ground(128, 224, 80, 11);
	},
	captains_ledger(k) { // a fat ledger with a brass corner, a ribbon and coins behind it
		k.circle(180, 36, 26, P.gold); k.circle(144, 26, 22, P.gold);
		k.mark('M180,26 L180,46 M144,18 L144,36', 7, P.ink_soft);
		k.rect(70, 68, 136, 140, 8, P.paper_hi);
		k.rect(50, 58, 138, 146, 10, P.leather);
		k.rect(50, 58, 26, 146, 10, mix(P.leather, P.ink, 0.35));
		k.poly([[188, 160], [188, 204], [148, 204]], P.brass);
		k.mark('M96,98 L162,98 M96,126 L162,126', 8, P.brass);
		k.path('M120,58 L120,226 L134,214 L148,226 L148,58 Z', P.attack);
		k.ground(128, 228, 76, 10);
	},
	rusty_rudder(k) { // a rudder blade with a tiller, patched with rust
		const rust = mix(P.attack, P.wood, 0.45);
		k.rect(112, 66, 36, 28, 8, P.steel, { transform: 'rotate(-30 130 84)' });
		k.rect(100, 56, 112, 24, 12, P.wood, { transform: 'rotate(-30 130 84)' });
		k.circle(192, 34, 13, P.brass, { shade: false });
		k.path('M100,78 L160,78 L174,196 C150,222 106,222 82,196 Z', P.wood);
		k.path('M106,130 C100,150 120,168 142,150 C156,138 140,118 106,130 Z', rust, { shade: false });
		k.mark('M112,184 l0.1,0', 22, rust);
		k.rect(86, 100, 84, 16, 6, P.steel);
		k.rect(80, 164, 94, 16, 6, P.steel);
		k.mark('M132,126 L132,150', 7, P.ink_soft);
		k.ground(128, 228, 54, 9);
	},
	eye_patch(k) { // a black patch on a looped strap
		k.line('M72,142 C-4,120 6,16 128,16 C250,16 260,120 184,142', P.leather, 9);
		k.ellipse(128, 142, 66, 54, P.slate, { transform: 'rotate(-10 128 142)' });
		k.mark('M88,126 C98,106 122,98 140,100', 8, P.ink_soft);
		k.glint('M84,150 L90,164', 9);
		k.ground(128, 218, 70, 10);
	},
	krakens_grasp(k) { // a tentacle curling up, with suckers down its inside
		const body = P.purple;
		const c = smooth([[78, 216], [92, 178], [140, 150], [170, 110], [156, 66], [118, 54], [98, 80], [118, 100], [134, 88]]);
		k.path(taper(c, 60, 12), body);
		if (!k.sil) {
			const spots = [[96, 190], [116, 168], [142, 150], [160, 126], [162, 96], [148, 70]];
			for (const [x, y] of spots) k.mark(`M${x},${y} l0.1,0`, 15, P.paper_hi);
		}
		k.ground(128, 226, 66, 10);
	},
	deep_lens(k) { // a round brass lens with a deep blue glass, a handle and a sparkle
		k.rect(150, 150, 30, 82, 12, P.brass, { transform: 'rotate(-40 165 190)' });
		k.path(ring(112, 108, 84, 62), P.purple, { evenodd: true });
		k.circle(112, 108, 62, mix(P.purple_dark, P.block, 0.25), { shade: false });
		k.poly([[84, 66], [93, 90], [117, 99], [93, 108], [84, 132], [75, 108], [51, 99], [75, 90]], P.paper_hi, { shade: false, transform: 'translate(24 -8) scale(0.8)' });
		k.ground(128, 228, 74, 10);
	},
	scavengers_tear(k) { // a flat-bottomed purple sack with a wide rip in its side, a die and a coin spilling out
		k.poly([[62, 56], [150, 56], [186, 76], [186, 210], [44, 210], [44, 76]], P.purple);
		k.rect(56, 44, 100, 20, 10, P.rope);
		k.poly([[186, 98], [160, 112], [176, 128], [148, 140], [170, 158], [142, 170], [164, 192], [186, 188]], P.slate, { shade: false });
		k.rect(194, 112, 38, 38, 9, P.paper_hi, { transform: 'rotate(14 213 131)' });
		k.mark('M205,122 l0.1,0 M221,140 l0.1,0 M213,131 l0.1,0', 9, P.ink, { transform: 'rotate(14 213 131)' });
		k.circle(204, 196, 22, P.gold);
		k.mark('M204,184 L204,208', 8, P.ink_soft);
		k.mark('M62,96 L62,150', 9, light(P.purple));
		k.ground(128, 228, 84, 10);
	},
	medallion_of_the_sea(k) { // a medal on a v of ribbon, a wave stamped on it
		k.poly([[66, 18], [108, 18], [158, 112], [118, 122]], P.purple);
		k.poly([[190, 18], [148, 18], [98, 112], [138, 122]], P.purple_dark);
		k.circle(128, 160, 62, P.purple);
		k.mark(circ(128, 160, 46), 8, P.brass);
		k.mark('M92,164 C104,140 116,140 128,164 C140,188 152,188 164,164', 11, P.brass);
		k.ground(128, 228, 62, 10);
	},
	sounding_line(k) { // a reel with a knotted line running down to a lead weight
		k.circle(100, 80, 58, P.wood);
		k.circle(100, 80, 34, P.rope, { shade: false });
		k.circle(100, 80, 11, P.brass, { shade: false });
		k.line('M146,100 L192,86', P.wood, 12);
		k.circle(196, 86, 13, P.brass);
		k.line('M146,106 C172,140 150,160 164,176', P.rope, 8);
		for (const [x, y] of [[160, 138], [160, 164]]) k.circle(x, y, 9, P.rope);
		k.poly([[164, 170], [190, 214], [138, 214]], P.steel);
		k.ground(128, 228, 62, 9);
	},
	sharpened_quill(k) { // a feather pen with a steel nib and a drop of ink
		const t = 'rotate(32 128 120)';
		k.path('M128,16 L152,34 L148,52 L172,74 L164,98 L178,122 C170,150 150,166 128,176 C106,166 86,150 78,122 L92,98 L84,74 L108,52 L104,34 Z', P.bone, { transform: t });
		k.mark('M128,40 L128,176', 8, P.ink_soft, { transform: t });
		k.poly([[116, 170], [140, 170], [128, 218]], P.steel, { transform: t });
		k.path('M56,196 C66,208 78,214 70,230 C60,240 44,228 48,214 C50,206 52,202 56,196 Z', P.ink_dark, { shade: false, transform: 'translate(0 -4)' });
		k.ground(128, 232, 56, 8);
	},
	captains_logbook(k) { // a small dark logbook with a brass anchor and a ribbon
		const t = 'rotate(-8 128 120)';
		k.rect(76, 36, 110, 168, 12, P.paper_hi, { transform: t });
		k.rect(64, 30, 110, 168, 12, P.purple, { transform: t });
		k.rect(64, 30, 22, 168, 12, P.purple_dark, { transform: t });
		k.path('M138,188 L138,236 L150,226 L162,236 L162,188 Z', P.attack, { transform: t });
		k.mark('M130,84 L130,150 M112,102 L148,102 M102,134 C108,162 152,162 158,134', 10, P.brass, { transform: t });
		k.circle(130, 76, 9, P.brass, { shade: false, transform: t });
		k.ground(128, 228, 66, 9);
	},
	iron_grip(k) { // an iron gauntlet closed in a fist
		k.rect(70, 166, 116, 58, 12, P.steel);
		k.rect(66, 176, 124, 18, 8, P.brass);
		k.rect(60, 70, 136, 112, 30, P.steel);
		for (const x of [88, 118, 148, 176]) k.circle(x, 78, 20, light(P.steel));
		k.mark('M104,100 L104,138 M134,100 L134,138 M162,100 L162,138', 8, P.ink_soft);
		k.rect(54, 116, 76, 38, 19, P.steel, { transform: 'rotate(-12 92 135)' });
		k.mark('M86,138 l0.1,0', 12, P.brass);
		k.ground(128, 230, 68, 9);
	},
	heavy_rigging(k) { // a heavy knot of rope hung from an iron shackle
		rope(k, 'M128,120 C50,110 30,214 100,212 C150,210 120,150 170,150 C226,150 226,214 150,210', 30);
		rope(k, 'M78,120 C60,150 80,170 128,170', 24);
		k.line('M84,50 L84,100 C84,148 172,148 172,100 L172,50', P.steel, 20);
		k.rect(64, 24, 128, 24, 12, P.brass);
		k.ground(128, 228, 82, 10);
	},
	spiked_hull(k) { // a hull with a comb of iron spikes along the rail
		for (let i = 0; i < 5; i++) k.poly([[44 + i * 42, 106], [62 + i * 42, 106], [53 + i * 42, 44]], P.steel);
		k.path('M26,104 L230,104 C230,164 184,214 128,214 C72,214 26,164 26,104 Z', P.wood);
		k.rect(20, 94, 216, 26, 10, P.brass);
		k.mark('M50,140 C80,150 176,150 206,140 M82,176 C110,184 146,184 174,176', 8, P.ink_soft);
		k.ground(128, 228, 72, 9);
	},
	cursed_heart(k) { // a dark heart with a crack, tinted toward violet
		const body = P.purple;
		k.path('M128,210 C60,162 40,124 40,88 C40,54 70,38 94,38 C112,38 124,50 128,62 C132,50 144,38 162,38 C186,38 216,54 216,88 C216,124 196,162 128,210 Z', body);
		k.mark('M128,66 L114,100 L142,120 L120,156 L132,182', 10, P.purple_dark);
		k.glint('M66,84 C64,70 76,62 88,62', 9);
		k.ground(128, 228, 64, 10);
	},
};
