# Enemy art prompts: Act 1 and Act 2 (Midjourney)

Ready-to-paste prompts for every Act 1 and Act 2 enemy in `scEnemies` and `scActTwo`. Follows `docs/art/enemy-pipeline.md` (workflow, template, per-class lines), `docs/art/style-bible.md` (palette, outline, sizes) and `docs/design/enemies-act2-3.md` (what each enemy does). Names are exactly as in the code. Written 2026-11-28; nothing here is verified until the pictures come out.

> **Elites and bosses (2026-11-29):** broad human male fighters (Captain, Bosun, Drowned Admiral) use adult proportions instead of chibi ("head one quarter of body height, broad shoulders, strong jaw") so they read apart from the regulars. Women, slender, small and non-human elites keep "big head small body". Only real brutes (Barnacle Titan) use a heavy broad build. Creatures (Moray Matriarch, Giant Conch) stay as they were. If the Ruffian reference pulls the result too childish, drop its Omni weight to about 25.

## How to use

> **Prompt rules:** read prompts against `docs/art/midjourney-prompt-rules.md` before pasting; new prompts too.

> **Style code (2026-11-29):** every prompt carries `--p m7525836703105431461`, the Midjourney moodboard built from the five cleaned anchors (Ruffian, Parrot, Baby Kraken, Turtle, Pufferfish; flattened on pure white). It replaces the old `--sref` golden set and icon sheet. Keep the moodboard to those five. Characters go in the **Omni Reference** slot (Midjourney V7), not in the prompt text.


- One sprite per enemy: single full-body figure, **side view facing left** (bosses three-quarter view), **plain white background**, no ground, no scenery, no cast shadow (the game draws the contact shadow from `shadow_scale`). Cut out in Photoshop, export a transparent PNG, **1024 high for regulars, 1536 high for elites and bosses**. Every prompt is `--ar 3:4`.
- The template (kept word for word from the pipeline):
  `[subject], full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery`
- Placeholders to fill in: `[RUFFIAN-GOLDEN]`, `[SMUGGLER-BASE]`, `[SEAGULL]`, `[MAN-O-WAR]` = the picked image of that enemy, put in the **Omni Reference** slot (weight slider = `--ow`; lower to loosen, raise to keep the outfit). Optional: add `--seed [SEED]` (the seed of the Ruffian or Smuggler pick) to keep a family consistent. The style is already in every prompt (`--p m7525836703105431461`).
- In the Midjourney web editor: drop the style image in the **Style reference** slot (the golden set or icon sheet) and the character image in the **Omni Reference** slot; the slot adds `--oref` for you and its weight slider is `--ow`. Omni Reference is for the current model only, so drop any old `--cref`/`--cw` from earlier drafts.
- Entries 8 to 42 carry one `{option, option, option, option, option}` block. Paste the whole line as it is: the `{...}` runs 5 jobs of 4 images each (20 images, 5x the fast-GPU cost of one prompt, needs a plan that allows permutations, Standard or above). Download all 20 into `art/inbox/<enemy-name>/`, then see `docs/routines/new-enemy-art.md`. If the credits matter, delete the braces and keep one option to run just one job.
- Generate 4 variants per prompt, upscale the best. After each batch, send Claude the picks to check against the bible (palette, outline weight, silhouette at game size).
- "Size" is `enemy_look` size (the draw scale, 1 = normal) and `shadow` is `shadow_scale` from the code. Act 1 enemies without an `enemy_look` are size 1. Keep the figures in proportion to each other: a Parrot is half a Ruffian, a Reef Warden is about a third bigger than a Ruffian, bosses fill the 1536 canvas.
- Global fixes (apply to any prompt):
  - Background not white or has ground, shadow or scenery: add "isolated on plain white background, no ground, no cast shadow" and keep the --no list as is.
  - Outline thin or uneven: add "thick bold outline" and lower --s to 100.
  - Gradients or rendered shading: add "flat vector illustration, cel shaded" and lower --s to 100.
- Per-enemy variation notes are the first things to add to a prompt that comes out wrong. Add them at the end before the parameters.

Batch order: A anchors, B Act 2 elites and boss, C Act 2 crew kit, D Act 2 reef creatures, E Act 2 dead and helpers, F Act 1 crew kit, G Act 1 creatures, Giant Conch and Barnacle Titan.


## Batch A: the anchors (6 Act 1 enemies, redo these first)

Generate these six first, in this order. The five cleaned anchors (Ruffian, Parrot, Baby Kraken, Turtle, Pufferfish) are done and are the moodboard behind `--p m7525836703105431461`, so batch A is now mostly the **Pirate Captain**, the elite anchor (1536 high). Use the Ruffian in the Omni Reference slot at about 40 for him. The prompts below for the five finished anchors are kept for redoing them.

### 1. Pirate Ruffian

- **Class and stats:** regular, 18 HP; game scale size 1, shadow 1
- **Does:** Pointed Cutlass (1d8+1), Block. The plain fighter.
- **Silhouette and what it must communicate:** The baseline pirate: bandana knot, cutlass held forward-left, wide stance. Must read as 'ordinary swordsman' and set the human scale for everyone else.

```
a scrawny young pirate deckhand in a striped shirt and a knotted red bandana, holding a short cutlass forward in one hand, other hand on hip, silly-serious expression, a pirate with a single prop, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Too tall or realistic proportions: add "chibi proportions, head one third of body height".
- Cutlass too long: "short stubby cutlass".
- Wrong colours (too saturated): add "muted dusty colours, aged pigment".

### 2. Parrot

- **Class and stats:** creature, 8 HP; game scale size 1, shadow 0.5 (smallest in Act 1)
- **Does:** Mimic (copies your last action).
- **Silhouette and what it must communicate:** Tiny round bird, big head cocked sideways, beak wide open mid-squawk. Must read as 'repeats what you do'.

```
a small chubby parrot with a tiny tricorn hat, head cocked sideways, beak wide open mid-squawk, one claw raised, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Looks realistic: "cartoon bird, simple round shapes, no feather detail".
- Too many colours: "red body, one blue wing tip, one brass beak, nothing else".
- Beak closed: "beak wide open squawking".

### 3. Baby Kraken

- **Class and stats:** creature, 28 HP; game scale size 1, shadow 1
- **Does:** Tentacle Whip, Coil (block), Bind (disables a slot).
- **Silhouette and what it must communicate:** Round head, four short curled tentacles with one raised to whip. The curl communicates Bind.

```
a baby kraken with a big round dusty-violet head, four short curled tentacles one of them raised to whip, a tiny sailor cap, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Tentacles too thin or many: "exactly four thick short tentacles".
- Looks scary: "cute grumpy toddler expression".
- Looks like an octopus plushie: "flat colour, no suction cup detail".

### 4. Turtle

- **Class and stats:** creature, 16 HP (starts with 32 Block); game scale size 1, shadow 1
- **Does:** Withdraw (block), Claw (4 hits), Rapid Spin. Turtle Shell passive: a 20-damage white number.
- **Silhouette and what it must communicate:** A huge dome shell dominating the silhouette, head half retracted. Shell = Block = the number on it.

```
a stout sea turtle with a huge domed shell studded with brass rivets, head half pulled in, heavy-lidded unimpressed eyes, small pirate earring, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Shell too small: "shell takes two thirds of the whole figure".
- Shell has realistic pattern: "plain shell with three simple brass bands".
- Head fully hidden: "head and one claw visible".

