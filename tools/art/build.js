// node build.js : draws every icon in icons.js to out/icons/<name>.svg + .png (256 px) and a contact sheet
// out/contact.png: each icon big on a parchment card, small, as a solid silhouette, and on a dark card.
const fs = require('fs');
const path = require('path');
const { Resvg } = require('@resvg/resvg-js');
const { Kit, P } = require('./kit');
const icons = Object.assign({}, require('./icons'), require('./cores'));

const out = path.join(__dirname, 'out');
fs.mkdirSync(path.join(out, 'icons'), { recursive: true });
const render = (svg, w) => new Resvg(svg, { fitTo: { mode: 'width', value: w }, font: { loadSystemFonts: true } }).render().asPng();

const allNames = Object.keys(icons);
const draw = (name, sil = false) => { const k = new Kit(sil); icons[name](k); return k; };
for (const n of allNames) {
	const k = draw(n);
	fs.writeFileSync(path.join(out, 'icons', n + '.svg'), k.svg());
	fs.writeFileSync(path.join(out, 'icons', n + '.png'), render(k.svg(), 256));
}

function sheet(names, file) {
const cols = 6, cw = 250, ch = 400, pad = 20;
const rows = Math.ceil(names.length / cols);
const W = cols * cw + pad * 2, H = rows * ch + pad * 2 + 20;
let s = `<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}" viewBox="0 0 ${W} ${H}"><rect width="${W}" height="${H}" fill="#3a2a1c"/>`;
names.forEach((n, i) => {
	const x = pad + (i % cols) * cw, y = pad + 20 + Math.floor(i / cols) * ch;
	s += `<rect x="${x + 4}" y="${y}" width="${cw - 8}" height="${ch - 8}" rx="10" fill="${P.paper}"/>`;
	s += `<text x="${x + cw / 2}" y="${y + 24}" font-size="17" font-family="serif" text-anchor="middle" fill="${P.ink}">${n.replace(/_/g, ' ')}</text>`;
	const place = (sil, px, py, size) => `<svg x="${px}" y="${py}" width="${size}" height="${size}" viewBox="0 0 256 256">${draw(n, sil).inner()}</svg>`;
	s += place(false, x + 25, y + 34, 200);
	s += place(false, x + 20, y + 248, 64);
	s += `<rect x="${x + 98}" y="${y + 244}" width="72" height="72" rx="6" fill="${P.paper_hi}"/>` + place(true, x + 106, y + 252, 56);
	s += `<rect x="${x + 176}" y="${y + 244}" width="64" height="72" rx="6" fill="${P.slate}"/>` + place(false, x + 180, y + 248, 56);
	s += `<text x="${x + 52}" y="${y + 336}" font-size="12" font-family="sans-serif" text-anchor="middle" fill="${P.ink_soft}">64 px</text>`;
	s += `<text x="${x + 134}" y="${y + 336}" font-size="12" font-family="sans-serif" text-anchor="middle" fill="${P.ink_soft}">silhouette</text>`;
	s += `<text x="${x + 208}" y="${y + 336}" font-size="12" font-family="sans-serif" text-anchor="middle" fill="${P.ink_soft}">dark</text>`;
});
s += '</svg>';
fs.writeFileSync(path.join(out, file), render(s, W));
}
sheet(allNames.filter(n => !n.startsWith('core_')), 'contact.png');
sheet(allNames.filter(n => n.startsWith('core_')), 'cores.png');
console.log(allNames.length + ' icons -> ' + out);
