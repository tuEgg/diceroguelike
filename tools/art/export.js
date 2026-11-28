// node export.js [--dry] : renders the icon sets into the game's GameMaker sprites (../../sprites/*) and rewrites each
// sprite's .yy (frames, keyframes, size, origin). Run it with GameMaker CLOSED, then reopen the project.
//   sKeepsake      51 frames 65x65     one per keepsake, in the order of scKeepsakes.gml (it rewrites each sub_image)
//   sCores         12 frames 81x81     the cores (compass and lodestone get their own frames, 10 and 11)
//   sConsumables   10 frames 76x76     the potions
//   sToolSilhouettes  4 frames 76x76   the small tool icons: hammer, cutters, drill, bin
//   sHammer sDrill sScissors           the big workbench tools, origin at the grip
//   sWorkbenchBin  2 frames 128x128    the workbench Bin, empty and full (a new sprite, added to the project file)
const fs = require('fs');
const path = require('path');
const { Resvg } = require('@resvg/resvg-js');
const { Kit } = require('./kit');

const root = path.resolve(__dirname, '..', '..');
const spriteDir = n => path.join(root, 'sprites', n);
const dry = process.argv.includes('--dry');

const sets = {};
for (const f of ['icons', 'cores', 'sets/keepsakes_a', 'sets/keepsakes_b', 'sets/keepsakes_c', 'sets/potions_tools', 'sets/workbench']) Object.assign(sets, require('./' + f));
const wbmod = require('./sets/workbench');

// ---- rendering
function kitFor(name, opts = {}) { const k = new Kit(false); if (opts.noGround) k.noGround = true; sets[name](k); return k; }
function drawKit(k, w, h, vb) {
	const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}" viewBox="${vb}">${k.inner()}</svg>`;
	const r = new Resvg(svg, { fitTo: { mode: 'width', value: w } }).render();
	return { png: r.asPng(), w: r.width, h: r.height, px: r.pixels };
}
const squareVB = '8 4 240 240'; // the square icons: a little tighter than the 256 canvas
function icon(name, size) { return drawKit(kitFor(name), size, size, squareVB); }
function bbox(r) {
	let x0 = r.w, y0 = r.h, x1 = -1, y1 = -1;
	for (let y = 0; y < r.h; y++) for (let x = 0; x < r.w; x++) if (r.px[(y * r.w + x) * 4 + 3] > 12) { x0 = Math.min(x0, x); x1 = Math.max(x1, x); y0 = Math.min(y0, y); y1 = Math.max(y1, y); }
	return { l: x0, t: y0, r: x1, b: y1 };
}

// ---- writing a sprite (shared with export_glyphs.js)
const { writeSprite } = require('./spritewrite')(root, dry);

// ---- keepsakes: order and ids from the code
const ksPath = path.join(root, 'scripts', 'scKeepsakes', 'scKeepsakes.gml');
let ks = fs.readFileSync(ksPath, 'utf8');
const ksCrlf = ks.includes('\r\n');
ks = ks.replace(/\r\n/g, '\n');
const alias = { nav_chart: 'navigation_chart', medallion_of_the_deep: 'medallion_of_the_sea' };
const blocks = [...ks.matchAll(/\n\t(ks_\w+) = \{[\s\S]*?\n\t\};/g)];
const ksList = [];
for (const b of blocks) {
	const id = (b[0].match(/_id:\s*"(\w+)"/) || [])[1];
	if (!id) continue;
	if (!sets[alias[id] || id]) throw new Error('no icon for keepsake ' + id);
	ksList.push({ id, icon: alias[id] || id, start: b.index, text: b[0] });
}
console.log(ksList.length + ' keepsakes');
let newKs = ks;
// rewrite sub_image per block, from the end so offsets hold
[...ksList.entries()].reverse().forEach(([n, k]) => {
	const t = k.text.replace(/sub_image:\s*\d*/, 'sub_image: ' + n);
	newKs = newKs.slice(0, k.start) + t + newKs.slice(k.start + k.text.length);
});

writeSprite('sKeepsake', ksList.map(k => icon(k.icon, 65).png), 65, 65, 32, 32);
writeSprite('sCores', ['core_weighted', 'core_loaded', 'core_edge', 'core_binary', 'core_bell', 'core_dome', 'core_odd', 'core_even', 'core_dual', 'core_tower', 'core_compass', 'core_lodestone'].map(n => icon(n, 81).png), 81, 81, 40, 40);
writeSprite('sConsumables', ['riggers_tonic', 'bilge_purge_flask', 'artisans_ember_draught', 'corsairs_gambit', 'mirage_brew', 'crows_nest_clarity', 'grog_of_grit', 'captains_brew', 'navigators_brew', 'healing_flask'].map(n => icon('potion_' + n, 76).png), 76, 76, 38, 38);
writeSprite('sToolSilhouettes', ['tool_hammer', 'tool_cutters', 'tool_drill', 'tool_bin'].map(n => icon(n, 76).png), 76, 76, 38, 38);
const bin = [0, 1].map(i => icon(i ? 'wb_bin_full' : 'wb_bin', 128).png);
writeSprite('sWorkbenchBin', bin, 128, 128, 64, 64);

// ---- the big tools: 256 x 512 art at 1.35 px per unit, origin at the grip. grip and working points are in art units.
const S = 1.35, TW = Math.round(256 * S), TH = Math.round(512 * S);
const tool = (name, kit, grip) => { const r = drawKit(kit, TW, TH, '0 0 256 512'); return { r, png: r.png, bb: bbox(r), ox: Math.round(grip[0] * S), oy: Math.round(grip[1] * S) }; };
const mk = (name, fn) => { const k = new Kit(false); k.noGround = true; fn(k); return k; };
const hammer = tool('hammer', mk('h', sets.wb_hammer), [128, 400]);
const drills = [0, 2, 4, 0, -2, -4].map(dy => tool('drill', mk('d', k => wbmod.drill_phase(k, dy)), [128, 290]));
const cutOpen = tool('cutters', mk('c', k => wbmod.cutters_angle(k, 17.5)), [128, 300]);
const cutShut = tool('cutters', mk('c', k => wbmod.cutters_angle(k, 3)), [128, 300]);
writeSprite('sHammer', [hammer.png], TW, TH, hammer.ox, hammer.oy, { origin: 9 });
writeSprite('sDrill', drills.map(d => d.png), TW, TH, drills[0].ox, drills[0].oy, { origin: 9 });
writeSprite('sScissors', [cutOpen.png, cutShut.png], TW, TH, cutOpen.ox, cutOpen.oy, { origin: 9 });
const rel = (t) => ({ l: t.bb.l - t.ox, t: t.bb.t - t.oy, r: t.bb.r - t.ox, b: t.bb.b - t.oy });
console.log('tool boxes from the grip (sprite px):');
console.log(' hammer  ', JSON.stringify(rel(hammer)), 'head centre y from grip', Math.round((88 - 400) * S));
console.log(' drill   ', JSON.stringify(rel(drills[0])), 'tip y from grip', Math.round((490 - 290) * S), 'chuck centre y from grip', Math.round((357 - 290) * S));
console.log(' cutters ', JSON.stringify(rel(cutOpen)));

if (!dry) { fs.writeFileSync(ksPath, ksCrlf ? newKs.replace(/\n/g, '\r\n') : newKs); console.log('scKeepsakes.gml: sub_image rewritten'); }