### 5. Pufferfish

- **Class and stats:** creature, 28 HP; game scale size 1, shadow 1
- **Does:** Inflate Spines (permanent Spines), Eject Spines (3d4+5), Roll (block).
- **Silhouette and what it must communicate:** A round ball with short spikes all around, tiny fins. Spikes tell the player 'hitting me hurts'.

```
a grumpy round pufferfish half inflated standing upright on two small fins, short stubby spines all around, a tiny eyepatch, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Spines too long and thin: "short stubby triangular spines".
- Fully deflated: "inflated round like a ball".
- Looks like a balloon: "add visible spines and a scowl".

### 6. Pirate Captain

- **Class and stats:** elite, 70 HP (elite); game scale size 1, shadow 1.2; sprite 1536 high
- **Does:** Command (permanent Might on an ally or himself), Pistol Shot (3d4+6), Take Cover (block), Open Barrel (summons a Barrel o' Fish at half health).
- **Silhouette and what it must communicate:** Bigger than the Ruffian, with one oversized feature: a huge plumed tricorn that makes the silhouette top-heavy. Pistol raised, a small barrel under his arm. Reads 'leader, brings friends'.

```
a stout pirate captain with one huge oversized tricorn hat wider than his shoulders, a red coat, one arm raised holding a pistol, angry brow lines and dot eyes, no nose, simple rounded shapes, adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, full body, side view facing left, thick dark brown outline of even weight, flat colours, one soft flat shadow tone, plain white background --p m7525836703105431461 --ar 3:4 --s 100 --no gradients, glow, 3d, realistic, texture, beard detail, background scenery
```

**If the result is wrong:**
- Hat not oversized: "hat as wide as his shoulders".
- Looks like the Ruffian: lower --ow to 30 to loosen the face, or drop --oref.
- Barrel unreadable: "wooden barrel with fish tails sticking out of the top".


## Batch B: Act 2 elites and the boss (6)

The Act 2 cast starts here (the design doc says elites and boss first). All 1536 high, style is the moodboard code in every prompt. Generate in this order: **Smuggler Queen** (human elite, the face of the act), **Brine Hag**, **Phantom Quartermaster**, **Reef Warden**, **Moray Matriarch**, then **The Drowned Admiral**. Lock the Smuggler Queen as the Act 2 human style anchor (gold accent, coats, braid) and the Drowned Admiral as the act's colour anchor (sea-green, barnacles, pale teal). Act 2 mood: fog, coves, drowned ships; muted teal and brass over the Act 1 palette. Put an elite's accent colour on one named part (a coat, a sash), never as "X accent" (rule 11 in `docs/art/midjourney-prompt-rules.md`).

### 7. Smuggler Queen

- **Class and stats:** elite, 98 HP; game scale size 1.2, shadow 1.2; sprite 1536 high
- **Does:** Gilded Cutlass (3d4+8), Counting House (block 10), Jeer (Mock), Call the Crew (summons a Smuggler at half health). Fights with a Cutpurse.
- **Silhouette and what it must communicate:** A grand woman in a long coat with a huge feathered hat and gold braid. Gold is her accent. Reads 'rich boss with a crew to call'.

```
a smug smuggler queen, larger, a huge oversized feathered tricorn hat and gold braid and a bulging coin purse at her belt as the one oversized feature, holding a gilded cutlass, long teal coat, gold accent, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Too elegant or realistic: "cartoon caricature, big head, small body, lopsided".
- Gold too bright: "dull brass gold, not yellow".
- Cutlass too thin: "fat gilded cutlass with a curled guard".

### 8. Brine Hag

- **Class and stats:** elite, 93 HP; game scale size 1.2, shadow 1.2; sprite 1536 high
- **Does:** Curse of Rot, Hag's Grasp (Bind), Kelp Snare (seaweed in your bag), Barnacled Nails (3d4+7), Brine Broth (heals). Fights with a Jellyfish.
- **Silhouette and what it must communicate:** A crooked sea witch with a pointed hat and a starfish on it, one arm ending in a huge crab claw held out in front. The claw is the oversized feature. Teal dress.

```
a sea witch, old crone, woman with a long hooked nose and pointed chin, wide wicked grin, visible human face, long stringy grey-green hair, pointed hat tilted back with a starfish on it, ragged teal dress with a torn hem, thin bony hand holding a crooked driftwood staff, other arm ending in {a huge crab claw, a huge lobster claw, a huge claw as big as her head, a huge crab claw held out in front, a huge crab claw raised like a fist}, small bubbling cauldron at her feet, menacing, big head small body, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, beard, moustache, skull, wizard, gnome, hooded, moss, golem, muscular, bulky, fur
```

Permutation: the crab claw (crab, lobster, head-sized, held out, raised). 20 images; pick by a clear big claw and a woman's face with no beard.

**If the result is wrong:**
- Too scary or gruesome: "silly witch face, big nose, comic".
- Claw too small: "crab claw as big as her head".
- Wizard with a beard again: "woman's face, no beard, dress not robe".
- Cauldron missing: "small iron pot bubbling on the ground by her feet".

### 9. Phantom Quartermaster

- **Class and stats:** elite, 90 HP; game scale size 1.2, shadow 1.2; sprite 1536 high
- **Does:** Cold Ledger (drains ink), Impound (brings a Strongbox that holds one of your dice), Audit (copies your last action), Dock Pay (3d4+6), Short Hands (Barnacle Bind).
- **Silhouette and what it must communicate:** A thin, pale clerk whose body ends in a curled tail instead of legs, hugging a huge ledger book. The ledger is the oversized feature (Audit, Cold Ledger); a ring of keys at his belt (Impound). Pale teal body.

```
a gaunt pirate clerk, slender, long thin face with tiny round spectacles, solid flat pale teal body with an ink outline that ends in a curled tail instead of legs, hugging {a huge ledger book, a ledger book as tall as his torso, a huge ledger book with a brass clasp, a huge ledger book held open, a huge ledger book with a ribbon bookmark} as the one oversized feature, a big ring of iron keys at his belt, menacing, big head small body, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, beard, moustache, skull, skeleton, reaper, ghost, transparent, mist, muscular, bulky
```

Permutation: the ledger (plain, torso-tall, clasp, open, bookmark). 20 images; pick by a ledger that reads at a glance and a solid body.

**If the result is wrong:**
- Looks see-through: "solid opaque flat pale teal fill".
- Ledger too small: "ledger as tall as his torso".
- No keys: "a ring of large iron keys".
- Comes out as a sheet ghost or skull: "a thin man's face, round spectacles, coat".

### 10. Reef Warden

- **Class and stats:** elite, 100 HP; game scale size 1.3, shadow 1.2; sprite 1536 high (largest Act 2 elite)
- **Does:** Tidal Maul (3d4+7), Reef Wall (block 8), Rally the Flock (permanent Might on its allies). Clam passive: blocks the first hit each turn and keeps its Block. Fights beside two Albatrosses.
- **Silhouette and what it must communicate:** A big red crab standing upright on two legs, a huge clamshell shield in one claw. The clam shield is the oversized feature and says Block. A conch horn at the belt calls the flock. Slate-blue belt.

