// UI glyphs: buff and debuff icons, enemy intents and keywords. The game draws these WHITE and TINTS them in code
// (draw_sprite_ext with image_blend: a buff's colour, an intent's action colour, a keyword's colour), so every fill here
// is pure white with the kit's ink outline and ink details: flat, no shadow tone, no highlight, no ground shadow.
// Tinting multiplies the white to the colour and leaves the ink dark. Shown at 24-52 px, so: bold, simple, one idea each.
// Canvas 256, the glyph fills about 80% of it, centred on (128, 128). Order of the sprite frames: see export_glyphs.js.
const { P } = require('../kit');

const W = '#FFFFFF', NS = { shade: false };
const poly = (k, pts, o) => k.poly(pts, W, { ...NS, ...o });
const path = (k, d, o) => k.path(d, W, { ...NS, ...o });
const rect = (k, x, y, w, h, r, o) => k.rect(x, y, w, h, r, W, { ...NS, ...o });
const circle = (k, x, y, r, o) => k.circle(x, y, r, W, { ...NS, ...o });
const ellipse = (k, x, y, rx, ry, o) => k.ellipse(x, y, rx, ry, W, { ...NS, ...o });
const dot = (k, x, y, r) => k.circle(x, y, r, P.ink, { ...NS }); // an ink dot (eye, pip)
const INK = P.ink;
const rot = (a, cx = 128, cy = 128, s = 1) => `translate(${cx} ${cy}) rotate(${a}) scale(${s}) translate(${-cx} ${-cy})`;
const star = (cx, cy, r1, r2, n = 5, a0 = -90) => Array.from({ length: n * 2 }, (_, i) => { const a = (a0 + i * 180 / n) * Math.PI / 180, r = i % 2 ? r2 : r1; return [Math.round(cx + r * Math.cos(a)), Math.round(cy + r * Math.sin(a))]; });
const rr = (x, y, w, h, r) => `M${x + r},${y} H${x + w - r} A${r},${r} 0 0 1 ${x + w},${y + r} V${y + h - r} A${r},${r} 0 0 1 ${x + w - r},${y + h} H${x + r} A${r},${r} 0 0 1 ${x},${y + h - r} V${y + r} A${r},${r} 0 0 1 ${x + r},${y} Z`;
// a union of shapes with ONE outline round the lot (clouds, blots, shells): [tag, attrs] pairs
function blob(k, shapes, transform) {
	const tr = transform ? ` transform="${transform}"` : '';
	const draw = (extra) => shapes.map(([t, a]) => `<${t} ${a} ${extra}/>`).join('');
	k.raw(`<g${tr}>${draw(`fill="${INK}" stroke="${INK}" stroke-width="${22 * (k.boost || 1)}" stroke-linejoin="round"`)}${draw(`fill="${W}"`)}</g>`);
	k.stack.push(`<g${tr}>${draw(`fill="white" stroke="black" stroke-width="${11 * (k.boost || 1)}" stroke-linejoin="round"`)}</g>`);
	k.maskId = null;
}
const C = (x, y, r) => ['circle', `cx="${x}" cy="${y}" r="${r}"`];
const E = (x, y, rx, ry) => ['ellipse', `cx="${x}" cy="${y}" rx="${rx}" ry="${ry}"`];
const PG = (pts) => ['polygon', `points="${pts.map(p => p.join(',')).join(' ')}"`];

