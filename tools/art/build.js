// node build.js [set ...] : draws every icon of the named sets (default: all) to out/icons/<name>.svg + .png (256 px),
// and one contact sheet per set, out/<set>.png: each icon big on a parchment card, at 48 px, as a solid silhouette, and on
// a dark card. A set is a file exporting { icon_name(kit) }: icons.js (keepsakes), cores.js, and everything in sets/.
const fs = require('fs');
const path = require('path');
const { Resvg } = require('@resvg/resvg-js');
const { Kit, P } = require('./kit');

const sets = { keepsakes: './icons', cores: './cores' };
const dir = path.join(__dirname, 'sets');
if (fs.existsSync(dir)) for (const f of fs.readdirSync(dir)) if (f.endsWith('.js')) sets[f.slice(0, -3)] = './sets/' + f.slice(0, -3);
const wanted = process.argv.length > 2 ? process.argv.slice(2) : Object.keys(sets);

const out = path.join(__dirname, 'out');
fs.mkdirSync(path.join(out, 'icons'), { recursive: true });
const render = (svg, w) => new Resvg(svg, { fitTo: { mode: 'width', value: w }, font: { loadSystemFonts: true } }).render().asPng();

function sheet(set, icons, file) {
	const names = Object.keys(icons);
	const draw = (name, sil = false) => { const k = new Kit(sil); icons[name](k); return k; };
	for (const n of names) {
		const k = draw(n);
		fs.writeFileSync(path.join(out, 'icons', n + '.svg'), k.svg());
		fs.writeFileSync(path.join(out, 'icons', n + '.png'), render(k.svg(), 256));
	}
	const cols = 6, cw = 250, ch = 400, pad = 20;
	const rows = Math.ceil(names.length / cols);
	const W = cols * cw + pad * 2, H = rows * ch + pad * 2 + 20;
	let s = `<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}" viewBox="0 0 ${W} ${H}"><rect width="${W}" height="${H}" fill="#3a2a1c"/>`;
	names.forEach((n, i) => {
		const x = pad + (i % cols) * cw, y = pad + 20 + Math.floor(i / cols) * ch;
		s += `<rect x="${x + 4}" y="${y}" width="${cw - 8}" height="${ch - 8}" rx="10" fill="${P.paper}"/>`;
		s += `<text x="${x + cw / 2}" y="${y + 24}" font-size="17" font-family="serif" text-anchor="middle" fill="${P.ink}">${n.replace(/_/g, ' ')}</text>`;
		const place = (sil, px, py, size) => { const k = draw(n, sil), m = Math.max(256, k.h), w = size * 256 / m, h = size * k.h / m; return `<svg x="${px + (size - w) / 2}" y="${py + (size - h) / 2}" width="${w}" height="${h}" viewBox="0 0 256 ${k.h}">${k.inner()}</svg>`; };
		s += place(false, x + 25, y + 34, 200);
		s += place(false, x + 16, y + 252, 48);
		s += `<rect x="${x + 90}" y="${y + 244}" width="72" height="72" rx="6" fill="${P.paper_hi}"/>` + place(true, x + 102, y + 256, 48);
		s += `<rect x="${x + 176}" y="${y + 244}" width="64" height="72" rx="6" fill="${P.slate}"/>` + place(false, x + 184, y + 256, 48);
		s += `<text x="${x + 40}" y="${y + 336}" font-size="12" font-family="sans-serif" text-anchor="middle" fill="${P.ink_soft}">48 px</text>`;
		s += `<text x="${x + 126}" y="${y + 336}" font-size="12" font-family="sans-serif" text-anchor="middle" fill="${P.ink_soft}">silhouette</text>`;
		s += `<text x="${x + 208}" y="${y + 336}" font-size="12" font-family="sans-serif" text-anchor="middle" fill="${P.ink_soft}">dark</text>`;
	});
	s += '</svg>';
	fs.writeFileSync(path.join(out, file), render(s, W));
	console.log(set + ': ' + names.length + ' icons -> out/' + file);
}
for (const set of wanted) {
	if (!sets[set]) { console.log('no set ' + set + ' (have: ' + Object.keys(sets).join(', ') + ')'); continue; }
	sheet(set, require(sets[set]), (set === 'keepsakes' ? 'contact' : set) + '.png');
}
