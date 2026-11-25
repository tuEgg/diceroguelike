// Keepsakes, second batch: thirteen objects drawn from the kit. Each function takes a Kit and draws into it.
const { P, mix, shade, light } = require('../kit');

const ring = (cx, cy, r1, r2) => `M${cx - r1},${cy} a${r1},${r1} 0 1,0 ${2 * r1},0 a${r1},${r1} 0 1,0 ${-2 * r1},0 Z M${cx - r2},${cy} a${r2},${r2} 0 1,1 ${2 * r2},0 a${r2},${r2} 0 1,1 ${-2 * r2},0 Z`;
const star = (cx, cy, n, r1, r2, rot = -90) => {
	const pts = [];
	for (let i = 0; i < n * 2; i++) {
		const a = (rot + i * 180 / n) * Math.PI / 180, r = i % 2 ? r2 : r1;
		pts.push([+(cx + r * Math.cos(a)).toFixed(1), +(cy + r * Math.sin(a)).toFixed(1)]);
	}
	return pts;
};
const darksteel = mix(P.steel, P.ink, 0.3);
const glass = mix(P.block, P.paper_hi, 0.55);

module.exports = {
	chainmasters_anchor(k) { // a steel anchor with two big chain links hanging off the ring
		const link = (cx, cy, rx, ry, rot) => {
			const t = `rotate(${rot} ${cx} ${cy})`;
			const e = (x, y) => `M${cx - x},${cy} a${x},${y} 0 1,0 ${2 * x},0 a${x},${y} 0 1,0 ${-2 * x},0 Z`;
			k.path(e(rx, ry) + ' ' + e(rx - 14, ry - 14), P.steel, { evenodd: true, transform: t });
		};
		link(206, 120, 32, 22, 90);
		link(180, 56, 34, 24, 20);
		k.path('M52,150 C54,222 202,222 204,150 L176,150 C172,184 84,184 80,150 Z', darksteel);
		k.poly([[38, 134], [86, 134], [62, 168]], darksteel);
		k.poly([[170, 134], [218, 134], [194, 168]], darksteel);
		k.rect(116, 66, 24, 128, 8, P.steel);
		k.rect(84, 84, 88, 22, 8, P.steel);
		k.path(ring(128, 44, 22, 9), P.steel, { evenodd: true });
		k.glint('M122,112 L122,164', 8);
		k.ground(128, 228, 70, 10);
	},
	windbound_charm(k) { // a brass amulet on a cord, a wind swirl on it and a feather hanging below
		k.line('M104,84 C100,36 156,36 152,84', P.leather, 10);
		k.path('M150,150 C190,130 222,150 236,190 C206,212 166,208 142,180 Z', P.block);
		k.mark('M150,176 L232,192', 7, P.ink);
		k.circle(114, 130, 56, P.brass);
		k.circle(114, 130, 38, P.paper_hi, { shade: false });
		k.mark('M100,134 C98,110 134,106 132,128 C130,146 110,144 112,130', 8, P.ink);
		k.mark('M96,152 C108,158 128,156 138,148', 8, P.ink);
		k.ground(130, 228, 66, 9);
	},
	lead_line(k) { // a coil of rope, and the lead weight hanging on its own line below and apart
		k.path(ring(82, 90, 54, 20), P.rope, { evenodd: true });
		k.mark('M82,90 m-37,0 a37,37 0 1,0 74,0 a37,37 0 1,0 -74,0', 7, P.ink_soft);
		k.line('M134,84 C196,72 206,110 184,140', P.rope, 12);
		k.path('M184,150 C208,164 216,192 214,212 L154,212 C152,192 160,164 184,150 Z', darksteel);
		k.rect(148, 204, 72, 20, 8, P.steel);
		k.circle(184, 146, 11, P.steel);
		k.glint('M172,172 L168,198', 8);
		k.ground(128, 230, 82, 10);
	},
	friendship_bracelet(k) { // a woven band tied in a loop, a gold star bead on top
		k.line('M112,186 L96,222', P.attack, 14);
		k.line('M144,186 L160,222', P.block, 14);
		k.path(ring(128, 128, 80, 46), P.attack, { evenodd: true });
		for (let i = 0; i < 14; i++) {
			const a = (30 + i * 22.5) * Math.PI / 180;
			if (i < 1) continue;
			const c = i % 2 ? P.paper_hi : P.block;
			const p = r => `${(128 + r * Math.cos(a)).toFixed(1)},${(128 + r * Math.sin(a)).toFixed(1)}`;
			const aa = (-90 + 25 * 0) * Math.PI / 180;
			if (Math.abs(((i * 22.5 + 30 + 90 + 360) % 360) - 180) < 45) continue;
			k.mark(`M${p(55)} L${p(71)}`, 9, c);
		}
		k.poly(star(128, 58, 5, 36, 17), P.gold);
		k.ground(128, 228, 68, 9);
	},
	navigation_chart(k) { // a scroll: two rolls and the chart between with a compass rose
		const t = 'rotate(-8 128 128)';
		k.rect(62, 62, 132, 130, 4, P.paper_hi, { transform: t });
		k.rect(46, 44, 164, 36, 18, P.paper, { transform: t });
		k.rect(46, 178, 164, 36, 18, P.paper, { transform: t });
		k.poly([[128, 88], [140, 128], [128, 168], [116, 128]], P.attack, { transform: t, shade: false });
		k.poly([[88, 128], [128, 116], [168, 128], [128, 140]], P.ink_soft, { transform: t, shade: false });
		k.circle(128, 128, 9, P.gold, { transform: t, shade: false });
		k.ground(128, 230, 80, 9);
	},
	balancing_compass(k) { // a brass pocket compass: ring on top, red and white needle
		k.line('M128,64 m-20,0 a20,18 0 1,0 40,0 a20,18 0 1,0 -40,0', P.brass, 10);
		k.rect(110, 60, 36, 24, 6, P.brass);
		k.circle(128, 142, 78, P.brass);
		k.circle(128, 142, 56, P.paper_hi, { shade: false });
		k.mark('M128,98 L128,110 M128,174 L128,186 M84,142 L96,142 M160,142 L172,142', 8, P.ink);
		const t = 'rotate(36 128 142)';
		k.poly([[128, 94], [142, 142], [114, 142]], P.attack, { transform: t, shade: false });
		k.poly([[128, 190], [142, 142], [114, 142]], P.bone, { transform: t, shade: false });
		k.circle(128, 142, 7, P.brass, { shade: false });
		k.ground(128, 228, 66, 10);
	},
	message_in_a_bottle(k) { // a tilted glass bottle, a rolled note inside and a cork
		const t = 'rotate(32 128 128)';
		k.rect(84, 92, 88, 128, 34, glass, { transform: t });
		k.rect(110, 40, 36, 66, 8, glass, { transform: t });
		k.rect(104, 34, 48, 16, 6, P.block, { transform: t, shade: false });
		k.rect(112, 8, 32, 32, 8, P.wood, { transform: t });
		k.rect(102, 116, 52, 70, 12, P.paper_hi, { transform: t, shade: false });
		k.rect(102, 144, 52, 12, 2, P.attack, { transform: t, shade: false });
		k.glint('M92,132 L92,176', 9);
		k.ground(128, 230, 76, 9);
	},
	polished_sextant(k) { // a brass sector with an index arm, a mirror and a telescope
		k.rect(112, 34, 124, 26, 8, P.steel, { transform: 'rotate(10 60 56)' });
		k.rect(220, 30, 22, 34, 6, P.brass, { transform: 'rotate(10 60 56)' });
		k.path('M54,54 L226,86 A178,178 0 0 1 118,214 Z', P.brass);
		k.path('M96,86 L196,104 A112,112 0 0 1 128,174 Z', P.paper_hi, { shade: false });
		k.mark('M54,54 L168,190', 11, P.ink);
		k.rect(48, 44, 40, 36, 8, P.block, { transform: 'rotate(-24 60 62)' });
		k.circle(60, 62, 12, P.brass);
		k.ground(128, 230, 70, 9);
	},
	shield_plating(k) { // a steel-blue shield with a riveted cross band
		const steelblue = mix(P.steel, P.block, 0.4);
		k.path('M48,50 L208,50 L208,126 C208,184 164,210 128,230 C92,210 48,184 48,126 Z', steelblue);
		k.rect(48, 92, 160, 34, 4, mix(steelblue, P.paper_hi, 0.4));
		k.rect(112, 50, 32, 150, 4, mix(steelblue, P.paper_hi, 0.4));
		k.circle(128, 109, 16, P.brass);
		[[74, 72], [182, 72], [74, 109], [182, 109], [128, 184]].forEach(p => k.mark(`M${p[0]},${p[1]} l0.1,0`, 18, P.brass));
		k.glint('M64,58 L64,76', 7);
		k.ground(128, 232, 66, 8);
	},
	weapon_polish(k) { // a gleaming cutlass with a sparkle
		const t = 'rotate(28 128 124)';
		k.rect(118, 158, 20, 48, 8, P.leather, { transform: t });
		k.circle(128, 210, 13, P.brass, { transform: t });
		k.path('M114,150 C108,100 124,52 164,16 C164,70 152,112 142,150 Z', mix(P.steel, P.paper_hi, 0.5), { transform: t });
		k.rect(90, 146, 76, 18, 9, P.brass, { transform: t });
		k.mark('M124,138 C122,100 134,70 150,46', 7, P.paper_hi, { transform: t });
		k.poly(star(66, 78, 4, 36, 9), P.gold, { shade: false });
		k.poly(star(36, 150, 4, 18, 5), P.gold, { shade: false });
		k.ground(128, 230, 62, 9);
	},
	crossword_puzzle(k) { // a page with a crossword grid and a pencil
		const t = 'rotate(-6 128 128)';
		k.rect(46, 44, 144, 160, 8, P.paper_hi, { transform: t });
		k.rect(92, 94, 48, 50, 0, P.ink, { transform: t, shade: false });
		k.rect(140, 44, 50, 50, 0, P.ink, { transform: t, shade: false });
		k.rect(46, 144, 48, 60, 0, P.ink, { transform: t, shade: false });
		k.mark('M92,60 L92,190 M140,60 L140,190 M60,94 L176,94 M60,144 L176,144', 6, P.ink_soft, { transform: t });
		const pt = 'rotate(38 204 138)';
		k.rect(192, 70, 24, 86, 4, P.gold, { transform: pt });
		k.rect(192, 56, 24, 18, 4, P.attack, { transform: pt });
		k.poly([[192, 156], [216, 156], [204, 192]], P.paper_shade, { transform: pt });
		k.poly([[199, 178], [209, 178], [204, 192]], P.ink, { transform: pt, shade: false });
		k.ground(128, 230, 74, 9);
	},
	book_of_secrets(k) { // a thick tome with a clasp and an eye on the cover
		const cover = mix(P.leather, P.ink_dark, 0.55);
		k.rect(68, 52, 138, 172, 10, P.paper_hi);
		k.rect(54, 34, 138, 172, 12, cover);
		k.rect(54, 34, 26, 172, 12, shade(cover), { shade: false });
		k.path('M84,120 Q130,56 176,120 Q130,184 84,120 Z', P.paper_hi, { shade: false });
		k.circle(130, 120, 22, P.gold, { shade: false });
		k.circle(130, 120, 9, P.ink, { shade: false });
		k.rect(180, 96, 28, 48, 8, P.brass);
		k.mark('M194,120 l0.1,0', 11, P.ink);
		k.glint('M96,48 L150,48', 8);
		k.ground(128, 230, 80, 9);
	},
	lucky_coin(k) { // a toothed gold coin stamped with a four-leaf clover on a curved stem
		k.poly(star(128, 122, 14, 90, 80, -90).flatMap((p, i, a) => [p]), P.gold);
		k.mark('M128,122 m-62,0 a62,62 0 1,0 124,0 a62,62 0 1,0 -124,0', 7, P.ink_soft);
		const stem = mix(P.heal, P.ink, 0.4);
		k.mark('M128,114 C124,146 138,164 154,176', 12, stem);
		[45, 135, 225, 315].forEach(a => k.path('M0,0 C-8,-10 -26,-14 -24,-30 C-22,-42 -6,-42 0,-30 C6,-42 22,-42 24,-30 C26,-14 8,-10 0,0 Z', P.heal, { shade: false, transform: `translate(128 112) rotate(${a}) translate(0 -12) scale(0.9)` }));
		k.ground(128, 228, 76, 10);
	},
};
