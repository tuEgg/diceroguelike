// Tiles a folder of Midjourney downloads into one numbered sheet so a batch of 16 can be judged at a glance.
// Usage (from the project root):
//   node tools/art/contact-sheet.js art/inbox/brine-hag                 -> art/inbox/brine-hag/_sheet.png (all, numbered)
//   node tools/art/contact-sheet.js art/inbox/brine-hag --pick 3,7,12   -> _shortlist.png (just those, bigger, same numbers)
//   add --grid when each download is a 2x2 grid of 4 images (the web app's default): each file is cut into its 4 quarters first
//   (top-left, top-right, bottom-left, bottom-right), saved as <folder>/_split/NN.png, and numbered 1..4n in file order.
//   Those NN.png files are the single images to tweak and pass to finish-enemy.js.
// Numbers are the images in filename order, so they stay the same between the two runs. Files starting with _ are skipped.
const fs = require('fs');
const path = require('path');
const sharp = require('sharp');

const args = process.argv.slice(2);
const dir = args[0];
if (!dir) { console.error('usage: node tools/art/contact-sheet.js <folder> [--pick 3,7,12]'); process.exit(1); }
const pickAt = args.indexOf('--pick');
const grid = args.includes('--grid');
const pick = pickAt >= 0 ? args[pickAt + 1].split(',').map(n => parseInt(n, 10)) : null;

const files = fs.readdirSync(dir)
	.filter(f => /\.(png|webp|jpe?g)$/i.test(f) && !f.startsWith('_'))
	.sort();
if (files.length === 0) { console.error('no images in ' + dir); process.exit(1); }

(async () => {
	let list = files.map(f => path.join(dir, f));
	if (grid) {
		const splitDir = path.join(dir, '_split');
		fs.mkdirSync(splitDir, { recursive: true });
		list = [];
		let k = 0;
		for (const f of files) {
			const m = await sharp(path.join(dir, f)).metadata();
			const hw = Math.floor(m.width / 2), hh = Math.floor(m.height / 2);
			for (const [cx, cy] of [[0, 0], [1, 0], [0, 1], [1, 1]]) {
				const out = path.join(splitDir, String(++k).padStart(2, '0') + '.png');
				await sharp(path.join(dir, f)).extract({ left: cx * hw, top: cy * hh, width: hw, height: hh }).png().toFile(out);
				list.push(out);
			}
		}
	}
	const items = (pick || list.map((_, i) => i + 1)).map(n => {
		if (!list[n - 1]) { console.error('no image number ' + n + ' (there are ' + list.length + ')'); process.exit(1); }
		return { n, file: list[n - 1] };
	});
	// cell size: 3:4 portrait. the shortlist is bigger because there are fewer of them
	const cw = pick ? 560 : 300, ch = pick ? 746 : 400;
	const cols = pick ? items.length : Math.min(5, items.length);
	const rows = Math.ceil(items.length / cols);
	const pad = 8;
	const W = cols * (cw + pad) + pad, H = rows * (ch + pad) + pad;

	const layers = [];
	for (let i = 0; i < items.length; i++) {
		const x = pad + (i % cols) * (cw + pad), y = pad + Math.floor(i / cols) * (ch + pad);
		const img = await sharp(items[i].file)
			.flatten({ background: '#ffffff' })
			.resize(cw, ch, { fit: 'contain', background: '#ffffff' })
			.png().toBuffer();
		layers.push({ input: img, left: x, top: y });
		const label = Buffer.from(
			'<svg xmlns="http://www.w3.org/2000/svg" width="64" height="40">' +
			'<rect width="64" height="40" rx="6" fill="#1b1b1f"/>' +
			'<text x="32" y="29" font-family="Arial" font-size="26" font-weight="bold" fill="#ffffff" text-anchor="middle">' + items[i].n + '</text></svg>');
		layers.push({ input: label, left: x + 6, top: y + 6 });
	}
	const out = path.join(dir, pick ? '_shortlist.png' : '_sheet.png');
	await sharp({ create: { width: W, height: H, channels: 3, background: '#cfc9bd' } })
		.composite(layers).png().toFile(out);
	console.log(out + '  (' + W + 'x' + H + ')');
	items.forEach(it => console.log(String(it.n).padStart(2) + '  ' + path.basename(it.file)));
})();
