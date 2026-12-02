// The icon kit: the style bible (docs/art/style-bible.md) as code. Every icon is drawn with these helpers, so the outline,
// the palette, the light and the contact shadow are the same on all of them, and changing one number changes every icon.
// Canvas: 256 x 256, the object centred around (128, 120), its contact shadow at y = 222.

const P = {
	ink: '#2A1D12', ink_soft: '#5B4632', paper: '#E7D6B0', paper_hi: '#F1E4C4', paper_shade: '#C9B48A',
	brass: '#C9A060', bone: '#E9E0CC', slate: '#1A1E28',
	attack: '#B33A22', block: '#6FA8E8', heal: '#3C9A68', gold: '#F2D24A', ink_dark: '#2A2E4C',
	// derived neutrals, mixed from the palette: wood and leather from brass and ink, steel from slate and bone
	purple: '#8A5CC2', purple_dark: '#4E2F78', // boss relics (Jared: the purple of his first ideas, so they stand out as rare)
	wood: '#9A6A3E', leather: '#6E4B30', steel: '#8C939B', rope: '#D2B47C',
};
const OUTLINE = 11;   // one weight for everything (about 2 px at 48 px, 2.8 px at 64; was 14, which ate small shapes)
const SHIFT = 13;     // the shadow crescent's offset: light from the top left

function hex2rgb(h) { return [1, 3, 5].map(i => parseInt(h.slice(i, i + 2), 16)); }
function mix(a, b, t) {
	const A = hex2rgb(a), B = hex2rgb(b);
	return '#' + A.map((v, i) => Math.round(v + (B[i] - v) * t).toString(16).padStart(2, '0')).join('');
}
const shade = c => mix(c, P.ink, 0.28);   // one flat shadow tone
const light = c => mix(c, P.paper_hi, 0.55); // the one highlight tone

