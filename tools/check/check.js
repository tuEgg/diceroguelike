// Static checks for things GameMaker only finds at runtime. Run before committing: node tools/check/check.js
// It can't prove the game works; it catches the mistakes that have cost us a playtest round (docs/context/traps.md).
const fs = require('fs');
const path = require('path');
const root = path.resolve(__dirname, '..', '..');
const read = (p) => fs.readFileSync(path.join(root, p), 'utf8');
const problems = [];
const fail = (msg) => problems.push(msg);

// every .gml under scripts/ and objects/
const gml = [];
(function walk(dir) {
	for (const e of fs.readdirSync(path.join(root, dir), { withFileTypes: true })) {
		const p = dir + '/' + e.name;
		if (e.isDirectory()) walk(p);
		else if (e.name.endsWith('.gml')) gml.push(p);
	}
})('scripts');
(function walk(dir) {
	for (const e of fs.readdirSync(path.join(root, dir), { withFileTypes: true })) {
		const p = dir + '/' + e.name;
		if (e.isDirectory()) walk(p);
		else if (e.name.endsWith('.gml')) gml.push(p);
	}
})('objects');
const src = {};
for (const f of gml) src[f] = read(f).replace(/\r\n/g, '\n');
const lineOf = (text, i) => text.slice(0, i).split('\n').length;

// sEnemies frame count
const frames = (read('sprites/sEnemies/sEnemies.yy').match(/"resourceType":"GMSpriteFrame"/g) || []).length;

// enemy definitions: name -> sprite index (commented-out lines are ignored)
const defs = new Map();
for (const f of gml) {
	src[f].split('\n').forEach((line, n) => {
		if (/^\s*\/\//.test(line)) return;
		for (const m of line.matchAll(/enemy_create\(\s*"([^"]+)"\s*,\s*(\d+)/g)) {
			if (defs.has(m[1])) fail(`duplicate enemy "${m[1]}" (${f}:${n + 1} and ${defs.get(m[1]).where})`);
			defs.set(m[1], { idx: +m[2], where: `${f}:${n + 1}` });
			// the frame is the enemy's place in the art list (docs/art/enemy-prompts.md); a frame past the end of the sprite is a placeholder until its art is imported
			// real art (a frame the sprite has) is drawn with the enemy_look tint and size: a colour wash would stain it
			if (+m[2] < frames && /enemy_look\(/.test(line) && /make_colour_rgb|make_color_rgb/.test(line)) fail(`${f}:${n + 1} "${m[1]}" has real art (frame ${m[2]}) but a placeholder colour wash; use c_white`);
		}
	});
}

// the frames are the art list order: unique and without gaps, or the doc and the sprite drift apart
{
	const used = new Map();
	for (const [name, d] of defs) { if (used.has(d.idx)) fail(`enemies "${used.get(d.idx)}" and "${name}" share sEnemies frame ${d.idx}`); used.set(d.idx, name); }
	for (let i = 0; i < defs.size; i++) if (!used.has(i)) fail(`no enemy has sEnemies frame ${i} (frames must run 0 to ${defs.size - 1} with no gaps)`);
}

// names that must exist: enemy_find_by_name("X"), summon: "X", enemy_summon(..., "X")
for (const f of gml) {
	const t = src[f];
	const uses = [/enemy_find_by_name\(\s*"([^"]+)"/g, /\bsummon:\s*"([^"]+)"/g, /enemy_summon\(\s*"([^"]+)"/g];
	for (const re of uses) for (const m of t.matchAll(re)) {
		if (/^\s*\/\//.test(t.split('\n')[lineOf(t, m.index) - 1])) continue;
		if (!defs.has(m[1])) fail(`${f}:${lineOf(t, m.index)} unknown enemy "${m[1]}"`);
	}
}

// ds_exists must go through ds_safe_exists (web build stops on ds_exists(undefined))
for (const f of gml) {
	src[f].split('\n').forEach((line, n) => {
		if (/(^|[^_a-z])ds_exists\(/.test(line) && !/^\s*\/\//.test(line) && !/ds_safe_exists/.test(line) && !f.endsWith('scHelpers.gml')) fail(`${f}:${n + 1} ds_exists: use ds_safe_exists`);
	});
}

// scripts/objects registered in the project file, and every .gml has its .yy
const yyp = read('Tides of Fortune.yyp');
for (const kind of ['scripts', 'objects']) {
	for (const d of fs.readdirSync(path.join(root, kind), { withFileTypes: true })) {
		if (!d.isDirectory()) continue;
		if (!yyp.includes(`${kind}/${d.name}/${d.name}.yy`)) fail(`${kind}/${d.name} is not in Tides of Fortune.yyp`);
		if (!fs.existsSync(path.join(root, kind, d.name, d.name + '.yy'))) fail(`${kind}/${d.name} has no .yy`);
	}
}

// the boss and encounter helpers name real enemies
for (const m of src['scripts/scMap/scMap.gml'].matchAll(/return "([^"]+)";/g)) {
	const ctx = src['scripts/scMap/scMap.gml'].slice(Math.max(0, m.index - 200), m.index);
	if (/chapter_boss_name/.test(ctx) && !defs.has(m[1])) fail(`chapter_boss_name returns unknown enemy "${m[1]}"`);
}

console.log(`${defs.size} enemies, ${frames} sEnemies frames, ${gml.length} .gml files checked`);
if (problems.length) { console.log('\n' + problems.length + ' problem(s):\n- ' + problems.join('\n- ')); process.exit(1); }
console.log('ok');
