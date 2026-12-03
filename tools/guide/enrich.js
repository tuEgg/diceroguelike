// data.json -> guide-data.json: effective numbers (attack boost in), expected damage per turn, encounter totals
const fs = require('fs');
const sc = __dirname + '/out/';
const d = JSON.parse(fs.readFileSync(sc + 'data.json', 'utf8'));
const BOOST = 0.2;
const root = require('path').resolve(__dirname, '..', '..') + '/';

// the Pirate King's later bars (not in enemy_create): from the source
const king = d.enemies.find(e => e.name === 'Pirate King');
const kingSrc = fs.readFileSync(root + 'scripts/scActThreeBoss/scActThreeBoss.gml', 'utf8').replace(/\r\n/g, '\n');
function tableFrom(src, name) {
	const m = new RegExp('var\\s+' + name + '\\s*=\\s*\\[\\s*\\n([\\s\\S]*?)\\n\\s*\\];').exec(src);
	const out = [];
	for (const o of m[1].replace(/\/\/[^\n]*/g, '').matchAll(/\{([^{}]*dice_amount[^{}]*)\}/g)) {
		const obj = {};
		for (const kv of o[1].split(/,\s*(?=\w+\s*:)/)) { const mm = kv.match(/^\s*(\w+)\s*:\s*([\s\S]*?)\s*$/); if (mm) { let v = mm[2]; if (/^-?[\d.]+$/.test(v)) v = parseFloat(v); else if (v[0] === '"') v = v.slice(1, -1); else if (v === 'true') v = true; else if (v === 'false') v = false; obj[mm[1]] = v; } }
		out.push(obj);
	}
	return out;
}
king.phases = [
	{ title: 'Bar 1: the Captain', hp: 90, order: 'weighted', moves: tableFrom(kingSrc, 'king_p1'), note: 'Impounds your biggest die in a Pirate Strongbox on turn 1 (break the box to get it back).' },
	{ title: 'Bar 2: the Pact', hp: 80, order: 'ordered', moves: tableFrom(kingSrc, 'king_p2'), note: 'Calls a Marine as the bar starts. Fixed move order, the next two moves are shown. Mist (your dice face down) on the two attack moves.' },
	{ title: 'Bar 3: the Damned', hp: 80, order: 'weighted', moves: tableFrom(kingSrc, 'king_p3'), note: 'Calls two Marines as the bar starts. Gains Might every turn and can lose only 30 health a turn.' },
];

function eff(m) {
	const o = { ...m };
	const isAtk = typeof m.action_type === 'string' && m.action_type.includes('ATK');
	let bonus = m.bonus_amount || 0;
	o.base_bonus = bonus;
	if (isAtk) {
		const avg = m.dice_amount * (m.dice_value + 1) / 2 + bonus;
		if (avg > 0) bonus += Math.max(1, Math.round(avg * BOOST));
	}
	o.bonus = bonus;
	const n = m.dice_amount || 0;
	if (['ATK', 'BLK', 'HEAL', 'BLK/ATK', 'MIMIC'].includes(m.action_type)) {
		o.min = n + bonus; o.max = n * m.dice_value + bonus; o.avg = n * (m.dice_value + 1) / 2 + bonus;
	} else if (m.action_type === 'DRAIN') { o.min = o.max = o.avg = m.dice_value; }
	return o;
}
function perTurn(e, moves) {
	const eligible = moves.filter(m => !m.use_trigger && m.action_type !== 'EXIT');
	let w;
	if (e.order === 'weighted') {
		const ms = eligible.filter(m => (m.weight || 0) > 0);
		const tot = ms.reduce((a, m) => a + m.weight, 0) || 1;
		w = ms.map(m => [m, m.weight / tot]);
	} else {
		w = eligible.map(m => [m, 1 / (eligible.length || 1)]);
	}
	const r = { atk: 0, blk: 0, heal: 0, drain: 0 };
	for (const [m, p] of w) {
		if (m.action_type === 'ATK' || m.action_type === 'BLK/ATK' || m.action_type === 'MIMIC') r.atk += p * (m.avg || 0);
		if (m.action_type === 'BLK' || m.action_type === 'BLK/ATK') r.blk += p * (m.avg || 0);
		if (m.action_type === 'HEAL') r.heal += p * (m.avg || 0);
		if (m.action_type === 'DRAIN') r.drain += p * (m.avg || 0);
	}
	return r;
}
for (const e of d.enemies) {
	e.moves = e.moves.map(eff);
	if (e.phases) for (const p of e.phases) p.moves = p.moves.map(eff);
	e.turn = perTurn(e, e.moves);
	if (e.phases) for (const p of e.phases) p.turn = perTurn({ order: p.order }, p.moves);
	e.act = e.frame <= 18 ? 1 : e.frame <= 41 ? 2 : 3;
	e.cls = e.elite ? 'elite' : (['Barnacle Titan', 'The Drowned Admiral', 'Pirate King'].includes(e.name) ? 'boss' : (['Strongbox', 'Pirate Strongbox', 'Man o\' War Half', 'Ghoul Shard'].includes(e.name) ? 'summon' : 'regular'));
}
const byName = Object.fromEntries(d.enemies.map(e => [e.name, e]));
const encounters = [];
const label = k => k;
for (const [key, list] of Object.entries(d.enc)) {
	const ch = /^Reach/.test(key) ? 2 : /^Edge/.test(key) ? 3 : 1;
	const kind = /Elite/.test(key) ? 'elite' : /^Alignment/.test(key) ? 'alignment' : /^Early/.test(key) ? 'early' : 'combat';
	const es = list.map(n => byName[n]);
	const hp = es.reduce((a, e) => a + e.hp, 0);
	const atk = es.reduce((a, e) => a + e.turn.atk, 0);
	const blk = es.reduce((a, e) => a + e.turn.blk, 0);
	encounters.push({ key, chapter: ch, kind, enemies: list, hp, atk: +atk.toFixed(1), blk: +blk.toFixed(1) });
}
for (const n of ['Barnacle Titan', 'The Drowned Admiral', 'Pirate King']) {
	const e = byName[n];
	const ch = n === 'Barnacle Titan' ? 1 : n === 'The Drowned Admiral' ? 2 : 3;
	encounters.push({ key: 'Boss ' + ch, chapter: ch, kind: 'boss', enemies: [n], hp: e.phases ? e.phases.reduce((a, p) => a + p.hp, 0) : e.hp, atk: +e.turn.atk.toFixed(1), blk: +e.turn.blk.toFixed(1) });
}
fs.writeFileSync(sc + 'guide-data.json', JSON.stringify({ enemies: d.enemies, encounters }, null, 1));
console.log(d.enemies.length, encounters.length);
// a few spot checks
for (const n of ['The Bosun', 'Peg-leg', 'Cannoneer', 'Pirate King']) { const e = byName[n]; console.log(n, e.moves.map(m => m.move_name + ' ' + m.dice_amount + 'd' + m.dice_value + '+' + m.bonus + ' avg' + (m.avg || 0)).join(' | '), JSON.stringify(e.turn)); }
