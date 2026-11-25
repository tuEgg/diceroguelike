// Potions (consumables, ~48 px in the top bar) and the four workbench tools. Each potion has its own bottle silhouette and liquid.
const { P, mix } = require('../kit');

const cork = P.wood;
const stone = mix(P.steel, P.paper_shade, 0.35);
const purple = mix(P.block, P.attack, 0.5);
const amber = mix(P.attack, P.gold, 0.45);
const teal = mix(P.block, P.heal, 0.5);
const ring = (cx, cy, r1, r2) => `M${cx - r1},${cy} a${r1},${r1} 0 1,0 ${2 * r1},0 a${r1},${r1} 0 1,0 ${-2 * r1},0 Z M${cx - r2},${cy} a${r2},${r2} 0 1,1 ${2 * r2},0 a${r2},${r2} 0 1,1 ${-2 * r2},0 Z`;

module.exports = {
	potion_riggers_tonic(k) { // a gold cone flask with a plus: every die gets more
		k.rect(112, 50, 32, 48, 6, P.paper_hi);
		k.rect(108, 28, 40, 28, 8, cork);
		k.poly([[116, 86], [140, 86], [200, 208], [56, 208]], P.gold);
		k.mark('M128,142 L128,182 M108,162 L148,162', 11, P.paper_hi);
		k.glint('M122,100 L122,118', 8);
		k.ground(128, 226, 78, 11);
	},
	potion_bilge_purge_flask(k) { // a wide, flat blue flask with a wave in it
		k.rect(104, 66, 48, 56, 6, P.paper_hi);
		k.rect(100, 44, 56, 28, 8, cork);
		k.rect(34, 106, 188, 106, 40, P.block);
		k.mark('M62,160 q16,-20 32,0 t32,0 t32,0 t32,0', 10, P.paper_hi);
		k.glint('M58,130 L74,122', 9);
		k.ground(128, 226, 92, 11);
	},
	potion_artisans_ember_draught(k) { // a red five-point star flask with a flame
		k.rect(112, 46, 32, 56, 6, P.paper_hi);
		k.rect(108, 26, 40, 28, 8, cork);
		const c = [128, 140], pts = [];
		for (let i = 0; i < 10; i++) {
			const a = (-90 + 36 + i * 36) * Math.PI / 180, r = i % 2 === 0 ? 90 : 54;
			pts.push([Math.round(c[0] + r * Math.cos(a)), Math.round(c[1] + r * Math.sin(a))]);
		}
		k.poly(pts, P.attack);
		k.path('M128,182 C104,170 108,142 128,118 C148,142 152,170 128,182 Z', P.gold, { shade: false });
		k.ground(128, 228, 76, 10);
	},
	potion_corsairs_gambit(k) { // a bone skull bottle
		k.rect(110, 44, 36, 56, 6, P.bone);
		k.rect(106, 24, 44, 28, 8, cork);
		k.circle(128, 142, 68, P.bone);
		k.rect(92, 178, 72, 40, 10, P.bone);
		k.circle(104, 140, 17, P.ink, { shade: false });
		k.circle(152, 140, 17, P.ink, { shade: false });
		k.poly([[128, 156], [138, 176], [118, 176]], P.ink, { shade: false });
		k.mark('M112,198 L112,214 M128,198 L128,214 M144,198 L144,214', 7, P.ink);
		k.ground(128, 228, 62, 10);
	},
	potion_mirage_brew(k) { // a purple gourd with a swirl and a sparkle
		k.path('M114,66 C114,88 100,92 98,110 C96,124 108,128 100,140 C70,150 62,196 90,214 C110,226 146,226 166,214 C194,196 186,150 156,140 C148,128 160,124 158,110 C156,92 142,88 142,66 Z', purple);
		k.rect(108,48,40,26,8,cork);
		k.mark('M96,178 C106,146 142,190 160,160', 9, P.paper_hi);
		k.mark('M196,64 L196,96 M180,80 L212,80', 9, P.gold);
		k.ground(128, 228, 66, 10);
	},
	potion_crows_nest_clarity(k) { // a tall thin navy bottle with an eye
		k.rect(108, 52, 40, 36, 6, P.paper_hi);
		k.rect(104, 28, 48, 28, 8, cork);
		k.rect(88, 78, 80, 140, 30, P.ink_dark);
		k.ellipse(128, 148, 28, 18, P.paper_hi, { shade: false });
		k.circle(128, 148, 10, P.ink, { shade: false });
		k.glint('M102,98 L102,116', 8);
		k.ground(128, 228, 50, 10);
	},
	potion_grog_of_grit(k) { // a stout wooden jug with a handle and a cork
		k.line('M186,128 C232,120 232,190 184,190', P.leather, 16);
		k.rect(106, 74, 44, 36, 6, P.wood);
		k.rect(102, 50, 52, 28, 8, P.paper_shade);
		k.rect(66, 100, 124, 116, 36, P.wood);
		k.rect(82, 138, 92, 50, 8, P.paper_hi);
		k.mark('M98,163 L158,163', 8, P.ink);
		k.ground(128, 228, 72, 10);
	},
	potion_captains_brew(k) { // an amber cocktail glass with a cherry on a pick
		k.line('M176,52 L136,114', P.wood, 8);
		k.rect(120, 150, 16, 56, 4, P.paper_hi);
		k.ellipse(128, 212, 48, 11, P.paper_hi);
		k.poly([[54, 90], [202, 90], [128, 166]], amber);
		k.rect(46, 80, 164, 18, 9, P.paper_hi);
		k.circle(182, 48, 20, P.attack);
		k.ground(128, 228, 58, 9);
	},
	potion_navigators_brew(k) { // a teal five-sided bottle with a compass diamond
		k.rect(110, 44, 36, 48, 6, P.paper_hi);
		k.rect(106, 24, 44, 28, 8, cork);
		k.poly([[128, 222], [48, 164], [78, 76], [178, 76], [208, 164]], teal);
		k.poly([[128, 112], [150, 158], [128, 204], [106, 158]], P.paper_hi, { shade: false });
		k.mark('M128,128 L128,188 M112,158 L144,158', 7, P.ink);
		k.ground(128, 228, 72, 10);
	},
	potion_healing_flask(k) { // a round green flask with a cross
		k.rect(110, 54, 36, 56, 6, P.paper_hi);
		k.rect(106, 32, 44, 28, 8, cork);
		k.circle(128, 156, 66, P.heal);
		k.mark('M128,126 L128,186 M98,156 L158,156', 13, P.paper_hi);
		k.glint('M82,134 L90,118', 9);
		k.ground(128, 228, 62, 10);
	},

	// workbench tools: bigger, a little more detail
	tool_hammer(k) { // a stone-headed mallet, head on top
		const t = 'rotate(-14 128 128)';
		k.rect(112, 84, 32, 140, 14, P.wood, { transform: t });
		k.rect(108, 150, 40, 56, 10, P.leather, { transform: t });
		k.mark('M114,166 L142,158 M114,186 L142,178', 6, P.paper_shade, { transform: t });
		k.rect(52, 24, 152, 84, 22, stone, { transform: t });
		k.rect(104, 24, 14, 84, 4, P.leather, { transform: t });
		k.rect(138, 24, 14, 84, 4, P.leather, { transform: t });
		k.mark('M70,48 L84,66 M176,44 L184,62', 7, P.ink_soft, { transform: t });
		k.glint('M66,44 L80,40', 8);
		k.ground(128, 228, 74, 11);
	},
	tool_drill(k) { // a brace drill: round head on top, a long U crank with a grip, chuck and bit pointing down
		k.line('M96,72 L208,72 L208,150 L96,150', P.brass, 12);
		k.line('M96,56 L96,170', P.steel, 22);
		k.rect(194, 84, 28, 58, 13, P.wood);
		k.circle(96, 38, 28, P.wood);
		k.rect(64, 160, 64, 36, 8, P.brass);
		k.poly([[80, 194], [112, 194], [96, 234]], P.steel);
		k.mark('M78,170 L78,186 M114,170 L114,186', 7, P.ink);
		k.ground(128, 238, 62, 9);
	},
	tool_cutters(k) { // shears with the blades open
		const blade = (a) => {
			const t = `rotate(${a} 128 130)`;
			k.poly([[128, 6], [158, 124], [98, 124]], P.steel, { transform: t });
			k.rect(116, 118, 24, 44, 6, P.wood, { transform: t });
			k.path(ring(128, 192, 30, 14), P.attack, { transform: t, evenodd: true });
		};
		blade(-28);
		blade(28);
		k.circle(128, 130, 14, P.brass);
		k.ground(128, 232, 70, 10);
	},
	tool_bin(k) { // a wooden bucket with a rim, hoops and a handle
		k.line('M62,84 C70,6 186,6 194,84', P.leather, 12);
		k.poly([[58, 88], [198, 88], [178, 214], [78, 214]], P.wood);
		k.poly([[63, 128], [193, 128], [190, 146], [66, 146]], P.brass, { shade: false });
		k.poly([[71, 184], [185, 184], [183, 200], [73, 200]], P.brass, { shade: false });
		k.mark('M104,152 L108,178 M128,152 L128,178 M152,152 L148,178', 7, P.ink_soft);
		k.rect(46, 72, 164, 26, 12, mix(P.wood, P.paper_hi, 0.3));
		k.ground(128, 228, 76, 11);
	},
	tool_bin_full(k) { // the same bin heaped over its rim with paper
		k.line('M62,84 C70,6 186,6 194,84', P.leather, 12);
		k.circle(82, 70, 28, P.paper_shade);
		k.circle(176, 68, 28, P.paper);
		k.circle(128, 50, 36, P.paper_hi);
		k.rect(132, 18, 50, 38, 6, P.paper, { transform: 'rotate(22 157 37)' });
		k.mark('M68,66 L96,74 M164,64 L190,72 M110,44 L146,52 M144,34 L170,42', 6, P.ink_soft);
		k.poly([[58, 88], [198, 88], [178, 214], [78, 214]], P.wood);
		k.poly([[63, 128], [193, 128], [190, 146], [66, 146]], P.brass, { shade: false });
		k.poly([[71, 184], [185, 184], [183, 200], [73, 200]], P.brass, { shade: false });
		k.mark('M104,152 L108,178 M128,152 L128,178 M152,152 L148,178', 7, P.ink_soft);
		k.rect(46, 72, 164, 26, 12, mix(P.wood, P.paper_hi, 0.3));
		k.ground(128, 228, 76, 11);
	},
};