```
a red crab standing upright on two legs, wearing a slate-blue belt with a conch horn on it, one claw holding {a huge clamshell shield, a huge clamshell shield with ridges, a huge clamshell shield taller than his head, a huge clamshell shield held in front, a huge scallop shell shield} as the one oversized feature, the other claw holding a short wooden club, menacing, big head small body, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, human, knight, coral, barnacles, muscular
```

Permutation: the clamshell shield (plain, ridged, head-tall, held in front, scallop). 20 images; pick by a shield that reads as Block and a crab that stands upright.

**If the result is wrong:**
- Plain crab on all fours: "standing upright on two legs, shield held in front".
- Looks like a man in a crab suit: "crab shell, red claws, round crab eyes".
- Shield not readable: "clamshell shield with ridges, held in front, taller than his head".

### 11. Moray Matriarch

- **Class and stats:** elite, 95 HP; game scale size 1.3, shadow 1.2; sprite 1536 high
- **Does:** Hide (block 8), Lunge (3d4+8), Coil Bind. Rattled passive: stunned the first time it falls to half health.
- **Silhouette and what it must communicate:** A big scarred eel in an S-curve (the frame is tall 3:4, so draw her upright): huge jaw open, scarred snout, a gold earring. Green body. A small flat rock base is part of the sprite.

```
a green moray eel rising upright in a tall S-curve, {a huge open jaw full of crooked teeth, a huge open jaw with a few chunky teeth, a huge open jaw with big fangs at the front, a huge open jaw tilted back, a huge jaw wide open and roaring} as the one oversized feature, a scarred snout and a gold hoop earring, a small flat rock base as part of the figure, menacing but comic, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, snake, dragon, coral, beard
```

Permutation: the open jaw (crooked teeth, chunky teeth, fangs, tilted back, roaring). 20 images; pick by a big jaw with chunky cartoon teeth, upright, not a snake.

**If the result is wrong:**
- Eel lies horizontal: "rising upright, vertical S-curve, tall narrow body".
- Looks like a snake or dragon: "smooth eel skin, a fin along the back, round eyes".
- Teeth too realistic: "chunky cartoon teeth".
- Rock too detailed: "one plain flat grey rock".

### 12. The Drowned Admiral

- **Class and stats:** boss, 158 HP (boss); game scale size 1.5, shadow 1.5; sprite 1536 high (largest in Act 2)
- **Does:** Raise the Flag (+2 permanent Might), Broadside (3d6+8), Ghostly Hull (block 9), Anchor Chain (Bind), Tolling Bell (drains ink), Barnacle Shot (puts Seaweed in your bag), Raise the Crew (summons a Drowned Sailor at half health).
- **Silhouette and what it must communicate:** A broad naval officer in a long navy coat and bicorne with a few barnacles on it, a pale sea-green face, one huge anchor on a chain as the signature weapon and a ship's bell at his belt. Reads 'the drowned navy'. Biggest figure of the act.

```
a broad stern naval officer with a pale sea-green face, a long navy blue coat with brass buttons and a bicorne hat with a few barnacles on it, one huge anchor {on a chain slung over his shoulder, on a chain held in one fist, as big as his torso held in both hands, resting on one shoulder, raised over his head} as the one signature weapon and a small ship's bell at his belt, menacing, full body, three-quarter view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, skull, skeleton, zombie, moss, golem, ship, long beard
```

Permutation: how the anchor is held (shoulder, one fist, both hands, resting, overhead). 20 images; pick by a readable anchor and a navy officer, not a pirate captain.

**If the result is wrong:**
- Too skeletal or horror: "cartoon, sea-green grumpy face, not a skeleton".
- Anchor too small: "anchor as big as his torso".
- Too many details: "remove the bell, keep the anchor only".
- Looks like a pirate captain: "navy blue coat, plain bicorne hat, pale sea-green face".


## Batch C: the Act 2 crew kit (5)

