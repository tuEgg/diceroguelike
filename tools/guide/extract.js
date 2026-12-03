// Pulls every enemy, its move table, its passive and the encounter lists out of the GML into one JSON file.
const fs = require('fs');
const root = require('path').resolve(__dirname, '..', '..') + '/';
const files = ['scripts/scEnemies/scEnemies.gml', 'scripts/scActTwo/scActTwo.gml', 'scripts/scActThree/scActThree.gml', 'scripts/scActThreeB/scActThreeB.gml', 'scripts/scActThreeBoss/scActThreeBoss.gml', 'scripts/scEnemyRules/scEnemyRules.gml'];
const src = files.map(f => fs.readFileSync(root + f, 'utf8').replace(/\r\n/g, '\n')).join('\n');

// split at top level commas, honouring quotes and brackets
function splitTop(s) {
	const out = []; let depth = 0, q = null, cur = '';
	for (let i = 0; i < s.length; i++) {
		const c = s[i];
		if (q) { cur += c; if (c === q && s[i - 1] !== '\\') q = null; continue; }
		if (c === '"') { q = c; cur += c; continue; }
		if ('([{'.includes(c)) depth++;
		if (')]}'.includes(c)) depth--;
		if (c === ',' && depth === 0) { out.push(cur); cur = ''; continue; }
		cur += c;
	}
	if (cur.trim()) out.push(cur);
	return out.map(x => x.trim()).filter(x => x.length);
}
function val(v) {
	v = v.trim();
	if (/^-?[\d.]+$/.test(v)) return parseFloat(v);
	if (v[0] === '"') return v.slice(1, -1);
	if (v === 'true') return true;
	if (v === 'false') return false;
	return v; // identifier
}
function parseObj(body) {
	const o = {};
	for (const kv of splitTop(body)) {
		const m = kv.match(/^(\w+)\s*:\s*([\s\S]*)$/);
		if (m) o[m[1]] = val(m[2]);
	}
	return o;
}
// move tables: var X = [ { ... }, ... ];
const tables = {};
const tre = /(?:var\s+)?(\w+)\s*=\s*\[\s*\n([\s\S]*?)\n\s*\];/g;
let m;
while ((m = tre.exec(src))) {
	if (!/\{\s*dice_amount/.test(m[2])) continue;
	const moves = [];
	const ore = /\{([^{}]*dice_amount[^{}]*)\}/g; let o;
	const body = m[2].replace(/\/\/[^\n]*/g, '');
	while ((o = ore.exec(body))) moves.push(parseObj(o[1]));
	tables[m[1]] = moves;
}
// templates: NAME = { ... name: "x", ... desc: "y"
function template(name) {
	const re = new RegExp('(?:^|[^\\w.])' + name + '\\s*=\\s*\\{');
	const mm = re.exec(src);
	if (!mm) return null;
	const chunk = src.slice(mm.index, mm.index + 3500);
	const nm = chunk.match(/\bname:\s*"([^"]*)"/), ds = chunk.match(/\bdesc:\s*"((?:[^"\\]|\\.)*)"/), am = chunk.match(/\bamount:\s*(-?\d+)/), du = chunk.match(/\bduration:\s*(-?\d+)/);
	return { id: name, name: nm ? nm[1] : name, desc: ds ? ds[1] : '', amount: am ? +am[1] : null };
}
const enemies = [];
const ere = /enemy_create\("([^"]+)",\s*(\d+),\s*([\d.]+),\s*(\d+),\s*(\d+),\s*(\d+),\s*(\w+),\s*"(\w+)"(?:,\s*(true|false))?(?:,\s*(\w+))?\)/g;
while ((m = ere.exec(src))) {
	const [, name, frame, , hp, bounty, block, mv, order, elite, passive] = m;
	enemies.push({ name, frame: +frame, hp: +hp, bounty: +bounty, startBlock: +block, movesVar: mv, order, elite: elite === 'true', passiveVar: passive || null, passive: passive ? template(passive) : null, moves: tables[mv] || null });
}
// encounters from scMap
const map = fs.readFileSync(root + 'scripts/scMap/scMap.gml', 'utf8').replace(/\r\n/g, '\n');
const enc = {};
const cre = /case "((?:Early|Encounter|Reach|Edge|Elite|Reach Elite|Edge Elite|Alignment) ?\d+)":\s*\n([\s\S]*?)break;/g;
while ((m = cre.exec(map))) {
	enc[m[1]] = [...m[2].matchAll(/enemy_find_by_name\("([^"]+)"\)/g)].map(x => x[1]);
}
fs.writeFileSync((process.argv[2] || __dirname + '/out/data.json'), JSON.stringify({ enemies, tables: Object.keys(tables), enc }, null, 1));
console.log(enemies.length, 'enemies', Object.keys(enc).length, 'encounters', enemies.filter(e => !e.moves).map(e => e.name + ':' + e.movesVar));
