// The workbench tools, big: grabbed and used on the workbench screen (~215 px tall, rotated about the grip).
// The hammer, drill and cutters are 256 x 512 (k.tall), drawn upright around x = 128; the bins are ordinary 256 squares.
const { P, mix } = require('../kit');

const stone = mix(P.steel, P.paper_shade, 0.35);
const iron = mix(P.steel, P.slate, 0.3);
const woodHi = mix(P.wood, P.paper_hi, 0.3);
const ring = (cx, cy, r1, r2) => `M${cx - r1},${cy} a${r1},${r1} 0 1,0 ${2 * r1},0 a${r1},${r1} 0 1,0 ${-2 * r1},0 Z M${cx - r2},${cy} a${r2},${r2} 0 1,1 ${2 * r2},0 a${r2},${r2} 0 1,1 ${-2 * r2},0 Z`;

// the bin body: a tapering bucket. half-width at y, so staves and hoops follow the sides
const half = y => 76 - (y - 92) * (22 / 126);
const hoop = (k, y0, y1) => k.poly([[128 - half(y0) - 3, y0], [128 + half(y0) + 3, y0], [128 + half(y1) + 3, y1], [128 - half(y1) - 3, y1]], iron);
function bin(k, full) {
	if (!full) k.line('M64,98 C66,4 190,4 192,98', P.rope, 13);
	else k.line('M64,98 C66,10 190,10 192,98', P.rope, 13);
	if (full) {
		// paper scraps and bits heaped over the rim
		k.circle(82, 78, 30, P.paper_shade);
		k.circle(176, 76, 30, P.paper);
		k.circle(128, 52, 40, P.paper_hi);
		k.rect(140, 14, 54, 42, 6, P.paper, { transform: 'rotate(24 167 35)' });
		k.rect(56, 28, 44, 36, 6, P.paper_hi, { transform: 'rotate(-20 78 46)' });
		k.mark('M62,74 L98,84 M158,70 L196,80 M104,48 L152,58 M150,30 L184,40 M62,40 L92,34', 6, P.ink_soft);
		k.mark('M110,70 L134,76', 6, P.ink_soft);
		k.circle(120, 22, 11, P.gold, { shade: false });
		k.circle(210, 56, 9, P.attack, { shade: false });
	}
	k.poly([[52, 92], [204, 92], [182, 218], [74, 218]], P.wood);
	// stave seams, converging with the sides
	const seam = f => `M${128 + f * half(100)},100 L${128 + f * half(214)},214`;
	k.mark(seam(-0.6) + ' ' + seam(-0.2) + ' ' + seam(0.2) + ' ' + seam(0.6), 7, P.ink_soft);
	k.mark('M92,166 L94,176 M158,120 L160,128 M118,196 L120,206 M138,106 L140,114', 5, P.ink_soft);
	hoop(k, 124, 148);
	hoop(k, 184, 206);
	k.mark('M86,136 L86,136 M128,136 L128,136 M170,136 L170,136 M92,195 L92,195 M128,195 L128,195 M164,195 L164,195', 9, P.paper_shade);
	k.rect(42, 74, 172, 30, 14, woodHi);
	k.mark('M62,89 L96,89 M150,89 L186,89', 6, P.wood);
	k.ground(128, 228, 82, 11);
}

