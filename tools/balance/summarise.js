// Reads the balance logs the game writes in a debug run (F423) and prints per-chapter averages and every fight.
// Usage: node tools/balance/summarise.js [file or folder ...]   (default: the game's save folder)
// Fights started from the debug menu (node "debug") are listed but left out of the averages.
const fs = require('fs');
const path = require('path');

const KEYS = ['dealt', 'soaked', 'block', 'blocked', 'taken', 'healed'];
const defaultDir = path.join(process.env.LOCALAPPDATA || '', 'Tides_of_Fortune');
const args = process.argv.slice(2);
const targets = args.length ? args : [defaultDir];

let files = [];
for (const t of targets) {
	if (!fs.existsSync(t)) { console.error('Not found: ' + t); continue; }
	if (fs.statSync(t).isDirectory()) files.push(...fs.readdirSync(t).filter(f => /^balance_.*\.json$/.test(f)).map(f => path.join(t, f)));
	else files.push(t);
}
if (!files.length) { console.log('No balance_*.json files found. Play a fight in a run started from GameMaker.'); process.exit(0); }

const runs = files.sort().map(f => ({ file: f, log: JSON.parse(fs.readFileSync(f, 'utf8')) }));
const fmt = n => n.toFixed(1);

function averages(fights) {
	const sum = Object.fromEntries(KEYS.map(k => [k, 0]));
	let turns = 0;
	for (const f of fights) for (const t of f.turns) { turns++; for (const k of KEYS) sum[k] += t[k] || 0; }
	if (!turns) return null;
	const a = Object.fromEntries(KEYS.map(k => [k, sum[k] / turns]));
	return `${fights.length} fights, ${turns} turns (${fmt(turns / fights.length)} a fight). Per turn: ${fmt(a.dealt)} dealt (+${fmt(a.soaked)} into block), ${fmt(a.block)} block (${fmt(a.blocked)} used), ${fmt(a.taken)} taken, ${fmt(a.healed)} healed`;
}

const all = [];
for (const r of runs) for (const f of r.log.fights) all.push({ ...f, run: r.log.id, version: r.log.game_version });
const counted = all.filter(f => f.node !== 'debug' && f.turns.length);

console.log(`${runs.length} run(s), ${all.length} fights logged (${all.length - counted.length} debug or empty, not counted)\n`);
for (let c = 1; c <= 3; c++) {
	const ch = counted.filter(f => f.chapter === c);
	if (!ch.length) continue;
	console.log(`Chapter ${c}: ${averages(ch)}`);
	for (const node of ['fight', 'elite', 'boss']) {
		const n = ch.filter(f => f.node === node);
		if (n.length) console.log(`  ${node.padEnd(5)} ${averages(n)}`);
	}
}
console.log('\nEvery fight:');
for (const f of all) {
	const dealt = f.turns.reduce((s, t) => s + t.dealt, 0), taken = f.turns.reduce((s, t) => s + t.taken, 0);
	console.log(`  ${f.run} Ch${f.chapter} ${f.node.padEnd(5)} ${f.result.padEnd(4)} ${String(f.turns.length).padStart(2)} turns  dealt ${String(dealt).padStart(4)}  took ${String(taken).padStart(3)}  HP ${f.hp_start}->${f.hp_end}/${f.hp_max}  ${f.enemies.join(', ')}`);
}
