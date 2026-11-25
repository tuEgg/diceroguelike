// Keepsakes batch A: thirteen more keepsake icons, drawn from the kit. Each function takes a Kit and draws into it.
const { P, mix, light } = require('../kit');

const LIME = mix(P.heal, P.gold, 0.45);
const LIME_HI = mix(LIME, P.paper_hi, 0.55);
const IRON = mix(P.slate, P.steel, 0.4);
const BALL = mix(P.slate, P.steel, 0.55);

module.exports = {
	lime_juice(k) { // a lime half, flat side up, with a leaf
		const t = 'rotate(-10 128 130)';
		k.path('M44,126 A84,84 0 0 0 212,126 Z', LIME, { transform: t });
		k.path('M64,126 A64,64 0 0 0 192,126 Z', LIME_HI, { transform: t, shade: false });
		k.ellipse(128, 126, 84, 16, LIME_HI, { transform: t, shade: false });
		k.mark('M128,136 L128,182 M92,138 L82,170 M164,138 L174,170', 8, P.heal, { transform: t });
		k.path('M168,100 C170,60 200,44 226,48 C226,80 200,102 168,100 Z', P.heal);
		k.glint('M70,150 L84,172', 9);
		k.ground(128, 222, 80, 11);
	},
	salted_pork(k) { // a ham on the bone, tied with twine
		const t = 'rotate(-12 128 124)';
		k.rect(26, 114, 112, 24, 12, P.bone, { transform: t });
		k.circle(32, 112, 17, P.bone, { transform: t });
		k.circle(34, 142, 17, P.bone, { transform: t });
		const meat = mix(P.attack, P.paper_hi, 0.3);
		k.path('M104,124 C100,72 160,46 206,76 C246,106 228,184 170,196 C122,204 106,166 104,124 Z', meat, { transform: t });
		k.path('M214,100 C236,134 218,184 170,196 C196,170 206,136 214,100 Z', P.paper_hi, { transform: t, shade: false });
		k.mark('M130,92 C150,80 178,84 190,100', 9, P.paper_hi, { transform: t });
		k.mark('M118,114 L126,174', 11, P.rope, { transform: t });
		k.ground(128, 222, 84, 11);
	},
	pickled_cucumber(k) { // a glass jar with a pickle in it
		const glass = mix(P.block, P.paper_hi, 0.6);
		k.rect(64, 56, 128, 30, 8, P.brass);
		k.rect(72, 80, 112, 134, 30, glass);
		k.rect(104, 70, 50, 150, 25, mix(P.heal, P.ink, 0.15), { transform: 'rotate(22 128 140)' });
		k.mark('M112,116 L112,116 M128,160 L128,160 M144,126 L144,126 M122,190 L122,190 M148,176 L148,176', 10, light(P.heal));
		k.glint('M88,106 L88,164', 9);
		k.ground(128, 226, 66, 10);
	},
	toolbelt(k) { // a leather belt with a buckle, a pouch and a hammer hanging from it
		k.rect(22, 66, 212, 46, 10, P.leather);
		k.mark('M36,89 L92,89 M164,89 L220,89', 6, P.rope);
		k.path('M42,108 L102,108 L106,186 C106,204 96,212 74,212 C52,212 40,204 40,184 Z', P.wood);
		k.mark('M52,134 L94,134', 7);
		k.rect(166,104,28,26,6,P.leather);
		k.rect(172, 128, 18, 88, 8, P.wood);
		k.rect(142, 150, 78, 34, 8, P.steel);
		k.rect(104, 56, 56, 66, 10, P.brass);
		k.rect(118, 74, 28, 30, 5, P.leather, { shade: false });
		k.ground(128, 228, 84, 10);
	},
	rations(k) { // a slatted crate with a wedge of cheese and a ship's biscuit on top
		k.rect(48, 116, 160, 100, 8, P.wood);
		k.mark('M60,150 L196,150 M60,184 L196,184', 7);
		k.rect(48,116,160,12,6,mix(P.wood,P.paper_hi,0.3),{shade:false});
		k.path('M52,116 L52,90 L134,56 L134,116 Z', P.gold);
		k.mark('M74,106 L74,106 M104,92 L104,92 M112,106 L112,106', 12, P.brass);
		k.circle(180, 90, 32, mix(P.brass, P.paper, 0.5));
		k.mark('M170,80 L170,80 M190,82 L190,82 M180,100 L180,100', 9, P.ink_soft);
		k.ground(128, 228, 84, 10);
	},
	water_barrel(k) { // a small barrel with iron hoops and a drop
		k.path('M72,64 C44,108 44,172 72,216 L184,216 C212,172 212,108 184,64 Z', P.wood);
		k.ellipse(128, 64, 56, 16, mix(P.wood, P.paper_hi, 0.35));
		k.mark('M54,106 Q128,124 202,106 M54,176 Q128,194 202,176', 22, P.ink);
		k.mark('M54,106 Q128,124 202,106 M54,176 Q128,194 202,176', 11, P.steel);
		k.path('M128,126 C110,148 110,172 128,172 C146,172 146,148 128,126 Z', P.block, { shade: false });
		k.ground(128, 228, 72, 10);
	},
	small_sail(k) { // a short mast with a triangular sail and a boom, on a block of deck
		k.rect(70, 196, 116, 24, 8, P.wood);
		k.poly([[134, 44], [134, 184], [224, 184]], P.paper_hi);
		k.poly([[118, 70], [118, 184], [50, 184]], P.paper);
		k.mark('M134,100 L172,164', 6, P.ink_soft);
		k.rect(116, 22, 20, 182, 8, P.wood);
		k.circle(126, 28, 12, P.brass);
		k.ground(128, 228, 72, 9);
	},
	starvers_efficiency(k) { // an empty wooden bowl with a spoon resting in it
		k.path('M40,112 L216,112 C216,178 176,212 128,212 C80,212 40,178 40,112 Z', P.wood);
		k.ellipse(128, 112, 88, 20, mix(P.wood, P.ink, 0.5));
		k.line('M126,122 L236,84', P.steel, 14);
		k.ellipse(108, 128, 30, 17, P.steel, { transform: 'rotate(-20 108 128)' });
		k.ground(128, 228, 72, 10);
	},
	shipwrights_draft(k) { // a rolled plan with a ship drawn on it and a ruler across the front
		k.rect(58, 64, 140, 126, 6, P.paper_hi);
		k.rect(40, 58, 30, 138, 15, P.paper);
		k.rect(186, 58, 30, 138, 15, P.paper);
		k.mark('M86,138 L170,138 L154,162 L102,162 Z M128,138 L128,92 M128,96 L160,128', 7, P.ink_soft);
		k.rect(52, 182, 160, 32, 5, P.brass);
		k.mark('M76,182 L76,198 M104,182 L104,198 M132,182 L132,198 M160,182 L160,198 M188,182 L188,198', 7);
		k.ground(128, 228, 84, 9);
	},
	cannon_splitter(k) { // a small cannon with three balls flying out of the muzzle
		k.rect(26, 106, 112, 60, 22, IRON, { transform: 'rotate(-10 80 136)' });
		k.circle(76, 178, 32, P.wood);
		k.circle(76, 178, 9, P.brass, { shade: false });
		k.rect(128, 98, 26, 76, 8, P.brass, { transform: 'rotate(-10 140 136)' });
		k.circle(202, 66, 20, BALL);
		k.circle(230, 126, 20, BALL);
		k.circle(204, 184, 20, BALL);
		k.mark('M170,104 L184,84 M176,128 L206,128 M170,152 L184,168', 8, P.attack);
		k.ground(128, 226, 78, 10);
	},
	bandage(k) { // a roll of bandage with a stitched tail
		k.path('M110,176 L232,160 L242,206 L124,224 Z', P.bone);
		k.mark('M170,182 L186,204 M186,182 L170,204', 8, P.attack);
		k.circle(110, 118, 78, P.bone);
		k.mark('M110,118 m-54,0 a54,54 0 1,0 108,0 a54,54 0 1,0 -108,0', 7, P.paper_shade);
		k.circle(110, 118, 24, P.paper_shade, { shade: false });
		k.glint('M66,92 C74,76 86,66 100,62', 9);
		k.ground(128, 228, 84, 10);
	},
	single_focus(k) { // a bullseye with one arrow in the centre
		k.circle(112, 138, 78, P.attack);
		k.circle(112, 138, 54, P.paper_hi);
		k.circle(112, 138, 30, P.attack, { shade: false });
		k.line('M112,138 L220,40', P.wood, 9);
		k.poly([[204, 62], [222, 34], [238, 46]], P.block);
		k.poly([[186, 50], [214, 22], [232, 38]], P.block);
		k.ground(112, 224, 76, 10);
	},
	repeater_rail(k) { // a steel rail on a wooden stock with a row of bolts standing in it
		for (const x of [58, 98, 138, 178]) {
			k.rect(x - 6, 62, 12, 70, 4, P.wood);
			k.poly([[x - 14, 64], [x + 14, 64], [x, 28]], P.steel);
		}
		k.rect(28, 124, 200, 36, 8, P.steel);
		k.rect(28, 154, 200, 34, 8, P.wood);
		k.rect(26, 118, 24, 76, 8, P.brass);
		k.rect(206, 118, 24, 76, 8, P.brass);
		k.path('M110,190 L150,190 L140,214 L120,214 Z', P.leather);
		k.mark('M70,142 L190,142', 7);
		k.ground(128, 228, 84, 9);
	},
};
