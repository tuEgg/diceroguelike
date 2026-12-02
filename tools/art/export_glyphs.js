// node export_glyphs.js [--dry] : renders the white UI glyphs (sets/glyphs.js) into sDebuffIcon, sIntentIcons and
// sKeywordIcons, keeping each sprite's current size and origin (read from its .yy). The game tints them in code.
// Run it with GameMaker CLOSED, then reopen the project. Frame orders (the indexes the code uses):
const fs = require('fs');
const path = require('path');
const { Resvg } = require('@resvg/resvg-js');
const { Kit } = require('./kit');

const root = path.resolve(__dirname, '..', '..');
const dry = process.argv.includes('--dry');
const { writeSprite, spriteDir } = require('./spritewrite')(root, dry);
const sets = require('./sets/glyphs');

const ORDER = {
	// scDebuffs icon_index: one frame per template
	sDebuffIcon: ['debuff_mock', 'debuff_barnacle_bind', 'buff_intel', 'buff_might', 'buff_balance', 'debuff_rot', 'buff_shiny_scales',
		'buff_spines', 'buff_turtle_shell', 'debuff_heartache', 'debuff_bind', 'debuff_stunned', 'debuff_overwhelm', 'buff_reserve',
		'buff_intel_lasting', 'buff_conch_layers'],
	// oCombat Draw_64 and scCombatScripts intent lookups
	sIntentIcons: ['intent_attack', 'intent_block', 'intent_heal', 'intent_other', 'intent_unknown', 'intent_exit', 'intent_attack_block'],
	// global.keywords index (oRunManager Create_0), keyword_from_index (scHelpers)
	sKeywordIcons: ['keyword_stowaway', 'keyword_favourite', 'keyword_coin', 'keyword_multitype', 'keyword_followthrough', 'keyword_exclusive',
		'keyword_loose', 'keyword_sticky', 'keyword_might', 'keyword_balance', 'keyword_overboard'],
};

const onlyArg = process.argv.find(a => a.startsWith('--only='));
const only = onlyArg ? onlyArg.slice(7) : null; // --only=sDebuffIcon renders just that sprite
for (const [name, list] of Object.entries(ORDER)) {
	if (only && name !== only) continue;
	const yy = fs.readFileSync(path.join(spriteDir(name), name + '.yy'), 'utf8');
	const g = (key) => +yy.match(new RegExp('"' + key + '":(-?[0-9.]+)'))[1];
	const w = g('width'), h = g('height'), ox = g('xorigin'), oy = g('yorigin');
	const frames = list.map(n => {
		const k = new Kit(false);
		k.boost = (name === 'sDebuffIcon') ? 1.4 : 1; // thicker lines on the buff and debuff icons (Jared, 2026-12-03)
		sets[n](k);
		const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}" viewBox="0 0 256 256">${k.inner()}</svg>`;
		return new Resvg(svg).render().asPng();
	});
	writeSprite(name, frames, w, h, ox, oy);
}