module.exports = {
	wb_hammer(k) { // a stone mallet head banded in iron on a long wooden handle with a leather grip
		k.tall(512);
		k.rect(108, 150, 40, 320, 14, P.wood);
		k.mark('M120,196 L120,330 M136,214 L136,310 M124,372 L124,420', 6, P.ink_soft);
		k.rect(102, 340, 52, 118, 12, P.leather);
		k.mark('M104,362 L152,348 M104,386 L152,372 M104,410 L152,396 M104,434 L152,420', 7, P.paper_shade);
		k.circle(128, 474, 20, iron);
		k.mark('M120,468 L122,466', 7, P.paper_hi);
		// the head: stone with two iron bands and a collar where the handle goes in
		k.rect(34, 22, 188, 132, 26, stone);
		k.mark('M62,50 L78,74 M180,100 L196,128 M126,42 L136,58 M64,112 L82,102 M168,48 L176,64', 7, P.ink_soft);
		k.glint('M54,46 L74,38', 9);
		k.rect(78, 22, 28, 132, 6, iron);
		k.rect(150, 22, 28, 132, 6, iron);
		k.mark('M92,42 L92,42 M92,136 L92,136 M164,42 L164,42 M164,136 L164,136', 11, P.paper_shade);
		k.rect(98, 146, 60, 34, 8, iron);
		k.mark('M110,152 L110,174 M146,152 L146,174', 6, P.paper_shade);
		k.ground(128, 494, 54, 9);
	},
	wb_drill(k) { drill(k, 0); },
	wb_cutters(k) { cutters(k, 17.5); },
	wb_cutters_closed(k) { cutters(k, 3); }, // the blades shut (frame 2 of sScissors)
	wb_bin(k) { bin(k, false); },
	wb_bin_full(k) { bin(k, true); },
};
Object.defineProperty(module.exports, 'drill_phase', { value: drill, enumerable: false });
Object.defineProperty(module.exports, 'cutters_angle', { value: cutters, enumerable: false });

function drill(k, dy = 0) { // a hand-crank brace drill: knob on top, U crank, chuck, spiral bit pointing down (dy slides the flutes)
		k.tall(512);
		// bit first, so the chuck sits over its shank
		k.poly([[108, 380], [148, 380], [128, 490]], P.steel);
		k.mark(`M112,${404 + dy} L142,${418 + dy} M117,${434 + dy} L138,${444 + dy} M122,${460 + dy} L134,${466 + dy}`, 8, P.ink_soft);
		k.glint('M118,386 L123,430', 7);
		k.line('M128,90 L128,310', P.steel, 26);
		// the crank: a U that swings out to the left, a wooden grip on its far arm
		k.line('M128,170 L52,170 L52,262 L128,262', P.brass, 20);
		k.rect(26, 182, 52, 68, 18, P.wood);
		k.mark('M34,200 L70,200 M34,216 L70,216 M34,232 L70,232', 6, P.ink_soft);
		k.circle(128, 66, 46, P.wood);
		k.mark('M96,52 C108,40 124,36 136,40', 7, woodHi);
		k.mark('M104,90 C118,98 138,98 152,90', 6, P.ink_soft);
		k.rect(98, 94, 60, 22, 8, P.brass);
		// the chuck: a plain brass collar and jaws, kept clear for the core
		k.rect(86, 296, 84, 34, 10, P.brass);
		k.rect(76, 326, 104, 62, 14, P.brass);
		k.mark('M96,342 L160,342 M96,360 L160,360', 7, P.ink_soft);
		k.glint('M92,336 L92,376', 8);
		k.rect(112, 388, 32, 12, 4, iron);
		k.ground(128, 494, 52, 9);
}

function cutters(k, ang) { // shears with the blades up in a V, ring handles at the bottom, a brass rivet where they cross
		k.tall(512);
		const half_ = (a, sign) => {
			const t = `rotate(${a} 128 300)`;
			k.poly([[128, 12], [162, 296], [96, 296]], P.steel, { transform: t });
			k.mark('M122,60 L110,262', 7, P.paper_hi, { transform: t });
			k.mark('M140,80 L150,250', 6, P.ink_soft, { transform: t });
			k.rect(110, 290, 36, 130, 10, P.wood, { transform: t });
			k.mark('M114,310 L142,310 M114,334 L142,334 M114,358 L142,358', 6, P.ink_soft, { transform: t });
			k.path(ring(128, 444, 34, 16), P.attack, { transform: t, evenodd: true });
		};
		half_(-ang);
		half_(ang);
		k.circle(128, 300, 22, P.brass);
		k.mark('M120,294 L134,306', 7, P.ink_soft);
		k.glint('M117,291 L123,288', 7);
		k.ground(128, 488, 96, 10);
}
