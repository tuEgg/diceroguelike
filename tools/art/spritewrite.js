// the shared sprite writer: rewrites a GameMaker sprite's png frames and its .yy (frames, keyframes, size, origin).
// used by export.js and export_glyphs.js. require('./spritewrite')(root, dry) returns { writeSprite }.
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');

module.exports = function (root, dry) {
	const spriteDir = n => path.join(root, 'sprites', n);
	const guid = () => crypto.randomUUID();
	// ---- writing a sprite
	function writeSprite(name, frames, w, h, ox, oy, o = {}) {
		const dir = spriteDir(name);
		const yyPath = path.join(dir, name + '.yy');
		let y;
		if (fs.existsSync(yyPath)) y = fs.readFileSync(yyPath, 'utf8');
		else { // a new sprite: cloned from a small existing one, then registered in the project
			y = fs.readFileSync(path.join(spriteDir('sToolSilhouettes'), 'sToolSilhouettes.yy'), 'utf8').split('sToolSilhouettes').join(name);
			fs.mkdirSync(dir, { recursive: true });
			const yyp = fs.readdirSync(root).find(f => f.endsWith('.yyp'));
			let p = fs.readFileSync(path.join(root, yyp), 'utf8');
			const entry = `{"id":{"name":"${name}","path":"sprites/${name}/${name}.yy",},}`;
			if (!p.includes(`"name":"${name}"`)) {
				const m = p.match(/(\s*)\{"id":\{"name":"sToolSilhouettes","path":"sprites\/sToolSilhouettes\/sToolSilhouettes.yy",\},\},?/);
				if (!m) throw new Error('sToolSilhouettes not found in the project file');
				p = p.replace(m[0], m[0] + m[1] + entry + (m[0].trim().endsWith(',') ? ',' : ''));
				if (!dry) fs.writeFileSync(path.join(root, yyp), p);
			}
		}
		const crlf = y.includes('\r\n');
		y = y.replace(/\r\n/g, '\n');
		const layer = y.match(/"layers":\[\s*\{"\$GMImageLayer":"","%Name":"([0-9a-f-]+)"/)[1];
		const ids = frames.map(() => guid());
		// frames
		y = y.replace(/"frames":\[[\s\S]*?\n  \],\n  "gridX"/, () => '"frames":[\n' + ids.map(i => `    {"$GMSpriteFrame":"v1","%Name":"${i}","name":"${i}","resourceType":"GMSpriteFrame","resourceVersion":"2.0",},`).join('\n') + '\n  ],\n  "gridX"');
		// the frames track's keyframes
		const kf = ids.map((i, n) => `            {"$Keyframe<SpriteFrameKeyframe>":"","Channels":{\n                "0":{"$SpriteFrameKeyframe":"","Id":{"name":"${i}","path":"sprites/${name}/${name}.yy",},"resourceType":"SpriteFrameKeyframe","resourceVersion":"2.0",},\n              },"Disabled":false,"id":"${guid()}","IsCreationKey":false,"Key":${n}.0,"Length":1.0,"resourceType":"Keyframe<SpriteFrameKeyframe>","resourceVersion":"2.0","Stretch":false,},`).join('\n');
		y = y.replace(/("keyframes":\{"\$KeyframeStore<SpriteFrameKeyframe>":"","Keyframes":\[)\n[\s\S]*?(\n\s*\],"resourceType":"KeyframeStore<SpriteFrameKeyframe>")/, (m, a, b) => a + '\n' + kf + b);
		const num = (key, v) => { y = y.replace(new RegExp('("' + key + '":)-?[0-9.]+'), '$1' + v); };
		num('width', w); num('height', h); num('xorigin', ox); num('yorigin', oy); num('length', frames.length + '.0');
		num('bbox_left', 0); num('bbox_top', 0); num('bbox_right', w - 1); num('bbox_bottom', h - 1);
		if (o.origin !== undefined) num('origin', o.origin);
		if (crlf) y = y.replace(/\n/g, '\r\n');
		if (dry) { console.log('dry: ' + name + ' ' + frames.length + ' frames ' + w + 'x' + h); return; }
		// files: the old frames out, the new in (frame png, and layers/<frame>/<layer>.png)
		for (const f of fs.readdirSync(dir)) if (f.endsWith('.png')) fs.unlinkSync(path.join(dir, f));
		fs.rmSync(path.join(dir, 'layers'), { recursive: true, force: true });
		frames.forEach((png, n) => {
			fs.writeFileSync(path.join(dir, ids[n] + '.png'), png);
			fs.mkdirSync(path.join(dir, 'layers', ids[n]), { recursive: true });
			fs.writeFileSync(path.join(dir, 'layers', ids[n], layer + '.png'), png);
		});
		fs.writeFileSync(yyPath, y);
		console.log(name + ': ' + frames.length + ' frames ' + w + 'x' + h + ' origin ' + ox + ',' + oy);
	}
	return { writeSprite, spriteDir };
};
