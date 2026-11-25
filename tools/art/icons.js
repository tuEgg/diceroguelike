// The test set: ten keepsakes and two cores, drawn from the kit. Each function takes a Kit and draws into it.
const { P, mix } = require('./kit');

const ring = (cx, cy, r1, r2) => `M${cx - r1},${cy} a${r1},${r1} 0 1,0 ${2 * r1},0 a${r1},${r1} 0 1,0 ${-2 * r1},0 Z M${cx - r2},${cy} a${r2},${r2} 0 1,1 ${2 * r2},0 a${r2},${r2} 0 1,1 ${-2 * r2},0 Z`;

module.exports = {
	looking_glass(k) { // a brass spyglass, tilted
		const t = 'rotate(-38 128 120)';
		k.rect(34, 108, 44, 40, 8, P.brass, { transform: t });
		k.rect(70, 100, 62, 56, 8, P.wood, { transform: t });
		k.rect(124, 90, 62, 76, 8, P.brass, { transform: t });
		k.rect(178, 78, 30, 100, 10, P.wood, { transform: t });
		k.ellipse(196, 128, 8, 34, P.block, { transform: t, shade: false });
		k.mark('M100,108 L100,148 M152,98 L152,158', 7, P.ink, { transform: t });
		k.ground(128, 226, 66, 11);
	},
	rum(k) { // a brown glass bottle with a cork and a label
		k.rect(112, 30, 32, 30, 8, P.paper_shade);
		k.rect(110, 54, 36, 50, 8, P.wood);
		k.rect(84, 92, 88, 126, 28, P.wood);
		k.rect(96, 136, 64, 52, 6, P.paper_hi);
		k.mark('M110,152 L146,152 M110,170 L134,170', 7);
		k.glint('M100,112 L100,128', 9);
		k.ground(128, 226, 56, 10);
	},
	rope_of_repair(k) { // a coil of rope with a green patch
		k.path(ring(120, 124, 78, 36), P.rope, { evenodd: true });
		for (let i = 0; i < 12; i++) {
			const a = (i / 12) * Math.PI * 2, r1 = 42, r2 = 74;
			k.mark(`M${120 + Math.cos(a) * r1},${124 + Math.sin(a) * r1} L${120 + Math.cos(a + 0.35) * r2},${124 + Math.sin(a + 0.35) * r2}`, 6, P.ink_soft);
		}
		k.circle(180, 182, 36, P.heal);
		k.mark('M180,164 L180,200 M162,182 L198,182', 12, P.paper_hi);
		k.ground(128, 226, 78, 11);
	},
	lantern_of_patience(k) { // a brass lantern with a small flame
		k.line('M104,66 A24,24 0 0 1 152,66', P.steel, 8);
		k.poly([[96, 86], [160, 86], [172, 108], [84, 108]], P.brass);
		k.rect(84, 106, 88, 90, 8, P.gold);
		k.path('M128,186 C108,176 112,150 128,132 C144,150 148,176 128,186 Z', P.attack, { shade: false });
		k.mark('M106,110 L106,194 M150,110 L150,194', 6, P.ink_soft);
		k.rect(76, 192, 104, 26, 8, P.brass);
		k.ground(128, 228, 62, 10);
	},
	weathervane(k) { // an arrow on a pole with the four points under it
		k.rect(120, 80, 16, 140, 6, P.steel);
		k.rect(80, 148, 96, 14, 6, P.brass);
		k.circle(128, 150, 14, P.brass);
		k.poly([[56, 100], [170, 100], [170, 78], [214, 116], [170, 154], [170, 132], [56, 132], [78, 116]], P.attack);
		k.circle(128, 116, 12, P.brass, { shade: false });
		k.rect(100, 212, 56, 12, 6, P.brass);
		k.ground(128, 230, 40, 8);
	},
	war_drum(k) { // a red drum with rope lacing and two sticks
		k.path('M60,104 L60,184 A68,24 0 0 0 196,184 L196,104 Z', P.attack);
		k.ellipse(128, 104, 68, 24, P.paper_hi);
		k.mark('M72,122 L100,196 L128,128 L156,196 L184,122', 8, P.paper_hi);
		k.rect(112, 18, 16, 96, 8, P.wood, { transform: 'rotate(24 120 100)' });
		k.rect(128, 18, 16, 96, 8, P.wood, { transform: 'rotate(-24 136 100)' });
		k.ground(128, 228, 72, 11);
	},
	topographic_map(k) { // a folded chart with contour lines and a red X
		k.poly([[44, 72], [100, 88], [100, 204], [44, 188]], P.paper_hi);
		k.poly([[100, 88], [156, 72], [156, 188], [100, 204]], P.paper);
		k.poly([[156, 72], [212, 88], [212, 204], [156, 188]], P.paper_hi);
		k.mark('M108,170 C112,130 140,120 148,100 M114,186 C122,150 144,138 150,118', 6, P.ink_soft);
		k.mark('M54,150 C70,130 82,134 92,112 M176,110 C190,96 200,112 204,106', 6, P.ink_soft);
		k.mark('M170,136 L198,164 M198,136 L170,164', 11, P.attack);
		k.ground(128, 226, 80, 10);
	},
	spirit_level(k) { // a wooden level with a green bubble vial
		const t = 'rotate(-14 128 128)';
		k.rect(30, 98, 196, 62, 10, P.brass, { transform: t });
		k.rect(88, 112, 80, 34, 17, P.heal, { transform: t, shade: false });
		k.circle(128, 129, 11, P.paper_hi, { transform: t, shade: false });
		k.mark('M56,112 L56,146 M200,112 L200,146', 7, P.ink, { transform: t });
		k.ground(128, 214, 82, 10);
	},
	deckhands_token(k) { // a brass coin stamped with an anchor
		k.circle(128, 122, 84, P.brass);
		k.mark('M128,122 m-62,0 a62,62 0 1,0 124,0 a62,62 0 1,0 -124,0', 7, P.ink_soft);
		k.mark('M128,82 L128,160 M108,102 L148,102 M92,138 C96,166 160,166 164,138', 11, P.ink);
		k.circle(128, 76, 10, P.brass, { shade: false });
		k.ground(128, 224, 76, 10);
	},
	black_purse(k) { // a dark leather pouch tied at the neck with a coin on it
		k.path('M92,92 C58,132 50,192 84,212 C110,226 146,226 172,212 C206,192 198,132 164,92 Z', P.leather);
		k.poly([[90, 82], [74, 62], [104, 74]], P.leather);
		k.poly([[166, 82], [182, 62], [152, 74]], P.leather);
		k.rect(84, 80, 88, 22, 11, P.brass);
		k.circle(128, 160, 28, P.brass);
		k.mark('M128,148 L128,172 M118,160 L138,160', 7);
		k.ground(128, 230, 66, 10);
	},
	core_dome(k) { // an engraved brass medallion: a hump of bars, "nearly always the middle"
		k.path(ring(128, 122, 88, 68), P.brass, { evenodd: true });
		k.circle(128, 122, 68, P.slate, { shade: false });
		[[0, 16], [1, 44], [2, 82], [3, 44], [4, 16]].forEach(([i, h]) => {
			k.rect(70 + i * 24, 164 - h, 18, h, 3, P.paper_hi, { shade: false });
		});
		k.ground(128, 226, 78, 10);
	},
	core_lodestone(k) { // an engraved brass medallion: a horseshoe magnet
		k.path(ring(128, 122, 88, 68), P.brass, { evenodd: true });
		k.circle(128, 122, 68, P.slate, { shade: false });
		k.line('M92,82 L92,124 A36,36 0 0 0 164,124 L164,82', P.attack, 22);
		k.rect(80, 70, 24, 22, 4, P.paper_hi, { shade: false });
		k.rect(152, 70, 24, 22, 4, P.paper_hi, { shade: false });
		k.ground(128, 226, 78, 10);
	},
};
