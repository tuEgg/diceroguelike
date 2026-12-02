# Enemy art pipeline (plan, 2026-11-25)

Goal: about 50 enemies in the whole game, including elites and bosses, all in the style bible, made quickly and kept consistent. 18 distinct enemies exist now (Pirate Ruffian, Parrot, Peg-leg, Seagull, Baby Kraken, Deckhand, Thug, Elizabeak, Bill, Pufferfish, Corsair Gunner, Turtle, Barrel o' Fish, Driftnet Fish, Pirate Captain, Giant Conch, Barnacle Titan, plus variants), so roughly 32 are new.

## Suggested cast size

| | Regular | Elite | Boss | Total |
|---|---|---|---|---|
| Act 1 (exists, restyle) | 12 | 2 | 1 | 15 |
| Act 2 | 14 | 3 | 1 | 18 |
| Act 3 | 13 | 3 | 1 | 17 |

Act 2 and 3 enemies need a theme each (their own sea, creatures and crews) before art starts. That's a design pass first: a one-line identity, one mechanic hook and a silhouette idea per enemy.

## The method: one good character kit, many variants

1. **Anchors (you, once).** Pick 6 existing enemies you like and redraw or approve them in the new style. Those become the golden set and the references for everything else.
2. **Generate in Midjourney** with the moodboard `--p m7527037645444959198`. Prompts for every enemy, in art order: `docs/art/enemy-prompts.md` (one paste = 16 images). Pick one.
3. **Cleanup in Photoshop** (about 5 minutes each): remove background, redraw or thicken the outline to the standard weight, set the shadow tone, check the palette. Keep one `.psd` per enemy with layers: outline, colour, shadow.
4. **Optional LoRA later.** Once there are 25-30 approved enemies, a trained style model makes new ones far more consistent than references. Decide after batch one.
5. **ChatGPT / Gemini** are for edits on an approved image ("same character, different hat", "same pose, mouth open"), not for first drafts.
6. **Animation in code.** Idle bob, squash on hit, lean on attack, as now. Elites and bosses can be cut into 3-5 layers (body, arm, weapon, jaw) and moved separately for far more life, which is the Rinthine trick.

## Prompts

All prompts, the template and the framing phrases are in `docs/art/enemy-prompts.md`; the words to avoid are in `docs/art/midjourney-prompt-rules.md`. Always generate on a plain white background so cleanup is a quick cutout.

## Workflow per batch (10 enemies)

1. I write the cast brief: names, one-line identity, silhouette idea, prop.
2. You run the prompts and drop the picks in a folder.
3. I check them against the bible (palette, outline weight, silhouette at their game size) and list fixes.
4. You clean up in Photoshop, export 1024-high PNGs with transparent background.
5. Import into GameMaker (`sEnemies` frames), update the enemy's `sprite` index. I'll do the code side.

## Disclosure

Steam and itch.io ask whether AI was used. State it plainly on the store pages: "Art made with AI assistance and hand-finished." Keep the prompts and source images in the repo (`docs/art/`) as a record.

## Importing finished art

Batch: drop PNGs in `art/final/regular/` or `art/final/elite/` and run `tools/art/import-new-enemies.ps1` (see `docs/routines/new-enemy-art.md`). It sets the scale from the folder, takes the next free frame, and remembers what it imported in `art/final/import-log.json`. Single file:

`powershell -ExecutionPolicy Bypass -File tools/art/import-enemy-frame.ps1 -Source art/final/NN-name.png -Frame N` shrinks the PNG by `-Scale` (one value per tier so the sizes you drew hold: elites 0.30, regulars and creatures 0.225, set 2026-11-29 after playtest; bosses TBD), puts the feet on the `sEnemies` origin (401x501 frame, feet at y 487) and appends it as frame N (the next free index) or overwrites frame N. The enemy's `enemy_create` already carries its number as the second argument.

The frame is the enemy's number in `docs/art/enemy-prompts.md` (frames 0 to 5 have art). The importer only appends the next free frame or overwrites an existing one, so import in number order. Frame 0 is also the player's art for now.