One body, different hats and props. Generate the **Smuggler** first (it is the base prompt), pick the best, and upload it as `[SMUGGLER-BASE]`. The other four use `--oref [SMUGGLER-BASE] --ow 90` so they keep the build and cloak while the hat, prop and pose change. If `--oref` drifts, take the Smuggler into ChatGPT or Gemini instead ("same character, different hat" is the pipeline's edit job): `keep the exact same character, outline and colours, but change [x]`. The Powder Monkey is a creature in crew kit (cap, powder barrel). Lookout and Powder Monkey are small (size 0.9); keep them clearly smaller than the Smuggler in the final PNG scale.

### 13. Smuggler

- **Class and stats:** regular, 33 HP; game scale size 1, shadow 1; the baseline Act 2 body
- **Does:** Quick Stab (1d6+5), Hide the Goods (block).
- **Silhouette and what it must communicate:** Cloaked, hunched, loot sack on the shoulder, dagger low. Reads 'sneaky stabber'.

```
a lean smuggler with a visible human face, a patched cloak with the hood pushed back and a striped scarf, {a bulging loot sack over one shoulder, a lumpy cloth sack tied with rope over one shoulder, a bulging loot sack with one gold coin showing over one shoulder, a bulging loot sack hanging from one hand, a bulging loot sack on his back} and a dagger in the other hand, shifty sideways look, a pirate with a single prop, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, skull, reaper, wizard
```

Permutation: the loot sack (plain, rope-tied, coin showing, hanging, on the back). 20 images; pick by a sack that reads as loot and a build apart from the Ruffian.

**If the result is wrong:**
- Too much like the Ruffian: "hood on the back, scarf up to the chin, no bandana".
- Dagger too big: "small dagger".
- Sack unreadable: "lumpy cloth sack tied with rope, one gold coin showing".

### 14. Lookout

- **Class and stats:** regular, 21 HP; game scale size 0.9, shadow 0.7
- **Does:** Signal (permanent Might on an ally), Sling Shot (1d4+4). Kill it first.
- **Silhouette and what it must communicate:** Smaller crew member standing tall on a crate, one arm raising a spyglass or flag. The raised arm = the buff.

```
a small lookout in the same cloak and striped scarf, standing on a small wooden crate that is part of the figure, one arm raised holding {a brass spyglass, a long brass spyglass pointing up, a short brass spyglass, a small red flag, a brass spyglass held to one eye}, a sling hanging from the belt, wide-brimmed hat tilted back, visible face, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [SMUGGLER-BASE] --ow 90
```

Permutation: the raised prop (spyglass, long spyglass, short spyglass, red flag, spyglass at the eye). 20 images; pick by a raised arm that reads as the buff.

**If the result is wrong:**
- Crate dominates: "crate small, lookout fills most of the frame".
- Not smaller: "short, child-sized".
- Spyglass unreadable: "long brass spyglass pointing up".

### 15. Cutpurse

- **Class and stats:** regular, 30 HP; game scale size 1, shadow 1
- **Does:** Distract (drains 3 ink), Knife in the Ribs (1d8+5).
- **Silhouette and what it must communicate:** Lean, leaning forward, dagger low behind the back, cut coin purses dangling from the belt. Reads 'steals, then stabs'.

```
a lean cutpurse in the same cloak with the hood pushed back, visible face, leaning forward with {a long thin dagger low and hidden behind the back, a short dagger hidden behind the back, a thin dagger hidden up one sleeve, a long thin dagger held low and half hidden, a small knife hidden behind the back}, a few stolen coin purses dangling from the belt, one raised eyebrow, a smirk, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [SMUGGLER-BASE] --ow 90
```

Permutation: the hidden blade (long, short, up the sleeve, half hidden, small knife). 20 images; pick by a forward lean and a blade that is hidden but readable.

**If the result is wrong:**
- Dagger in plain sight: "dagger hidden behind the back".
- Wrong number of purses: fix the count in Photoshop.
- Looks like the Smuggler: add "purple scarf, no sack".

### 16. Navigator

- **Class and stats:** regular, 36 HP; game scale size 1, shadow 1
- **Does:** Plot a Course (+2 Balance, first turn), Boarding Axe (2d4+5), Brace (block), Tangle the Lines (Barnacle Bind). Its next two moves are shown.
- **Silhouette and what it must communicate:** Tricorn, a brass sextant or compass held up in one hand and a boarding axe in the other. Reads 'plans ahead'.

```
a navigator in the same cloak with a tricorn hat, holding up {a brass sextant, a simple brass compass with a big needle, a brass spyglass, a brass sextant as big as his head, a rolled sea chart} in one hand and a boarding axe in the other, a blue coat collar, smug expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [SMUGGLER-BASE] --ow 90
```

Permutation: the held instrument (sextant, compass, spyglass, big sextant, sea chart). 20 images; pick by an instrument that reads as navigation.

**If the result is wrong:**
- Sextant looks like a gadget: "simple brass compass with a big needle".
- No chart: "a rolled sea chart tucked under the arm" (three props is the limit).
- Not like crew: raise --ow to 80.

### 17. Powder Monkey

- **Class and stats:** creature, 18 HP; game scale size 0.9, shadow 0.7
- **Does:** Lighting Fuse (NONE), Boom (2d6+11), Scampering (flees). The fuse is on a clock; 6 damage in the fuse turn puts it out.
- **Silhouette and what it must communicate:** A small monkey hugging a barrel of powder with a lit fuse on top, cap crooked, wide eyes. The fuse is the read: 'big hit coming, break it'.

```
a small monkey in a crooked sailor cap hugging a little powder barrel, {a short rope fuse, a long rope fuse, a long curly rope fuse, a thick short rope fuse, a rope fuse bent sideways} on top ending in a flat red-orange star shape with an ink outline, wide eyes, tail curled, rounded forms, a monkey with a pirate accessory, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, fire, flames, smoke, explosion --oref [SMUGGLER-BASE] --ow 15
```

Permutation: the fuse (short, long, curly, thick, bent). 20 images; pick by a visible fuse with a flat star tip and no flames.

**If the result is wrong:**
- Fuse missing or hidden: "long visible rope fuse with a flat red-orange star at the tip".
- Fuse drawn as flames: "flat star shape, no flame".
- Monkey looks realistic: "chunky cartoon monkey, round head".


## Batch D: the Act 2 reef creatures (9)

Creatures of the reef, `--p m7525836703105431461` (batch A and B picks). All take `a [sea animal] with [pirate accessory]` so they sit with the crew. Order: Reef Crab and Moray Eel first (the Moray Matriarch and Reef Warden are their elite versions, so check the family likeness: crab and eel should read as the same species as the elites, smaller and plainer), then Jellyfish, **Man o' War** (lock it, then make the Half with `--oref`), Sea Urchin, Ink Eater, Kelp Tangler, Albatross. Lock the Moray Eel as the Act 2 creature anchor.

### 18. Reef Crab

- **Class and stats:** creature, 39 HP (starts with 12 Block); game scale size 1, shadow 1
- **Does:** Burrow (block 8), Pinch (2d4+6), Snip Snip (3 hits). Clam passive: blocks the first hit each turn and keeps its Block.
- **Silhouette and what it must communicate:** Squat wide shell, two mismatched claws raised like fists, clamshell armour plate on the back. Echoes the Reef Warden at smaller scale.

```
a squat red reef crab with a wide plain shell, {one huge claw and one small claw raised, one huge claw and one tiny claw raised, two mismatched claws raised like fists, one huge claw raised high and one small claw down, one huge claw raised to pinch and one small claw on its hip}, a scallop shell strapped to its back, a tiny bandana tied around one eye stalk, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, barnacles, moss, rocks
```

Permutation: the claws (huge and small, huge and tiny, fists, one high, one pinching). 20 images; pick by clearly mismatched claws.

**If the result is wrong:**
- Claws same size: "one huge claw, one tiny claw".
- Too realistic: "cartoon crab, simple round shell".
- Shell plate missing: "a flat scallop shell strapped to the back like a backpack".

### 19. Moray Eel

- **Class and stats:** creature, 39 HP; game scale size 1, shadow 1
- **Does:** Slip Into the Rocks (block 7), Lunge (3d4+6), Coil (Bind). Ordered: hide, lunge, coil.
- **Silhouette and what it must communicate:** Eel rising upright from a small rock base, jaw wide open, a loose coil visible. Smaller and plainer than the Matriarch.

```
a green moray eel rising upright in a loose S-curve, {jaw wide open, jaw wide open showing a few chunky teeth, jaw wide open with a grumpy brow, jaw open in a lopsided grin, jaw wide open and a round surprised eye}, a loose coil in the tail, a tiny gold hoop earring, a small flat rock base as part of the figure, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, snake, dragon, coral
```

Permutation: the jaw and expression (open, chunky teeth, grumpy, grin, surprised). 20 images; pick by an upright eel with a readable open jaw.

**If the result is wrong:**
- Lies flat: "vertical, rising upright".
- Too many teeth: "a few chunky teeth".
- Rock base too big: "one small flat grey rock".
- Looks like a snake: "eel with a fin along the back, round eyes".

### 20. Jellyfish

- **Class and stats:** creature, 18 HP (a pack of 3); game scale size 0.85, shadow 0.6
- **Does:** Sting (1d4+4), Venom (Rot).
- **Silhouette and what it must communicate:** A small dome bell on short trailing tendrils, three drips of green venom. Reads at a glance as a small stinger.

```
a small jellyfish with {a solid opaque muted pink dome bell, a solid opaque muted lilac dome bell, a solid opaque muted peach dome bell, a solid opaque muted pink dome bell with a few flat cream spots, a solid opaque pale blue dome bell}, a few short trailing tendrils with flat green drips, tiny sleepy eyes on the bell, a little paper pirate hat, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, transparent, translucent
```

Permutation: the bell colour (pink, lilac, peach, spotted pink, pale blue). 20 images; pick by a solid opaque bell that is simple enough to repeat three times.

**If the result is wrong:**
- Translucent or glowing: "opaque flat colour, no glow, no transparency".
- Tendrils too long: "short tendrils".
- Wrong number of tendrils: fix the count in Photoshop.
- Not pack-readable: "simple enough to repeat three times".

### 21. Man o' War

- **Class and stats:** creature, 66 HP; game scale size 1.15, shadow 1
- **Does:** Stinging Tentacles (2d4+4), Bell Pulse (block). Splits at half health into two Man o' War Halves, each keeping half of what is left.
- **Silhouette and what it must communicate:** A tall blue float shaped like a bell with a visible seam down the middle, long tentacles below. The seam telegraphs the split.

```
a jellyfish-like sea creature with a big solid blue-violet bell float with {a bold stitched seam down the middle, a bold stitched seam with big cross stitches, a thick dark seam line down the middle, a zigzag stitched seam down the middle, a bold stitched seam down the middle and a crest on top}, a face on the float, a bundle of long tentacles below, a tiny white collar, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, ship, warship, boat, sail, transparent
```

Permutation: the seam (stitched, cross stitches, dark line, zigzag, with a crest). 20 images; pick by a seam that clearly telegraphs the split.

**If the result is wrong:**
- Seam missing: "a bold stitched seam line down the middle of the float".
- Looks like Jellyfish: "taller float, crest on top, much longer tentacles".
- Float glows: "opaque flat blue".
- Drawn as a ship: "a sea animal, no sails, no hull, no mast".

### 22. Man o' War Half

- **Class and stats:** creature, 33 HP (set when it splits; two appear); game scale size 0.8, shadow 0.8
- **Does:** Sting (1d6+3), Drift (block). Only appears when a Man o' War splits.
- **Silhouette and what it must communicate:** Half of the Man o' War: one eye, a flat cut side with the stitch showing, tentacles on one side only. Two of them should look like one broken creature.

```
half of a jellyfish-like sea creature, a bell float with {one flat cut side showing a stitched seam, one flat cut side facing right showing a stitched seam, one flat cut side showing a bold seam with loose thread ends, one straight cut side showing big stitches, one flat cut side held toward the viewer showing a stitched seam}, one eye, tentacles hanging from one side only, small and lopsided, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, ship, warship, boat, sail, transparent --oref [MAN-O-WAR] --ow 120
```

Permutation: the cut side (plain, facing right, loose threads, big stitches, toward the viewer). 20 images; pick by a half that clearly looks cut in two.

**If the result is wrong:**
- Looks like a full jellyfish: "cut vertically in half, flat side facing right".
- Wrong colour: use omni reference at --ow 150.
- Too small to read: "one big eye".

### 23. Sea Urchin

- **Class and stats:** creature, 45 HP; game scale size 1, shadow 1
- **Does:** Bristle (stacks Barbs that hit back), Spine Jab (2d4+5). Ordered.
- **Silhouette and what it must communicate:** A round ball with uneven spines of different lengths, some brass-tipped, grumpy face low. Reads 'hurts to hit'. Different from the Pufferfish: longer, thinner spines, sits on the ground.

```
a round magenta sea urchin with {long thin spines of uneven length radiating all around, fewer bolder spines of uneven length radiating all around, long thin spines with brass tips radiating all around, long thin spines all pointing up and out, long thin spines of uneven length and a flat bottom}, a grumpy face at the bottom front, a tiny pirate hook-hand holding a spine, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, hedgehog, pufferfish
```

Permutation: the spines (long thin, fewer bolder, brass tips, pointing up, flat bottom). 20 images; pick by a silhouette apart from the Pufferfish.

**If the result is wrong:**
- Looks like Pufferfish: "much longer thin spines, a flat bottom, no fins".
- Too many spines: "fewer, bolder spines".
- Colour too saturated: "dusty plum".

### 24. Ink Eater

- **Class and stats:** creature, 42 HP; game scale size 1, shadow 1
- **Does:** Tentacle Whip (2d4+4), Draw In (block for every ink you hold when it acts).
- **Silhouette and what it must communicate:** A bloated squid or octopus body, ink-pot navy, beak open with ink dripping from it, two thick tentacles. Reads 'drinks your ink'. Ink pot navy (#2A2E4C) is the body colour.

```
a bloated octopus in ink-pot navy with ink dripping from an open beak, {two thick tentacles holding an empty inkwell, two thick tentacles hugging a big inkwell, two thick tentacles holding an empty inkwell upside down, two thick tentacles holding up a small ink bottle, one thick tentacle holding an empty inkwell and one raised}, a tiny quill stuck in its head like a feather, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

Permutation: the tentacles and ink pot (inkwell, hugged, upside down, ink bottle, one raised). 20 images; pick by a navy body apart from the Baby Kraken.

**If the result is wrong:**
- Looks like the Baby Kraken: "squat, wide body, beak, navy, inkwell".
- Ink blobs unreadable: "flat navy drips only".
- Too dark: "dusty navy with paper-cream highlights".

### 25. Kelp Tangler

- **Class and stats:** creature, 42 HP; game scale size 1.05, shadow 1
- **Does:** Kelp Snare (puts 2 Seaweed in your bag), Slap (1d6+4).
- **Silhouette and what it must communicate:** A walking heap of kelp, a face in the middle, long fronds trailing like arms, a loose vine in one hand. Reads 'tangles your bag'.

```
a short round sea creature with a grumpy face in the middle, covered in flat green kelp leaves, two long fronds as arms, {one holding a loose rope-like vine, one holding a vine like a whip, one holding a vine tied in a knot, one holding a vine coiled over the arm, one holding a few fat vine loops up}, a tiny shell for a hat, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, bush, tree, moss, golem
```

Permutation: the vine in hand (loose, whip, knot, coiled, loops). 20 images; pick by a short body with a face that does not read as a bush.

**If the result is wrong:**
- Looks like a bush: "short round body with a face, flat leaf shapes, dripping".
- Too tall: "short wide body".
- Frond detail too busy: "a few fat fronds".

### 26. Albatross

- **Class and stats:** creature, 48 HP (usually a pair); game scale size 1.1, shadow 0.9
- **Does:** Dive (2d4+3), Ride the Wind (block). Aloft passive: half damage from each hit, three hits bring it down.
- **Silhouette and what it must communicate:** A big pale albatross with wings spread wide upward, one eye heavy-lidded, a tricorn on its head. Wide wings = 'hard to hit'. Three long wing feathers on each wing as a visual count for the three hits.

```
a plump white albatross with {wings spread wide and raised upward, wings spread wide like a fan, wings spread wide and tilted back, one wing raised and one wing out to the side, wings flapping wide}, a few long dark feathers at each wing tip, heavy-lidded eyes, a small tricorn hat, rounded forms, a sea bird with a pirate accessory, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, seagull
```

Permutation: the wing pose (raised, fan, tilted back, one up, flapping). 20 images; pick by wide wings that read as hard to hit.

**If the result is wrong:**
- Wings folded: "wings spread wide and raised".
- Wrong number of wing feathers: fix to three in Photoshop.
- Too realistic: "cartoon bird, simple white shapes".
- Too tall: "fat round body".


## Batch E: Act 2 dead and the summon-only helper (3)

The dead and the box. Drowned Sailor can use `--oref [RUFFIAN-GOLDEN]` (it is a Ruffian after a bad night). Fog Wraith is a flat pale lavender figure, same solid-fill language as the Phantom Quartermaster (opaque, no glow). The **Strongbox** is the summon-only helper that holds your die. Make it last, small, and read as 'something is trapped in there'.

### 27. Drowned Sailor

- **Class and stats:** regular, 39 HP; game scale size 1, shadow 1
- **Does:** Waterlogged Swing (2d3+6), Sink Down (block), Rise Again (heals itself once when low). Also summoned by the Admiral.
- **Silhouette and what it must communicate:** A slumped, soggy sailor in a striped shirt, seaweed on the hat, dripping. Reads 'zombie that gets back up'.

```
a slumped soggy sailor with {sea-green skin, pale blue-green skin, grey-green skin, pale teal skin, dusty olive green skin}, a torn striped shirt, a droopy hat with a strand of seaweed hanging from it, a dripping cutlass, tired heavy-lidded eyes, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, zombie, skeleton, skull, moss, gore --oref [RUFFIAN-GOLDEN] --ow 60
```

Permutation: the skin colour (sea-green, blue-green, grey-green, teal, olive). 20 images; pick by a soggy cartoon sailor, not horror and not the Ruffian.

**If the result is wrong:**
- Too horror: "cartoon comic sailor, no gore".
- Looks like the Ruffian: "sea-green skin, bigger droopy hat".
- No drip: "a few flat blue drops falling".
- Seaweed everywhere: "seaweed only on the hat".

### 28. Fog Wraith

- **Class and stats:** creature, 30 HP; game scale size 1, shadow 1
- **Does:** Thicken the Fog (drains 4 ink), Chill Touch (2d4+5), Fade (block). Eats ink.
- **Silhouette and what it must communicate:** A flat pale lavender sailor with a curled tail, hood back, long thin arms reaching forward. No legs. Reads 'fog'.

```
a slender sailor with a visible sad round face and a hood pushed back, a solid flat {pale lavender, pale lilac, pale blue-grey, pale grey-violet, pale periwinkle} body with an ink outline that ends in a curled tail instead of legs, two long thin arms reaching forward, a few flat cream cloud shapes with an ink outline curling around the tail, heavy-lidded sad eyes, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, ghost, mist, fog, transparent, skull, skeleton, reaper, scythe
```

Permutation: the body colour (lavender, lilac, blue-grey, grey-violet, periwinkle). 20 images; pick by an opaque body with a round soft face.

**If the result is wrong:**
- Glows or transparent: "opaque flat solid fill".
- Looks like the Phantom Quartermaster: "no book, no hat, just a hood and long arms".
- Clouds too big: "two small flat cream clouds, only at the tail".
- Skull face: "round soft human face, two sad eyes".

### 29. Strongbox

- **Class and stats:** creature, 27 HP (summoned by the Phantom Quartermaster); game scale size 0.9, shadow 0.8
- **Does:** Locked (does nothing). Holds one of your dice; break it to get the die back.
- **Silhouette and what it must communicate:** A small ironbound chest with a big padlock and a chain, lid slightly ajar with a die face peeking out. A keyhole eye. Reads 'your die is trapped in here'.

```
a small ironbound wooden treasure chest with a big brass padlock and a chain wrapped around it, the lid slightly ajar with {a six-sided die pip face peeking out, one white die with pips sticking out of the gap, a big white die with pips sticking out of the gap, a small white die sitting in the gap, a white die with red pips peeking out}, one keyhole eye, rounded forms, a chest with a pirate accessory, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, teeth, tongue, mimic, monster
```

Permutation: the die in the gap (pip face, white die, big die, small die, red pips). 20 images; pick by a die you can see and a chest with no teeth.

**If the result is wrong:**
- No die visible: "one white die with pips sticking out of the gap".
- Looks like a mimic: "no teeth, no tongue".
- Too ornate: "plain planks, a few iron bands".


## Batch F: the Act 1 crew kit (7)

The Pirate Ruffian (batch A) is the base for the crew: use `--oref [RUFFIAN-GOLDEN] --ow 90` on all of them. Heads, hats and props change; the build stays. If the omni reference drifts, edit the approved Ruffian in ChatGPT or Gemini instead. Order: Deckhand, Thug, Brawler (a stocky, bare-fisted build: raise --ow to 40 for the elite Bosun), Bill, Peg-leg, Corsair Gunner, **The Bosun** (elite, 1536 high, last).

### 30. Deckhand

- **Class and stats:** regular, 23 HP; game scale size 1, shadow 1
- **Does:** Slash (1d6+3), Duck (block).
- **Silhouette and what it must communicate:** Sleeves rolled up, a bucket-and-mop in one hand and a cutlass in the other. The mop says 'the lowest rank on the ship'.

```
a young pirate deckhand with rolled-up sleeves and a flat cap, holding {a wooden mop, a short wooden mop, a wooden mop as tall as him, a wooden mop over one shoulder, a scrubbing brush} in one hand and a cutlass in the other, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

Permutation: the mop (plain, short, tall, on the shoulder, scrubbing brush). 20 images; pick by a prop that says lowest rank and a face apart from the Ruffian.

**If the result is wrong:**
- Looks identical to the Ruffian: "flat cap, bare feet, mop as tall as him".
- Mop dominates: "short mop".
- Mop and cutlass merge: "mop in the left hand, cutlass in the right, clearly separate".

### 31. Thug

- **Class and stats:** regular, 28 HP; game scale size 1, shadow 1
- **Does:** Heavy Swing (2d4+5), Mock (debuff), Parry (block).
- **Silhouette and what it must communicate:** A broad brute with a studded club, a smirk, and a scar. Wider than the Ruffian. The sneer says 'Mock'.

```
a broad-shouldered pirate thug with {a studded wooden club over one shoulder, a chunky club with three brass studs over one shoulder, a studded wooden club held low in both hands, a studded wooden club raised in one fist, a big studded wooden club held out to one side}, a scar across the cheek, a sneering smirk, a tight sleeveless vest, an earring, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

Permutation: the club and how it is held (shoulder, studded, low, raised, out to the side). 20 images; pick by a broad build and a chunky club.

**If the result is wrong:**
- Not wide enough: "twice as broad as the Ruffian".
- Club looks realistic: "chunky club with three brass studs".
- No sneer: "one corner of the mouth raised, sneering".

### 32. Brawler

- **Class and stats:** regular, 26 HP; game scale size 1.05, shadow 1
- **Does:** Haymaker (1d6+4), Guard (block). Grudge passive: Block dice make it stronger, once a turn.
- **Silhouette and what it must communicate:** Bare fists wrapped in bandages, boxing stance, a black eye. No weapon: the fists are the prop. Skin tone is slightly warmer than the other pirates.

```
a stocky bare-fisted pirate brawler {in a boxing stance, in a boxing stance with both fists up, in a boxing stance leaning forward, in a boxing stance with one fist pulled back, in a wide boxing stance}, bandaged knuckles on both fists, a black eye, a bare chest with suspenders and a bandana, warm peach skin, a grin, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

Permutation: the boxing stance (plain, fists up, leaning, fist back, wide). 20 images; pick by clear fists, no weapon, and a stocky body.

**If the result is wrong:**
- Has a weapon: "no weapon, only fists".
- Too muscular: "stocky, belly, short arms".
- Looks like the Thug: "bare fists, bandana, no club".

### 33. Bill

- **Class and stats:** regular, 16 HP; game scale size 1, shadow 1
- **Does:** Heavy Swing (2d3+2), Sharpen Cutlass (permanent Might), Parry (block). Heartache passive with Elizabeak.
- **Silhouette and what it must communicate:** A lovesick pirate: a whetstone in one hand and a cutlass in the other, a blue scarf that matches Elizabeak's bow, and a heart tattoo. Soft eyes. Reads 'one half of a pair'.

```
a lovesick pirate sharpening a cutlass on a whetstone, a blue scarf at the neck and a small heart tattoo on the forearm, {soft sad heavy-lidded eyes, soft dreamy half-closed eyes, drooping brows and a wobbly frown, wide teary eyes, a dreamy sigh with half-closed eyes}, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

Permutation: the lovesick expression (sad, dreamy, frown, teary, sigh). 20 images; pick by soft eyes that are not angry.

**If the result is wrong:**
- Not paired-looking: "matching blue ribbon and a small heart".
- Looks angry: "soft sad eyes, drooping brows".
- Looks like the Ruffian: "different hat, no bandana, sailor cap".

### 34. Peg-leg

- **Class and stats:** regular, 14 HP; game scale size 1, shadow 1
- **Does:** Stretching, Removing Leg (no damage), Throwing Leg (2d4+14), Escaping (flees). A big hit on a clock.
- **Silhouette and what it must communicate:** A lopsided pirate hopping on one leg with his own wooden leg raised over his head to throw. The raised leg is the telegraph. One leg only.

```
a lopsided pirate balancing on one leg, holding {his own detached wooden peg leg raised high over his head ready to throw, his own detached wooden peg leg held back like a spear, his own detached wooden peg leg as big as his arm raised high, his own wooden peg leg raised in both hands over his head, his own detached wooden peg leg swung back over one shoulder}, one trouser leg empty, a scruffy beard, a bandana, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

Permutation: the raised peg leg (overhead, like a spear, big, two hands, over the shoulder). 20 images; pick by one leg only and a peg leg that reads as the throw.

**If the result is wrong:**
- Two legs: "one leg only, the other trouser leg empty".
- Peg leg not clear: "large wooden peg leg raised in the air".
- Falls over: "balanced, upright, one foot flat".

### 35. Corsair Gunner

- **Class and stats:** regular, 28 HP; game scale size 1, shadow 1
- **Does:** Take Aim (block), Volley Fire (3d4+6), Reload (no action). A three-turn cycle.
- **Silhouette and what it must communicate:** One eye squinting down the barrel of a long blunderbuss, a powder horn at the belt, a feathered hat. The long gun makes the silhouette lean. Reads 'aims, fires, reloads'.

```
a corsair gunner with one eye squinting down the barrel of {a long blunderbuss, a blunderbuss longer than his body, a long blunderbuss with a flared brass muzzle, a long blunderbuss resting on one shoulder, a long thin musket}, a powder horn hanging from the belt, a feathered tricorn, the other eye wide open, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

Permutation: the gun (blunderbuss, longer than him, flared muzzle, on the shoulder, musket). 20 images; pick by a long gun that makes the body lean.

**If the result is wrong:**
- Gun too short: "long blunderbuss, longer than his body".
- Both eyes shut or covered: "left eye wide open, right eye squinting".
- Looks like the Captain: "plain hat, no coat".

### 36. The Bosun

- **Class and stats:** elite, 66 HP (elite); game scale size 1.15, shadow 1.2; sprite 1536 high
- **Does:** Bellow (+2 permanent Might), Belaying Pin (2d6+4), Lash (3d4+2), Brace (block). Grudge passive: every Block die you play makes him hit harder.
- **Silhouette and what it must communicate:** A big red-faced bosun, mouth wide open bellowing, a belaying pin in one fist and a coiled rope lash in the other. The open mouth is the oversized feature. Warm skin tone.

```
a stocky red-faced sailor, {an oversized wide-open bellowing mouth, a bellowing mouth as wide as his face, a wide-open bellowing mouth with a huge tongue, a wide-open bellowing mouth with a gold tooth, a wide-open bellowing mouth with a few crooked teeth} as the one oversized feature, a belaying pin in one fist and a coiled rope lash in the other, a peaked cap, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, soldier, officer, crown --oref [RUFFIAN-GOLDEN] --ow 25
```

Permutation: the bellowing mouth (oversized, face-wide, tongue, gold tooth, crooked teeth). 20 images; pick by a mouth that is the biggest thing on the face.

**If the result is wrong:**
- Not bigger than the Thug: "half again as big, broad chest".
- Mouth too small: "mouth as wide as his face".
- Rope too thin: "thick coiled rope lash".
- No whistle: add "a small brass whistle on a chain" (props stay at three).


## Batch G: Act 1 creatures, the Giant Conch and the Barnacle Titan (6)

The rest of Act 1: three small creatures (Seagull, Elizabeak, Barrel o' Fish, Driftnet Fish), then the two big ones. Seagull and Elizabeak share a seagull body: base the Elizabeak on the approved Seagull with `--oref [SEAGULL] --ow 90`. The **Giant Conch** (elite) and **Barnacle Titan** (boss) are 1536 high; the Titan is the biggest piece in the game so far, so generate it last and give it room. `--p m7525836703105431461` is the golden set.

### 37. Seagull

- **Class and stats:** creature, 6 HP; game scale size 1, shadow 0.5
- **Does:** Peck (2d2-1), Evade (block). A pack enemy.
- **Silhouette and what it must communicate:** A small round gull, beak open, wings half spread. Repeats three times in a fight, so keep the shape simple.

```
a small round white seagull with wings half spread and its beak wide open, {a stolen biscuit in its beak, a stolen fish tail in its beak, a stolen gold coin in its beak, a stolen sock in its beak, a stolen bread crust in its beak}, a tiny sailor collar, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

Permutation: the stolen item (biscuit, fish tail, coin, sock, bread crust). 20 images; pick by a simple round gull apart from the Parrot.

**If the result is wrong:**
- Looks like the Parrot: "white and grey, yellow beak, long thin legs".
- Too detailed: "flat white shapes, two grey wing tips".
- Not pack-readable: "simple silhouette".

### 38. Elizabeak

- **Class and stats:** creature, 12 HP; game scale size 1, shadow 1
- **Does:** Flutter (-1 Might on you), Flap (block and attack), Rest (heals at half health). Heartache passive with Bill.
- **Silhouette and what it must communicate:** A plump seabird with long eyelashes and a blue bow that matches Bill's scarf, wings held up like a fan. Reads 'the other half of the pair'.

```
a plump white seabird with long eyelashes and a blue bow on its head, {wings held up like a fan, wings held open wide, wings held up in front of its face like a shy fan, wings folded over its chest, one wing raised to wave}, a small heart-shaped locket, soft sad heavy-lidded eyes, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [SEAGULL] --ow 90
```

Permutation: the wing pose (fan, open, shy fan, folded, waving). 20 images; pick by a plump bird that reads as the other half of the pair.

**If the result is wrong:**
- Not matching Bill: "blue bow, same blue as Bill's scarf".
- Too cute: "silly-serious expression, heavy lids".
- Looks like the Seagull: "plumper, bow, lashes".

### 39. Barrel o' Fish

- **Class and stats:** creature, 12 HP; game scale size 1, shadow 1
- **Does:** Rot (debuff), Feeding Frenzy (heals an ally), Snap (2d2). Support enemy.
- **Silhouette and what it must communicate:** An open wooden barrel crammed with fish tails and one big toothy fish face snapping out of the top. Reads 'bad smell, feeds friends'.

```
an open wooden barrel crammed with fish, fish tails sticking out of the top, {one big toothy fish face snapping out of the opening, one fish face as big as the barrel snapping out of the opening, one grinning fish face with a few teeth snapping out of the opening, one big goggle-eyed fish face gulping out of the opening, one big angry fish face with a few sharp teeth leaning out of the opening}, a few flat pale green swirl shapes with an ink outline rising from the top, rounded forms, a barrel with a pirate accessory, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, mist, smoke, fog
```

Permutation: the fish face (toothy, barrel-sized, grinning, goggle-eyed, angry). 20 images; pick by a face that reads at a glance with tails in the barrel.

**If the result is wrong:**
- Barrel plain: "fish tails sticking out of the top".
- Swirls too big or soft: "two small flat swirls, solid green, ink outline".
- Face too small: "large fish face with teeth".

### 40. Driftnet Fish

- **Class and stats:** creature, 14 HP; game scale size 1, shadow 1
- **Does:** Shiny Scales (stronger when hit), Snap (1d2+3), Overwhelm (drains ink). A pack enemy.
- **Silhouette and what it must communicate:** A silver fish tangled in a torn net, scales shining. The torn net is the oversized feature. Reads 'hitting it makes it stronger'. Keep the silver in the steel (#8C939B) range.

```
a steel-grey fish with scales drawn as simple rows of arcs, tangled in {a torn fishing net draped over one fin, a small torn net wrapped around its tail, a torn fishing net hanging from its mouth, a torn fishing net draped over its back, a torn fishing net wrapped around its middle}, wide staring eyes, rounded forms, a fish with a pirate accessory, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, shine, sparkle, glitter
```

Permutation: where the net sits (over a fin, round the tail, from the mouth, over the back, round the middle). 20 images; pick by a small net and a dull steel-grey fish.

**If the result is wrong:**
- Net dominates: "net small, only over one fin".
- Fish too realistic: "cartoon fish, simple round scales".
- Looks shiny: "dull flat steel grey, no highlights".

### 41. Giant Conch

- **Class and stats:** elite, 55 HP (elite); game scale size 1, shadow 1.25; sprite 1536 high
- **Does:** Siren Hum (drains ink), Shell Slam (3d4+3), Echo (copies your last action), Retreat Inward (block). Conch layers passive: three shell layers that each break at 8/10/12 damage, then it is stunned.
- **Silhouette and what it must communicate:** A huge spiral conch shell on a pair of stubby legs with a grumpy face in the opening and three stacked shell plates that look like layers. Open mouth for Siren Hum.

```
a spiral conch shell standing on two stubby legs, {a few stacked shell plates on the spiral, clearly separate stacked shell plates on the spiral, a few stacked shell plates with brass rims, a pointed spiral with a few stacked shell plates, a few wide stacked shell plates on the spiral} as the one oversized feature, a grumpy face with an open mouth in the shell opening, brass trim, menacing but comic, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, turtle, snail, hermit crab
```

Permutation: the shell plates (stacked, separate, brass rims, pointed spiral, wide). 20 images; pick by clearly separate layers and a shape apart from the Turtle.

**If the result is wrong:**
- Layers not readable: "clearly separate stacked plates"; fix the count to three in Photoshop.
- Looks like the Turtle: "spiral cone shape, pointed, pale".
- Looks like a snail: "no eyestalks, no soft body, only two legs and a face".
- Face missing: "large grumpy face in the opening".

### 42. Barnacle Titan

- **Class and stats:** boss, 125 HP (boss); game scale size 1, shadow 1.5; sprite 1536 high (largest figure in Act 1)
- **Does:** Crushing Slam (2d6+6), Harden Shell (block 6), Barnacle Bind (debuff).
- **Silhouette and what it must communicate:** A sea giant with grey skin and small barnacles, one gigantic fist raised to slam, a heavy shell-like back, small head. The fist is the signature weapon; the barnacles are the Bind.

```
a sea giant, a man-shaped brute with bare grey skin and small barnacles, a small head with heavy-lidded eyes between huge shoulders, one {gigantic fist raised to slam, gigantic fist as big as his head raised to slam, gigantic fist raised over his head to slam, gigantic fist drawn back to punch, gigantic fist with small barnacles on the knuckles raised to slam} as the one signature weapon, a heavy shell-like back, full body, three-quarter view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), heavy broad build, small head, huge shoulders, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, moss, golem, rock, stone, statue, mountain
```

Permutation: the fist (raised, head-sized, overhead, drawn back, barnacle knuckles). 20 images; pick by a fist that is the signature and smooth grey skin with no moss.

**If the result is wrong:**
- Fist too small: "fist as big as his head".
- Looks like a golem: "bare grey skin, barnacles only on shoulders and fist, shell back".
- Mossy or stony: "no moss, smooth grey skin".
- Reads small: scale the cutout up in Photoshop (the game scales the sprite anyway).


## Checklist


**Batch A: the anchors (6 Act 1 enemies, redo these first)**
- [ ] Pirate Ruffian: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Parrot: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Baby Kraken: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Turtle: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Pufferfish: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Pirate Captain: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1536 high), sprite index set

**Batch B: Act 2 elites and the boss (6)**
- [ ] Smuggler Queen: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1536 high), sprite index set
- [ ] Brine Hag: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1536 high), sprite index set
- [ ] Phantom Quartermaster: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1536 high), sprite index set
- [ ] Reef Warden: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1536 high), sprite index set
- [ ] Moray Matriarch: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1536 high), sprite index set
- [ ] The Drowned Admiral: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1536 high), sprite index set