// ---- shared pieces
const PLUS = [[100, 28], [156, 28], [156, 100], [228, 100], [228, 156], [156, 156], [156, 228], [100, 228], [100, 156], [28, 156], [28, 100], [100, 100]];
function sword(k, t) { // an upright blade, tip up, drawn about (128, 128); a long blade and a short hilt (Jared, 2026-12-03: it read as a dagger)
	poly(k, [[128, 4], [146, 36], [146, 156], [110, 156], [110, 36]], { transform: t });
	k.mark('M128,38 L128,140', 9, INK, { transform: t });
	rect(k, 60, 156, 136, 24, 10, { transform: t });
	rect(k, 116, 178, 24, 36, 8, { transform: t });
	circle(k, 128, 226, 13, { transform: t });
}
function shield(k, t, rim = true) {
	const d = 'M128,22 L216,48 V122 C216,186 172,220 128,238 C84,220 40,186 40,122 V48 Z';
	path(k, d, { transform: t });
	if (rim) k.mark('M128,60 L186,76 V122 C186,164 158,190 128,206 C98,190 70,164 70,122 V76 Z', 10, INK, { transform: t });
}
// a die: a rounded square with pips in its top left, and a round badge (minus, plus or arrow) over its bottom right
function die_badge(k, badge) {
	rect(k, 24, 24, 152, 152, 36);
	dot(k, 62, 62, 14); dot(k, 138, 62, 14); dot(k, 62, 138, 14);
	circle(k, 178, 178, 54);
	if (badge === 'minus') k.mark('M150,178 L206,178', 22);
	if (badge === 'plus') k.mark('M150,178 L206,178 M178,150 L178,206', 22);
	if (badge === 'arrow') k.mark('M148,178 L204,178 M182,152 L208,178 L182,204', 18);
}
function fist(k, t) { // a clenched fist from the front, knuckles up
	rect(k, 56, 200, 84, 36, 10, { transform: t });                // the wrist
	path(k, rr(44, 84, 120, 124, 34), { transform: t });           // the hand
	for (const x of [66, 94, 122, 150]) circle(k, x, 86, 17, { transform: t });  // the knuckles
	k.mark('M80,92 L80,120 M108,92 L108,120 M136,92 L136,120', 8, INK, { transform: t });
	ellipse(k, 98, 164, 50, 21, { transform: t });                  // the thumb across the fingers
}
function scales_glyph(k, t) {
	rect(k, 114, 70, 28, 138, 8, { transform: t });                // the post
	rect(k, 72, 204, 112, 26, 10, { transform: t });               // the foot
	k.line('M58,74 L198,74', W, 18, { transform: t });             // the beam
	circle(k, 128, 62, 20, { transform: t });                       // the pivot
	const pan = (cx) => {
		k.mark(`M${cx},78 L${cx - 40},146 M${cx},78 L${cx + 40},146`, 8, INK, { transform: t });
		path(k, `M${cx - 46},146 H${cx + 46} C${cx + 46},196 ${cx - 46},196 ${cx - 46},146 Z`, { transform: t });
	};
	pan(58); pan(198);
}
function inkblot(k, t) { // a splat: spiky edge, drips and flecks
	const sp = star(124, 112, 104, 56, 9, -90);
	blob(k, [PG(sp), C(124, 112, 66), PG([[92, 150], [124, 150], [116, 214], [100, 214]]), C(108, 222, 16), PG([[150, 160], [176, 160], [166, 196], [158, 196]]), C(170, 206, 12), C(222, 218, 14)], t);
}

