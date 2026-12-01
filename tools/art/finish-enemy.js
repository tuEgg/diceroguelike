// Turns a picked (and hand-tweaked) enemy image into the final art: transparent background, 1024 high, feet 82px from the bottom.
// Usage (from the project root):
//   node tools/art/finish-enemy.js <image> <NN-name> <regular|elite> [--original <inbox image>] [--out <folder>]
//   e.g. node tools/art/finish-enemy.js art/inbox/brine-hag/07.png 08-brine-hag elite --original art/inbox/brine-hag/07.png
// - Image on plain white: the white is keyed out from the edges (white inside the figure stays). Already transparent: left as is.
// - --original saves the untouched Midjourney pick to art/midjourney-originals/NN-name.png (the AI-use record).
// - The output goes to art/final/<tier>/NN-name.png, where tools/art/import-new-enemies.ps1 picks it up.
// It does not remove a ground shadow or fix details: do that by hand first, then run this on the result.
const fs = require('fs');
const path = require('path');
const sharp = require('sharp');

const args = process.argv.slice(2);
const flag = n => { const i = args.indexOf(n); return i >= 0 ? args[i + 1] : null; };
const [input, name, tier] = args;
if (!input || !name || !['regular', 'elite'].includes(tier)) {
	console.error('usage: node tools/art/finish-enemy.js <image> <NN-name> <regular|elite> [--original <image>] [--out <folder>]');
	process.exit(1);
}
const root = path.resolve(__dirname, '..', '..');
const H = 1024, FEET_FROM_BOTTOM = 82, OUTLINE = [52, 36, 28];

// sets alpha to 0 on near-white pixels connected to the image border, and softens the light fringe next to them
function keyWhite(data, w, h) {
	const bg = new Uint8Array(w * h);
	const minc = i => Math.min(data[i * 4], data[i * 4 + 1], data[i * 4 + 2]);
	const stack = [];
	const push = i => { if (!bg[i] && minc(i) >= 238) { bg[i] = 1; stack.push(i); } };
	for (let x = 0; x < w; x++) { push(x); push((h - 1) * w + x); }
	for (let y = 0; y < h; y++) { push(y * w); push(y * w + w - 1); }
	while (stack.length) {
		const i = stack.pop(), x = i % w, y = (i - x) / w;
		if (x > 0) push(i - 1);
		if (x < w - 1) push(i + 1);
		if (y > 0) push(i - w);
		if (y < h - 1) push(i + w);
	}
	// fringe: non-background pixels within 2px of background that are still light are anti-aliasing, not art
	const near = new Uint8Array(w * h);
	for (let pass = 0; pass < 2; pass++) {
		const src = pass === 0 ? bg : near, next = new Uint8Array(w * h);
		for (let y = 1; y < h - 1; y++) for (let x = 1; x < w - 1; x++) {
			const i = y * w + x;
			if (src[i] || bg[i + 1] || bg[i - 1] || bg[i + w] || bg[i - w] || near[i + 1] || near[i - 1] || near[i + w] || near[i - w]) next[i] = 1;
		}
		near.set(next);
	}
	for (let i = 0; i < w * h; i++) {
		if (bg[i]) { data[i * 4 + 3] = 0; continue; }
		if (near[i]) {
			const m = minc(i);
			if (m > 120) {
				data[i * 4] = OUTLINE[0]; data[i * 4 + 1] = OUTLINE[1]; data[i * 4 + 2] = OUTLINE[2];
				data[i * 4 + 3] = Math.max(0, Math.min(255, Math.round((255 - m) / 135 * 255)));
			}
		}
	}
}

function bottomRow(data, w, h) {
	for (let y = h - 1; y >= 0; y--) for (let x = 0; x < w; x++) if (data[(y * w + x) * 4 + 3] > 40) return y;
	return -1;
}

(async () => {
	let { data, info } = await sharp(input).ensureAlpha().raw().toBuffer({ resolveWithObject: true });
	let transparent = false;
	for (let i = 3; i < data.length; i += 4) if (data[i] < 250) { transparent = true; break; }
	if (!transparent) {
		const c = [0, info.width - 1, (info.height - 1) * info.width, info.height * info.width - 1];
		if (c.some(i => Math.min(data[i * 4], data[i * 4 + 1], data[i * 4 + 2]) < 230)) console.warn('warning: a corner is not white; the background may not key out cleanly');
		keyWhite(data, info.width, info.height);
	}

	// resize to 1024 high first, then put the feet on the row, as the old by-hand routine did
	const w = Math.round(info.width * H / info.height);
	const resized = await sharp(data, { raw: { width: info.width, height: info.height, channels: 4 } }).resize(w, H, { kernel: 'lanczos3' }).raw().toBuffer();
	const bot = bottomRow(resized, w, H);
	if (bot < 0) { console.error('image is empty after keying out the background'); process.exit(1); }
	const dy = (H - 1 - FEET_FROM_BOTTOM) - bot; // + moves the figure down, - moves it up
	let img = sharp(resized, { raw: { width: w, height: H, channels: 4 } });
	if (dy > 0) img = sharp(await img.extend({ top: dy, background: { r: 0, g: 0, b: 0, alpha: 0 } }).png().toBuffer()).extract({ left: 0, top: 0, width: w, height: H });
	else if (dy < 0) {
		for (let y = 0; y < -dy; y++) for (let x = 0; x < w; x++) if (resized[(y * w + x) * 4 + 3] > 40) { console.warn('warning: moving the feet up cuts into the top of the figure'); y = H; break; }
		img = sharp(await img.extract({ left: 0, top: -dy, width: w, height: H + dy }).png().toBuffer()).extend({ bottom: -dy, background: { r: 0, g: 0, b: 0, alpha: 0 } });
	}
	const outDir = flag('--out') ? path.resolve(flag('--out')) : path.join(root, 'art', 'final', tier);
	fs.mkdirSync(outDir, { recursive: true });
	const outFile = path.join(outDir, name + '.png');
	await img.png().toFile(outFile);

	const orig = flag('--original');
	if (orig) {
		const dest = path.join(root, 'art', 'midjourney-originals', name + '.png');
		if (!flag('--out')) { fs.mkdirSync(path.dirname(dest), { recursive: true }); await sharp(orig).png().toFile(dest); console.log('original -> ' + path.relative(root, dest)); }
	} else if (!fs.existsSync(path.join(root, 'art', 'midjourney-originals', name + '.png'))) {
		console.warn('note: no --original given and art/midjourney-originals/' + name + '.png does not exist yet');
	}
	console.log('final -> ' + path.relative(root, outFile) + '  (' + w + 'x' + H + ', feet at y ' + (H - 1 - FEET_FROM_BOTTOM) + ')');
	console.log('check by eye: ground shadow, stray specks, edge halo. Then run tools/art/import-new-enemies.ps1');
})();
