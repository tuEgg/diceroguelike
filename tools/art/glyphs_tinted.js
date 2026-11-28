// node glyphs_tinted.js : out/glyphs_tinted.png, every glyph multiplied by its in-game tint on a dark card at 32 px (and 52 px
// for the buffs), to check they stay legible tinted. The tints are the colours the game passes to draw_sprite_ext.
const fs = require('fs');
const path = require('path');
const { Resvg } = require('@resvg/resvg-js');
const { Kit, P } = require('./kit');
const g = require('./sets/glyphs');

const tint = {
	intent_attack: '#B33A22', intent_block: '#6FA8E8', intent_heal: '#3C9A68', intent_other: '#7A7A7A', intent_unknown: '#404040', intent_exit: '#FFA040', intent_attack_block: '#B33A22',
	debuff_mock: '#FF0000', debuff_barnacle_bind: '#00FFFF', debuff_bind: '#404040', debuff_stunned: '#FFFFFF', debuff_rot: '#00A000', debuff_overwhelm: '#FF0000',
	buff_shiny_scales: '#00FFFF', buff_spines: '#643C00', buff_reserve: '#00FF00', buff_intel: '#D2D200', buff_intel_lasting: '#E6BE28', buff_might: '#FFA040',
	buff_balance: '#0000FF', buff_turtle_shell: '#28963C', buff_conch_layers: '#3CB4F0', debuff_heartache: '#A03220',
	keyword_stowaway: '#00FFFF', keyword_favourite: '#00FF00', keyword_coin: '#FFFF00', keyword_multitype: '#C0C0C0', keyword_followthrough: '#FF0000',
	keyword_exclusive: '#008080', keyword_loose: '#404040', keyword_sticky: '#404040', keyword_might: '#FFFFFF', keyword_balance: '#FFFFFF', keyword_overboard: '#4682B4',
};
const names = Object.keys(g);
const rgb = h => [1, 3, 5].map(i => parseInt(h.slice(i, i + 2), 16) / 255);
const glyph = (n, x, y, size, id) => {
	const k = new Kit(false); g[n](k);
	const [r, gg, b] = rgb(tint[n] || '#FFFFFF');
	return `<defs><filter id="t${id}" color-interpolation-filters="sRGB"><feColorMatrix type="matrix" values="${r} 0 0 0 0 0 ${gg} 0 0 0 0 0 ${b} 0 0 0 0 0 1 0"/></filter></defs>` +
		`<svg x="${x}" y="${y}" width="${size}" height="${size}" viewBox="0 0 256 256"><g filter="url(#t${id})">${k.inner()}</g></svg>`;
};
const cols = 6, cw = 190, ch = 100, pad = 14, rows = Math.ceil(names.length / cols);
const Wd = cols * cw + pad * 2, Ht = rows * ch + pad * 2;
let s = `<svg xmlns="http://www.w3.org/2000/svg" width="${Wd}" height="${Ht}" viewBox="0 0 ${Wd} ${Ht}"><rect width="${Wd}" height="${Ht}" fill="${P.slate}"/>`;
names.forEach((n, i) => {
	const x = pad + (i % cols) * cw, y = pad + Math.floor(i / cols) * ch;
	s += `<rect x="${x + 3}" y="${y + 3}" width="${cw - 6}" height="${ch - 6}" rx="8" fill="#2a3040"/>`;
	s += glyph(n, x + 14, y + 12, 32, i * 2) + glyph(n, x + 62, y + 12, 52, i * 2 + 1);
	s += glyph(n, x + 126, y + 12, 24, i * 2 + 500);
	s += `<text x="${x + cw / 2}" y="${y + 84}" font-size="11" font-family="sans-serif" text-anchor="middle" fill="#bbb">${n.replace(/_/g, ' ')}</text>`;
});
s += '</svg>';
fs.writeFileSync(path.join(__dirname, 'out', 'glyphs_tinted.png'), new Resvg(s, { fitTo: { mode: 'width', value: Wd * 2 }, font: { loadSystemFonts: true } }).render().asPng());
console.log('out/glyphs_tinted.png');