let uid = 0;
class Kit {
	constructor(sil = false) { this.sil = sil; this.parts = []; this.h = 256; this.stack = []; this.maskId = null; this.boost = 1; } // boost: thicker outlines and marks (the buff icons, 2026-12-03)
	// a tall canvas (256 wide, h high) for big pieces such as the workbench tools: call first in the icon
	tall(h = 512) { this.h = h; return this; }
	// the places earlier shapes' ink sits, in draw order, so a mark never paints over an outline (details sit under strokes)
	markMask() {
		if (this.stack.length === 0) return null;
		if (this.maskId) return this.maskId;
		const id = 'k' + (uid++);
		this.parts.push(`<defs><mask id="${id}" maskUnits="userSpaceOnUse" x="-100" y="-100" width="500" height="${this.h + 200}"><rect x="-100" y="-100" width="500" height="${this.h + 200}" fill="white"/>${this.stack.join('')}</mask></defs>`);
		this.maskId = id;
		return id;
	}
	raw(s) { this.parts.push(s); return this; }
	// a filled shape with its shadow crescent and ink outline; tag is any svg shape ('rect', 'circle', 'path', 'polygon', 'ellipse')
	el(tag, attrs, fill, o = {}) {
		const tr = o.transform ? ` transform="${o.transform}"` : '';
		const evenodd = o.evenodd ? ' fill-rule="evenodd"' : '';
		if (this.sil) { this.parts.push(`<${tag} ${attrs}${tr}${evenodd} fill="#000" stroke="#000" stroke-width="${OUTLINE * this.boost}" stroke-linejoin="round"/>`); return this; }
		const id = 'm' + (uid++);
		const shape = (f, extra = '') => `<${tag} ${attrs}${evenodd} fill="${f}" ${extra}/>`;
		let s = `<g${tr}>`;
		if (o.shade !== false) {
			s += `<defs><mask id="${id}" maskUnits="userSpaceOnUse" x="-100" y="-100" width="500" height="500"><rect x="-100" y="-100" width="500" height="500" fill="black"/>${shape('white')}<g transform="translate(${-SHIFT} ${-SHIFT})">${shape('black')}</g></mask></defs>`;
		}
		s += shape(fill);
		if (o.shade !== false) s += `<g mask="url(#${id})">${shape(shade(fill))}</g>`;
		s += `<${tag} ${attrs}${evenodd} fill="none" stroke="${P.ink}" stroke-width="${OUTLINE * this.boost}" stroke-linejoin="round" stroke-linecap="round"/>`;
		s += '</g>';
		this.parts.push(s);
		this.stack.push(`<g${tr}><${tag} ${attrs}${evenodd} fill="white"/><${tag} ${attrs}${evenodd} fill="none" stroke="black" stroke-width="${OUTLINE * this.boost}" stroke-linejoin="round"/></g>`);
		this.maskId = null;
		return this;
	}
	rect(x, y, w, h, r, fill, o) { return this.el('rect', `x="${x}" y="${y}" width="${w}" height="${h}" rx="${r}"`, fill, o); }
	circle(cx, cy, r, fill, o) { return this.el('circle', `cx="${cx}" cy="${cy}" r="${r}"`, fill, o); }
	ellipse(cx, cy, rx, ry, fill, o) { return this.el('ellipse', `cx="${cx}" cy="${cy}" rx="${rx}" ry="${ry}"`, fill, o); }
	poly(pts, fill, o) { return this.el('polygon', `points="${pts.map(p => p.join(',')).join(' ')}"`, fill, o); }
	path(d, fill, o) { return this.el('path', `d="${d}"`, fill, o); }
	// a thick stroke with an ink outline (cords, magnet arms, handles); no shadow
	line(d, color, w = 24, o = {}) {
		const tr = o.transform ? ` transform="${o.transform}"` : '';
		if (this.sil) { this.parts.push(`<path d="${d}"${tr} fill="none" stroke="#000" stroke-width="${w + 2 * OUTLINE * this.boost}" stroke-linecap="round" stroke-linejoin="round"/>`); return this; }
		this.parts.push(`<g${tr}><path d="${d}" fill="none" stroke="${P.ink}" stroke-width="${w + 2 * OUTLINE * this.boost}" stroke-linecap="round" stroke-linejoin="round"/><path d="${d}" fill="none" stroke="${color}" stroke-width="${w}" stroke-linecap="round" stroke-linejoin="round"/></g>`);
		this.stack.push(`<g${tr}><path d="${d}" fill="none" stroke="black" stroke-width="${w + 2 * OUTLINE * this.boost}" stroke-linecap="round" stroke-linejoin="round"/><path d="${d}" fill="none" stroke="white" stroke-width="${w}" stroke-linecap="round" stroke-linejoin="round"/></g>`);
		this.maskId = null;
		return this;
	}
	// a thin ink mark (ribs, glints, contour lines): no outline
	mark(d, w = 7, color = P.ink, o = {}) {
		if (this.sil) return this;
		const tr = o.transform ? ` transform="${o.transform}"` : '';
		const mk = this.markMask();
		const p = `<path d="${d}"${tr} fill="none" stroke="${color}" stroke-width="${w * this.boost}" stroke-linecap="round" stroke-linejoin="round"/>`;
		this.parts.push(mk ? `<g mask="url(#${mk})">${p}</g>` : p);
		return this;
	}
	// the one small highlight, in the light tone, top left of a shape
	glint(d, w = 8) { return this.mark(d, w, P.paper_hi); }
	// the small soft-edged flat shadow under it, so it sits on the table
	ground(cx = 128, cy = 224, rx = 70, ry = 12) {
		if (this.sil || this.noGround) return this; // (sprites for held tools are exported without it)
		this.parts.unshift(`<ellipse cx="${cx}" cy="${cy}" rx="${rx}" ry="${ry}" fill="${P.ink}" opacity="0.28"/>`);
		return this;
	}
	svg(size = 256) { return `<svg xmlns="http://www.w3.org/2000/svg" width="${size}" height="${Math.round(size * this.h / 256)}" viewBox="0 0 256 ${this.h}">${this.parts.join('')}</svg>`; }
	inner() { return this.parts.join(''); }
}
module.exports = { P, Kit, mix, shade, light, OUTLINE };