module.exports = {
	// ================= intents (sIntentIcons): drawn tinted in the action colour =================
	intent_attack(k) { sword(k, rot(45, 128, 128, 1.02)); },
	intent_block(k) { shield(k); },
	intent_heal(k) { poly(k, PLUS); },
	intent_other(k) { // the generic move (debuff, buff, none): a bold X
		poly(k, PLUS, { transform: rot(45, 128, 128, 1.3) });
	},
	intent_unknown(k) { // ?
		k.line('M82,92 C82,40 174,38 174,92 C174,132 128,130 128,170', W, 36);
		circle(k, 128, 214, 21);
	},
	intent_exit(k) { // smoke: the enemy leaves the fight
		blob(k, [C(76, 170, 40), C(120, 120, 56), C(176, 150, 50), C(214, 196, 26), ['rect', 'x="50" y="168" width="170" height="52" rx="26"'], C(52, 100, 16), C(30, 60, 10)]);
		k.mark('M96,196 H190 M80,150 q10,-18 28,-20', 9, INK);
	},
	intent_attack_block(k) { // a sword over a shield
		shield(k, 'translate(-8 14) scale(0.92)', false);
		sword(k, rot(40, 128, 128, 0.95) + ' translate(34 -14)');
	},

	// ================= buffs and debuffs (sDebuffIcon): one each =================
	debuff_mock(k) { // a theatre mask
		const t = rot(-10);
		path(k, 'M36,62 C36,38 220,38 220,62 C226,150 190,230 128,230 C66,230 30,150 36,62 Z', { transform: t });
		k.mark('M66,108 Q88,82 110,108 M146,108 Q168,82 190,108', 12, INK, { transform: t });
		k.mark('M62,150 Q128,226 194,150', 14, INK, { transform: t });
	},
	debuff_barnacle_bind(k) { die_badge(k, 'minus'); },
	buff_intel(k) { // Queued ink: a quill and the drop it will leave
		const t = rot(38, 128, 128, 0.98);
		path(k, 'M128,10 C176,40 200,100 150,170 L128,176 L106,170 C56,100 80,40 128,10 Z M128,10', { transform: t });
		poly(k, [[118, 168], [138, 168], [128, 246]], { transform: t });
		k.mark('M128,36 V200', 9, INK, { transform: t });
		k.mark('M128,90 L164,64 M128,130 L170,100 M128,90 L92,64 M128,130 L86,100', 8, INK, { transform: t });
		k.mark('M96,168 L128,150 L160,168', 8, INK, { transform: t });
		path(k, 'M52,218 C36,196 30,184 30,172 C30,160 40,152 52,152 C64,152 74,160 74,172 C74,184 68,196 52,218 Z');
	},
	buff_might(k) { // a fist, and the rise
		fist(k, 'translate(-12 12) scale(0.92)');
		poly(k, [[174, 22], [212, 70], [188, 70], [188, 134], [160, 134], [160, 70], [136, 70]]); // the rise, pushed left (Jared, 2026-12-03)
	},
	buff_balance(k) { scales_glyph(k); },
	debuff_rot(k) { // a skull, cracked
		path(k, 'M128,24 C60,24 34,72 34,116 C34,148 52,164 70,174 V204 C70,214 78,222 88,222 H168 C178,222 186,214 186,204 V174 C204,164 222,148 222,116 C222,72 196,24 128,24 Z');
		dot(k, 94, 122, 24); dot(k, 162, 122, 24);
		k.mark('M128,148 L116,178 H140 Z', 10, INK);
		k.mark('M100,196 V222 M128,196 V222 M156,196 V222', 8, INK);
		k.mark('M150,30 L132,62 L152,82', 9, INK);
	},
	buff_shiny_scales(k) { // a fish with a glint
		blob(k, [E(112, 140, 90, 62), PG([[170, 140], [232, 84], [222, 140], [232, 196]])]);
		k.mark('M96,100 Q128,140 96,180 M130,98 Q162,140 130,182', 9, INK);
		dot(k, 62, 128, 9);
		poly(k, [[82, 18], [92, 44], [118, 54], [92, 64], [82, 90], [72, 64], [46, 54], [72, 44]]);
	},
	buff_spines(k) { // a sea urchin
		const ctr = [128, 134], sp = [];
		for (let i = 0; i < 11; i++) {
			const a = (-90 + i * 360 / 11) * Math.PI / 180, b = 0.2;
			const p = (r, da) => [Math.round(ctr[0] + r * Math.cos(a + da)), Math.round(ctr[1] + r * Math.sin(a + da))];
			sp.push(PG([p(50, -b - 0.2), p(112, 0), p(50, b + 0.2)]));
		}
		blob(k, [...sp, C(128, 134, 62)]);
		k.mark('M96,134 a32,32 0 1 0 64,0 a32,32 0 1 0 -64,0', 9, INK);
	},
	buff_turtle_shell(k) { // a turtle from above: shell, head, flippers
		blob(k, [E(52, 80, 30, 18), E(204, 80, 30, 18), E(60, 190, 28, 18), E(196, 190, 28, 18), C(128, 40, 28), ['polygon', 'points="116,215 140,215 128,246"']].map(s => s), null);
		ellipse(k, 128, 134, 74, 90);
		k.mark('M128,104 L158,122 V150 L128,168 L98,150 V122 Z', 9, INK);
		k.mark('M128,104 V62 M158,122 L196,104 M158,150 L196,170 M128,168 V206 M98,150 L60,170 M98,122 L60,104', 9, INK);
	},
	debuff_heartache(k) { // a broken heart
		const hl = 'M128,60 C120,42 104,28 80,28 C52,28 24,44 24,78 C24,110 40,160 128,226 L112,172 L146,138 L116,100 Z';
		const hr = 'M128,60 C136,42 152,28 176,28 C204,28 232,44 232,78 C232,110 216,160 128,226 L112,172 L146,138 L116,100 Z';
		path(k, hl, { transform: 'translate(-9 4) rotate(-5 128 128)' });
		path(k, hr, { transform: 'translate(9 -2) rotate(5 128 128)' });
	},
	debuff_bind(k) { // two chain links hooked together
		const t = rot(-45, 128, 128, 1.1);
		path(k, rr(18, 90, 124, 76, 38) + rr(46, 112, 68, 32, 16), { transform: t, evenodd: true });
		path(k, rr(114, 90, 124, 76, 38) + rr(142, 112, 68, 32, 16), { transform: t, evenodd: true });
		// the near side of the left link passes over the right one
		k.raw(`<clipPath id="chainclip"><rect x="112" y="80" width="34" height="48" transform="${t}"/></clipPath>`);
		k.raw('<g clip-path="url(#chainclip)">');
		path(k, rr(18, 90, 124, 76, 38) + rr(46, 112, 68, 32, 16), { transform: t, evenodd: true });
		k.raw('</g>');
	},
	debuff_stunned(k) { // dizzy stars
		poly(k, star(104, 142, 84, 36));
		poly(k, star(196, 66, 46, 20, 5, -70));
		poly(k, star(206, 196, 34, 15, 5, -100));
	},
	debuff_overwhelm(k) { inkblot(k); },
	buff_reserve(k) { die_badge(k, 'arrow'); },
	buff_intel_lasting(k) { // an inkwell with its quill
		k.line('M150,70 L214,22', W, 18);
		rect(k, 88, 72, 80, 36, 10);
		rect(k, 40, 100, 176, 128, 44);
		k.mark('M72,160 H184', 9, INK);
		k.mark('M128,176 C116,190 112,200 128,214 C144,200 140,190 128,176 Z', 8, INK);
	},
	buff_conch_layers(k) { // a conch: stacked spire, fat body, flared mouth
		blob(k, [C(128, 34, 18), C(128, 70, 30), C(124, 120, 54), E(116, 168, 86, 62), PG([[150, 176], [236, 170], [220, 224], [150, 232]])]);
		k.mark('M96,70 Q128,88 160,70 M72,118 Q124,152 178,118 M44,168 Q116,214 190,168', 9, INK);
		k.mark('M160,196 Q196,200 222,190', 8, INK);
	},

	// ================= keywords (sKeywordIcons), frames in the order of global.keywords' `index` =================
	keyword_stowaway(k) { // a barrel
		path(k, 'M60,30 H196 C220,80 220,176 196,226 H60 C36,176 36,80 60,30 Z');
		k.mark('M46,84 H210 M46,172 H210 M128,34 V222', 12, INK);
	},
	keyword_favourite(k) { poly(k, star(128, 136, 108, 46)); },
	keyword_coin(k) {
		circle(k, 128, 128, 100);
		k.mark('M128,60 a68,68 0 1 0 0.1,0', 10, INK);
		k.mark('M128,92 V164', 14, INK);
	},
	keyword_multitype(k) { // a diamond split down the middle
		poly(k, [[128, 18], [236, 128], [128, 238], [20, 128]]);
		k.mark('M128,20 V236', 12, INK);
		k.mark('M70,128 H186', 9, INK);
	},
	keyword_followthrough(k) { // a wake of chevrons
		for (const dx of [-44, 28]) k.line(`M${70 + dx},44 L${140 + dx},128 L${70 + dx},212`, W, 30);
	},
	keyword_exclusive(k) { // a pennant on a pole
		poly(k, [[70, 28], [226, 84], [70, 140]]);
		rect(k, 52, 20, 28, 216, 10);
		rect(k, 36, 218, 60, 20, 8);
	},
	keyword_loose(k) { // an open shackle
		path(k, 'M60,120 A68,68 0 0 1 196,120 V150 H160 V120 A32,32 0 0 0 96,120 V220 H60 Z');
		circle(k, 178, 200, 22);
		k.mark('M178,200 h0', 10, INK);
	},
	keyword_sticky(k) { // a drip of tar
		path(k, 'M128,18 C150,60 214,110 214,160 C214,204 176,236 128,236 C80,236 42,204 42,160 C42,110 106,60 128,18 Z');
		k.mark('M84,150 C84,176 100,194 120,200', 12, INK);
	},
	keyword_might(k) { buff_might_proxy(k); },
	keyword_balance(k) { scales_glyph(k); },
	keyword_overboard(k) { // a wave curling over
		path(k, 'M24,176 C24,92 84,36 156,40 C198,42 222,74 214,108 C208,134 178,138 168,118 C158,98 182,86 168,78 C130,66 96,110 96,176 Z');
		path(k, 'M20,196 H236 V226 H20 Z');
	},
};
function buff_might_proxy(k) { module.exports.buff_might(k); }