**Batch C: the Act 2 crew kit (5)**
- [ ] Smuggler: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Lookout: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Cutpurse: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Navigator: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Powder Monkey: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set

**Batch D: the Act 2 reef creatures (9)**
- [ ] Reef Crab: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Moray Eel: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Jellyfish: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Man o' War: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Man o' War Half: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Sea Urchin: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Ink Eater: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Kelp Tangler: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Albatross: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set

**Batch E: Act 2 dead and the summon-only helper (3)**
- [ ] Drowned Sailor: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Fog Wraith: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Strongbox: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set

**Batch F: the Act 1 crew kit (7)**
- [ ] Deckhand: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Thug: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Brawler: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Bill: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Peg-leg: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Corsair Gunner: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] The Bosun: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1536 high), sprite index set

**Batch G: Act 1 creatures, the Giant Conch and the Barnacle Titan (6)**
- [ ] Seagull: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Elizabeak: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Barrel o' Fish: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Driftnet Fish: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1024 high), sprite index set
- [ ] Giant Conch: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1536 high), sprite index set
- [ ] Barnacle Titan: generated, picked, silhouette checked at 48 px, on parchment and slate, cleaned up, exported (1536 high), sprite index set

**Whole set**
- [ ] Six anchors approved and saved to `docs/art/golden/`
- [ ] All prompts and picked source images kept in `docs/art/` (store-page AI disclosure)
- [ ] Line weight matches the golden set across all batches
- [ ] Act 2 reads as one family (teal, brass, fog)
- [ ] Palette snap passes (nothing outside the bible table)
