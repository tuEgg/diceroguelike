# Routine: a new enemy, from prompt to game

Jared generates and picks; Claude reviews the batch and can run the scripts if asked. Prompts: `docs/art/enemy-prompts.md`, in art order; the number on each heading is the enemy's sEnemies frame (read `docs/art/midjourney-prompt-rules.md` before writing new ones). Pipeline detail: `docs/art/enemy-pipeline.md`. First time on a machine: `npm install` in `tools/art` (sharp).

## 1. Generate (Jared)
Paste the enemy's whole prompt line into Midjourney. Its `{a, b, c, d}` block runs 4 jobs of 4 images = 16 (4 jobs is the most a Basic plan allows). Download all 16 into `art/inbox/<enemy-name>/` (git-ignored, no upscaling needed).

## 2. Shortlist (Claude)
- `node tools/art/contact-sheet.js art/inbox/<enemy-name>` makes `_sheet.png`, all images numbered in filename order.
- Claude reads the sheet and picks the best 3 against the style bible and the prompt's silhouette note (reads as the character, even outline, flat colour, no ground, nothing the prompt rules warn about), then runs `--pick 3,7,12` for a bigger `_shortlist.png` and shows it to Jared with one line on each.

## 3. Pick and tweak (Jared)
Choose one. Fix details by hand in Photoshop (ground shadow, outline, stray bits). Background removal and sizing are done by the next step, so leave the white background if you like.

## 4. Finish (script)
`node tools/art/finish-enemy.js <tweaked image> NN-name <regular|elite> --original art/inbox/<enemy-name>/<picked file>`

It saves the untouched pick to `art/midjourney-originals/NN-name.png`, keys the white out, resizes to 1024 high, puts the feet 82px from the bottom and writes `art/final/regular/NN-name.png` (or `elite/`). It does not add the outer stroke or remove a ground shadow: check the result by eye.

## 5. Import (script, GameMaker closed)
`powershell -ExecutionPolicy Bypass -File tools/art/import-new-enemies.ps1` (`-DryRun` to preview). The folder sets the scale (regular 0.225, elite 0.30; bosses TBD: use `import-enemy-frame.ps1 -Source ... -Frame N -Scale S` for one). It takes the next free frame, remembers what it imported in `art/final/import-log.json`, and prints the frame numbers and doc rows.

## 6. Wire it in
1. Add the printed rows to the frame table in `docs/art/enemy-pipeline.md`.
2. Reopen GameMaker. In the enemy's `enemy_create`, set the second argument to the frame. In its `enemy_look`, set the colour to `c_white` and the size to `1`.
3. `node tools/check/check.js`, then test the enemy from the F1 debug fight list.
4. Commit the new `sprites/sEnemies` frame files, the script changes, `art/final/`, `art/final/import-log.json`, `art/midjourney-originals/` and the doc. Leave the IDE's re-encoded old frames out.
