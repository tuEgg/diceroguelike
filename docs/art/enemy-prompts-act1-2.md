# Enemy art prompts: Act 1 and Act 2 (Midjourney)

Ready-to-paste prompts for every Act 1 and Act 2 enemy in `scEnemies` and `scActTwo`. Follows `docs/art/enemy-pipeline.md` (workflow, template, per-class lines), `docs/art/style-bible.md` (palette, outline, sizes) and `docs/design/enemies-act2-3.md` (what each enemy does). Names are exactly as in the code. Written 2026-11-28; nothing here is verified until the pictures come out.

> **Elites and bosses (2026-11-29):** the humanoid ones use adult proportions instead of chibi ("head one quarter of body height, broad shoulders, strong jaw") so they read apart from the regulars. Hulking ones use a heavy broad build. Creatures (Moray Matriarch, Giant Conch) stay as they were. If the Ruffian reference pulls the result too childish, drop its Omni weight to about 25.

## How to use

> **Style code (2026-11-29):** every prompt carries `--p m7525836703105431461`, the Midjourney moodboard built from the five cleaned anchors (Ruffian, Parrot, Baby Kraken, Turtle, Pufferfish; flattened on pure white). It replaces the old `--sref` golden set and icon sheet. Keep the moodboard to those five. Characters go in the **Omni Reference** slot (Midjourney V7), not in the prompt text.


- One sprite per enemy: single full-body figure, **side view facing left** (bosses three-quarter view), **plain white background**, no ground, no scenery, no cast shadow (the game draws the contact shadow from `shadow_scale`). Cut out in Photoshop, export a transparent PNG, **1024 high for regulars, 1536 high for elites and bosses**. Every prompt is `--ar 3:4`.
- The template (kept word for word from the pipeline):
  `[subject], full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery`
- Placeholders to fill in: `[RUFFIAN-GOLDEN]`, `[SMUGGLER-BASE]`, `[SEAGULL]`, `[MAN-O-WAR]` = the picked image of that enemy, put in the **Omni Reference** slot (weight slider = `--ow`; lower to loosen, raise to keep the outfit). Optional: add `--seed [SEED]` (the seed of the Ruffian or Smuggler pick) to keep a family consistent. The style is already in every prompt (`--p m7525836703105431461`).
- In the Midjourney web editor: drop the style image in the **Style reference** slot (the golden set or icon sheet) and the character image in the **Omni Reference** slot; the slot adds `--oref` for you and its weight slider is `--ow`. Omni Reference is for the current model only, so drop any old `--cref`/`--cw` from earlier drafts.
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

The Act 2 cast starts here (the design doc says elites and boss first). All 1536 high, style is the moodboard code in every prompt. Generate in this order: **Smuggler Queen** (human elite, the face of the act), **Brine Hag**, **Phantom Quartermaster**, **Reef Warden**, **Moray Matriarch**, then **The Drowned Admiral**. Lock the Smuggler Queen as the Act 2 human style anchor (gold accent, coats, braid) and the Drowned Admiral as the act's colour anchor (sea-green, barnacles, pale teal). Act 2 mood: fog, coves, drowned ships; muted teal and brass over the Act 1 palette. Elites get one accent colour each, from the notes.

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
- **Silhouette and what it must communicate:** Hunched, crooked, long barnacle-crusted claws held out in front, kelp for hair. The claws are the oversized feature. Green accent.

```
a hunched sea hag, larger, enormous barnacle-crusted claw hands held out in front as the one oversized feature, tangled kelp hair, tattered green dress, a small bubbling cauldron hooked on her belt, sea-green accent, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Too scary or gruesome: "silly witch face, big nose, comic".
- Claws too small: "each hand as big as her head".
- Cauldron missing: "small iron pot bubbling on a chain at her hip".

### 9. Phantom Quartermaster

- **Class and stats:** elite, 90 HP; game scale size 1.2, shadow 1.2; sprite 1536 high
- **Does:** Cold Ledger (drains ink), Impound (brings a Strongbox that holds one of your dice), Audit (copies your last action), Dock Pay (3d4+6), Short Hands (Barnacle Bind).
- **Silhouette and what it must communicate:** A ghostly quartermaster with a wisp tail instead of legs, hugging a huge ledger book and quill. The ledger is the oversized feature (Audit, Cold Ledger); a ring of keys at his belt (Impound). Pale teal accent.

```
a ghostly pirate quartermaster, larger, flat pale teal ghost with a wisp tail instead of legs, hugging a huge oversized ledger book as the one oversized feature, a quill in one hand and a big ring of iron keys at his belt, tiny round spectacles, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Ghost has transparency or glow: "opaque flat pale teal, no transparency, no glow".
- Ledger too small: "ledger as tall as his torso".
- No keys: "ring of three large iron keys".

### 10. Reef Warden

- **Class and stats:** elite, 100 HP; game scale size 1.3, shadow 1.2; sprite 1536 high (largest Act 2 elite)
- **Does:** Tidal Maul (3d4+7), Reef Wall (block 8), Rally the Flock (permanent Might on its allies). Clam passive: blocks the first hit each turn and keeps its Block. Fights beside two Albatrosses.
- **Silhouette and what it must communicate:** A hulking armoured crab-man whose big clamshell shield and shoulder shells give a wide, blocky silhouette. The clam shield is the oversized feature and says Block. A conch horn at the belt calls the flock. Slate-blue accent.

```
a hulking reef guardian, a crab-like warrior in coral armour, larger, a huge oversized clamshell shield as the one oversized feature, a coral club in the other claw, a conch horn at his belt, slate-blue accent, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), heavy broad build, small head, huge shoulders, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Too much like Reef Crab: "humanoid upright stance, armoured, standing tall".
- Shield not readable: "clamshell shield with ridges, held in front, taller than his head".
- Too detailed coral: "simple chunky coral club, three branches".

### 11. Moray Matriarch

- **Class and stats:** elite, 95 HP; game scale size 1.3, shadow 1.2; sprite 1536 high
- **Does:** Hide (block 8), Lunge (3d4+8), Coil Bind. Rattled passive: stunned the first time it falls to half health.
- **Silhouette and what it must communicate:** An enormous old eel in an S-curve rising out of a rock pile (the frame is tall 3:4, so draw her upright): huge jaw open, scarred snout, a gold earring. Green accent. The rocks she hides in are part of the sprite's base.

```
an enormous elderly moray eel rising upright in an S-curve out of a small pile of rocks, larger, a huge oversized open jaw full of crooked teeth as the one oversized feature, a scarred snout and a gold hoop earring, green accent, menacing but comic, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Eel lies horizontal and tiny: "rising upright, vertical S-curve, fills the frame height".
- Teeth too realistic: "chunky cartoon teeth, ten teeth".
- Rocks too detailed: "three plain flat grey rocks".

### 12. The Drowned Admiral

- **Class and stats:** boss, 158 HP (boss); game scale size 1.5, shadow 1.5; sprite 1536 high (largest in Act 2)
- **Does:** Raise the Flag (+2 permanent Might), Broadside (3d6+8), Ghostly Hull (block 9), Anchor Chain (Bind), Tolling Bell (drains ink), Barnacle Shot (puts Seaweed in your bag), Raise the Crew (summons a Drowned Sailor at half health).
- **Silhouette and what it must communicate:** A towering admiral in a barnacle-crusted naval coat and bicorne with seaweed, one huge anchor on a chain as the signature weapon, a tattered flag on his back and a ship's bell at his belt. Reads 'the drowned navy'. Biggest figure of the act.

```
a towering drowned admiral, very large fills the frame, a barnacle-crusted naval coat and a seaweed-draped bicorne hat, sea-green skin, one huge anchor on a chain slung over his shoulder as the one signature weapon, a tattered flag on his back and a small ship's bell at his belt, menacing, full body, three-quarter view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Too skeletal or horror: "cartoon, sea-green grumpy face, not a skeleton".
- Anchor too small: "anchor as big as his torso".
- Too many details: "remove the flag, keep anchor and bell only".


## Batch C: the Act 2 crew kit (5)

One body, different hats and props. Generate the **Smuggler** first (it is the base prompt), pick the best, and upload it as `[SMUGGLER-BASE]`. The other four use `--oref [SMUGGLER-BASE] --ow 90` so they keep the build and cloak while the hat, prop and pose change. If `--oref` drifts, take the Smuggler into ChatGPT or Gemini instead ("same character, different hat" is the pipeline's edit job): `keep the exact same character, outline and colours, but change [x]`. The Powder Monkey is a creature in crew kit (cap, powder barrel). Lookout and Powder Monkey are small (size 0.9); keep them clearly smaller than the Smuggler in the final PNG scale.

### 13. Smuggler

- **Class and stats:** regular, 33 HP; game scale size 1, shadow 1; the baseline Act 2 body
- **Does:** Quick Stab (1d6+5), Hide the Goods (block).
- **Silhouette and what it must communicate:** Hooded, hunched, loot sack on the shoulder, dagger low. Reads 'sneaky stabber'.

```
a lean smuggler in a hooded patched cloak and a striped scarf, a bulging loot sack over one shoulder and a dagger in the other hand, shifty sideways look, a pirate with a single prop, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Too much like the Ruffian: "hood up, scarf over the chin, no bandana".
- Dagger too big: "small dagger".
- Sack unreadable: "lumpy cloth sack tied with rope, one gold coin showing".

### 14. Lookout

- **Class and stats:** regular, 21 HP; game scale size 0.9, shadow 0.7
- **Does:** Signal (permanent Might on an ally), Sling Shot (1d4+4). Kill it first.
- **Silhouette and what it must communicate:** Smaller crew member standing tall on a crate, one arm raising a spyglass or flag. The raised arm = the buff.

```
a small lookout in the same hooded cloak and striped scarf, standing on a wooden crate with one arm raised holding a brass spyglass, a sling hanging from the belt, wide-brimmed hat, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [SMUGGLER-BASE] --ow 90
```

**If the result is wrong:**
- Crate dominates: "crate small, lookout fills most of the frame".
- Not smaller: "short, child-sized".
- Spyglass unreadable: "long brass spyglass pointing up".

### 15. Cutpurse

- **Class and stats:** regular, 30 HP; game scale size 1, shadow 1
- **Does:** Distract (drains 3 ink), Knife in the Ribs (1d8+5).
- **Silhouette and what it must communicate:** Lean, leaning forward, dagger low behind the back, cut coin purses dangling from the belt. Reads 'steals, then stabs'.

```
a lean cutpurse in the same hooded cloak, leaning forward with a long thin dagger low and hidden behind the back, three stolen coin purses dangling from the belt, one raised eyebrow, a smirk, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [SMUGGLER-BASE] --ow 90
```

**If the result is wrong:**
- Dagger in plain sight: "dagger hidden behind the back".
- Too many purses: "three coin purses".
- Looks like the Smuggler: raise hood, add "purple hood".

### 16. Navigator

- **Class and stats:** regular, 36 HP; game scale size 1, shadow 1
- **Does:** Plot a Course (+2 Balance, first turn), Boarding Axe (2d4+5), Brace (block), Tangle the Lines (Barnacle Bind). Its next two moves are shown.
- **Silhouette and what it must communicate:** Tricorn, a brass sextant or compass held up in one hand and a boarding axe in the other. Reads 'plans ahead'.

```
a navigator in the same cloak with a tricorn hat, holding up a brass sextant in one hand and a boarding axe in the other, a rolled sea chart tucked under the arm, blue accent coat collar, smug expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [SMUGGLER-BASE] --ow 90
```

**If the result is wrong:**
- Sextant looks like a gadget: "simple brass compass with a big needle".
- Too many props: "drop the chart, keep sextant and axe".
- Not like crew: raise --ow to 80.

### 17. Powder Monkey

- **Class and stats:** creature, 18 HP; game scale size 0.9, shadow 0.7
- **Does:** Lighting Fuse (NONE), Boom (2d6+11), Scampering (flees). The fuse is on a clock; 6 damage in the fuse turn puts it out.
- **Silhouette and what it must communicate:** A small monkey hugging a barrel of powder with a lit, sparking fuse on top, cap crooked, wide eyes. The fuse is the read: 'big hit coming, break it'.

```
a small monkey in a crooked sailor cap hugging a little powder barrel with a lit fuse sparking on top, wide eyes, tail curled, rounded forms, a monkey with a pirate accessory, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [SMUGGLER-BASE] --ow 15
```

**If the result is wrong:**
- Fuse missing or hidden: "long visible fuse with a flat red-orange spark".
- Spark glows: "flat spark, no glow".
- Monkey looks realistic: "chunky cartoon monkey, round head".


## Batch D: the Act 2 reef creatures (9)

Creatures of the reef, `--p m7525836703105431461` (batch A and B picks). All take `a [sea animal] with [pirate accessory]` so they sit with the crew. Order: Reef Crab and Moray Eel first (the Moray Matriarch and Reef Warden are their elite versions, so check the family likeness: crab and eel should read as the same species as the elites, smaller and plainer), then Jellyfish, **Man o' War** (lock it, then make the Half with `--oref`), Sea Urchin, Ink Eater, Kelp Tangler, Albatross. Lock the Moray Eel as the Act 2 creature anchor.

### 18. Reef Crab

- **Class and stats:** creature, 39 HP (starts with 12 Block); game scale size 1, shadow 1
- **Does:** Burrow (block 8), Pinch (2d4+6), Snip Snip (3 hits). Clam passive: blocks the first hit each turn and keeps its Block.
- **Silhouette and what it must communicate:** Squat wide shell, two mismatched claws raised like fists, clamshell armour plate on the back. Echoes the Reef Warden at smaller scale.

```
a squat red reef crab with a wide barnacled shell, two mismatched claws raised, a clamshell plate on its back, a tiny bandana tied around one eye stalk, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Claws same size: "one huge claw, one small claw".
- Too realistic: "cartoon crab, simple round shell".
- Clam plate missing: "a scallop shell plate strapped to the back".

### 19. Moray Eel

- **Class and stats:** creature, 39 HP; game scale size 1, shadow 1
- **Does:** Slip Into the Rocks (block 7), Lunge (3d4+6), Coil (Bind). Ordered: hide, lunge, coil.
- **Silhouette and what it must communicate:** Eel rising upright from a few rocks, jaw wide open, a loose coil visible. Smaller and plainer than the Matriarch.

```
a green moray eel rising upright in a loose S-curve from a small pile of rocks, jaw wide open, one coil around a rock, a tiny gold hoop earring, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Lies flat: "vertical, rising upright".
- Teeth too many: "eight chunky teeth".
- Rocks too big: "three tiny rocks".

### 20. Jellyfish

- **Class and stats:** creature, 18 HP (a pack of 3); game scale size 0.85, shadow 0.6
- **Does:** Sting (1d4+4), Venom (Rot).
- **Silhouette and what it must communicate:** A small dome bell on short trailing tendrils, three drips of green venom. Reads at a glance as a small stinger.

```
a small muted pink jellyfish with a round dome bell, five short trailing tendrils with green drips, tiny sleepy eyes on the bell, a little paper pirate hat, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Translucent or glowing: "opaque flat pink, no glow, no transparency".
- Tendrils too long: "short tendrils".
- Not pack-readable: "simple enough to repeat three times".

### 21. Man o' War

- **Class and stats:** creature, 66 HP; game scale size 1.15, shadow 1
- **Does:** Stinging Tentacles (2d4+4), Bell Pulse (block). Splits at half health into two Man o' War Halves, each keeping half of what is left.
- **Silhouette and what it must communicate:** A tall blue float shaped like a bell with a visible seam down the middle, long tentacles below. The seam telegraphs the split.

```
a Portuguese man o' war with a big blue-violet bell float with a clear seam down the middle, a face on the float, a bundle of long tentacles below, a tiny captain's collar, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Seam missing: "a bold stitched seam line down the middle of the float".
- Looks like Jellyfish: "taller float, crest on top, much longer tentacles".
- Float glows: "opaque flat blue".

### 22. Man o' War Half

- **Class and stats:** creature, 33 HP (set when it splits; two appear); game scale size 0.8, shadow 0.8
- **Does:** Sting (1d6+3), Drift (block). Only appears when a Man o' War splits.
- **Silhouette and what it must communicate:** Half of the Man o' War: one eye, a flat cut side with the stitch showing, tentacles on one side only. Two of them should look like one broken creature.

```
half of a man o' war, a bell float with one flat cut side showing a stitched seam, one eye, tentacles hanging from one side only, small and lopsided, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [MAN-O-WAR] --ow 120
```

**If the result is wrong:**
- Looks like a full jellyfish: "cut vertically in half, flat side facing right".
- Wrong colour: use omni reference at --ow 150.
- Too small to read: "larger eye".

### 23. Sea Urchin

- **Class and stats:** creature, 45 HP; game scale size 1, shadow 1
- **Does:** Bristle (stacks Barbs that hit back), Spine Jab (2d4+5). Ordered.
- **Silhouette and what it must communicate:** A round ball with uneven spines of different lengths, some brass-tipped, grumpy face low. Reads 'hurts to hit'. Different from the Pufferfish: longer, thinner spines, sits on the ground.

```
a round magenta sea urchin with long thin spines of uneven length radiating all around, a grumpy face at the bottom front, a tiny pirate hook-hand holding a spine, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Looks like Pufferfish: "much longer thin spines, a flat bottom, no fins".
- Too many spines: "about twenty spines".
- Colour too saturated: "dusty plum".

### 24. Ink Eater

- **Class and stats:** creature, 42 HP; game scale size 1, shadow 1
- **Does:** Tentacle Whip (2d4+4), Draw In (block for every ink you hold when it acts).
- **Silhouette and what it must communicate:** A bloated squid or octopus body, ink-pot navy, beak open with ink dripping from it, two thick tentacles. Reads 'drinks your ink'. Ink pot navy (#2A2E4C) is the body colour.

```
a bloated octopus in ink-pot navy with ink dripping from an open beak, two thick tentacles holding an empty inkwell, a tiny quill stuck in its head like a feather, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Looks like the Baby Kraken: "squat, wide body, beak, navy, inkwell".
- Ink blobs unreadable: "flat navy drips only".
- Too dark: "dusty navy with paper-cream highlights".

### 25. Kelp Tangler

- **Class and stats:** creature, 42 HP; game scale size 1.05, shadow 1
- **Does:** Kelp Snare (puts 2 Seaweed in your bag), Slap (1d6+4).
- **Silhouette and what it must communicate:** A walking heap of kelp, a face in the middle, long fronds trailing like arms, a loose vine in one hand. Reads 'tangles your bag'.

```
a walking heap of green kelp with a grumpy face in the middle, two long fronds as arms, one holding a loose rope-like vine, a tiny shell for a hat, rounded forms, a sea plant creature with a pirate accessory, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Looks like a bush: "dripping kelp, flat leaf shapes, sea".
- Too tall: "short wide mound".
- Frond detail too busy: "five fat fronds".

### 26. Albatross

- **Class and stats:** creature, 48 HP (usually a pair); game scale size 1.1, shadow 0.9
- **Does:** Dive (2d4+3), Ride the Wind (block). Aloft passive: half damage from each hit, three hits bring it down.
- **Silhouette and what it must communicate:** A big pale albatross with wings spread wide upward, one eye heavy-lidded, a tricorn on its head. Wide wings = 'hard to hit'. Three long wing feathers on each wing as a visual count for the three hits.

```
a big white albatross with wings spread wide and raised upward, three long dark feathers at each wing tip, heavy-lidded eyes, a small tricorn hat, rounded forms, a sea bird with a pirate accessory, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Wings folded: "wings spread wide, filling the frame".
- Too realistic: "cartoon bird, simple white shapes".
- Too tall: "fat round body".


## Batch E: Act 2 dead and the summon-only helper (3)

The dead and the box. Drowned Sailor can use `--oref [RUFFIAN-GOLDEN]` (it is a Ruffian after a bad night). Fog Wraith is a flat pale lavender ghost, same ghost language as the Phantom Quartermaster (opaque, no glow). The **Strongbox** is the summon-only helper that holds your die. Make it last, small, and read as 'something is trapped in there'.

### 27. Drowned Sailor

- **Class and stats:** regular, 39 HP; game scale size 1, shadow 1
- **Does:** Waterlogged Swing (2d3+6), Sink Down (block), Rise Again (heals itself once when low). Also summoned by the Admiral.
- **Silhouette and what it must communicate:** A slumped, soggy sailor in a striped shirt, seaweed over the shoulders, barnacles on the hat, dripping. Reads 'zombie that gets back up'.

```
a slumped waterlogged sailor in a torn striped shirt, sea-green skin, seaweed draped over the shoulders, barnacles on a droopy hat, a dripping rusty cutlass, tired heavy-lidded eyes, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 60
```

**If the result is wrong:**
- Too horror: "cartoon comic zombie, no gore".
- Looks like the Ruffian: "sea-green skin, bigger droopy hat".
- No drip: "three flat blue drops falling".

### 28. Fog Wraith

- **Class and stats:** creature, 30 HP; game scale size 1, shadow 1
- **Does:** Thicken the Fog (drains 4 ink), Chill Touch (2d4+5), Fade (block). Eats ink.
- **Silhouette and what it must communicate:** A flat pale lavender ghost with a wisp tail, hood, long cold arms reaching forward. No legs. Reads 'fog'.

```
a flat pale lavender ghost sailor with a hood and a wisp tail instead of legs, two long cold arms reaching forward, a swirl of fog curling around the tail, heavy-lidded sad eyes, a spooky cartoon wraith, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Glows or transparent: "opaque flat lavender, solid fill".
- Looks like the Phantom Quartermaster: "no book, no hat, just a hood and long arms".
- Fog is gradient: "flat cream swirl with outline".

### 29. Strongbox

- **Class and stats:** creature, 27 HP (summoned by the Phantom Quartermaster); game scale size 0.9, shadow 0.8
- **Does:** Locked (does nothing). Holds one of your dice; break it to get the die back.
- **Silhouette and what it must communicate:** A small ironbound chest with a big padlock and a chain, lid slightly ajar with a die face peeking out. A keyhole eye. Reads 'your die is trapped in here'.

```
a small ironbound wooden treasure chest with a big brass padlock and a chain wrapped around it, the lid slightly ajar with a six-sided die pip face peeking out, one keyhole eye, rounded forms, a chest with a pirate accessory, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- No die visible: "one white die with pips sticking out of the gap".
- Looks like a mimic: "no teeth, no tongue".
- Too ornate: "plain planks, two iron bands".


## Batch F: the Act 1 crew kit (7)

The Pirate Ruffian (batch A) is the base for the crew: use `--oref [RUFFIAN-GOLDEN] --ow 90` on all of them. Heads, hats and props change; the build stays. If the omni reference drifts, edit the approved Ruffian in ChatGPT or Gemini instead. Order: Deckhand, Thug, Brawler (a larger, bare-fisted build: raise --ow to 40 for the elite Bosun), Bill, Peg-leg, Corsair Gunner, **The Bosun** (elite, 1536 high, last).

### 30. Deckhand

- **Class and stats:** regular, 23 HP; game scale size 1, shadow 1
- **Does:** Slash (1d6+3), Duck (block).
- **Silhouette and what it must communicate:** Sleeves rolled up, a bucket-and-mop in one hand and a cutlass in the other. The mop says 'the lowest rank on the ship'.

```
a young pirate deckhand with rolled-up sleeves and a flat cap, holding a wooden mop in one hand and a cutlass in the other, a bucket at his feet, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

**If the result is wrong:**
- Looks identical to the Ruffian: "flat cap, bare feet, mop as tall as him".
- Mop dominates: "short mop".
- Bucket missing: remove it from the prompt.

### 31. Thug

- **Class and stats:** regular, 28 HP; game scale size 1, shadow 1
- **Does:** Heavy Swing (2d4+5), Mock (debuff), Parry (block).
- **Silhouette and what it must communicate:** A broad brute with a studded club, a smirk, and a scar. Wider than the Ruffian. The sneer says 'Mock'.

```
a broad-shouldered pirate thug with a studded wooden club over one shoulder, a scar across the cheek, a sneering smirk, a tight sleeveless vest, an earring, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

**If the result is wrong:**
- Not wide enough: "twice as broad as the Ruffian".
- Club looks realistic: "chunky club with three brass studs".
- No sneer: "one corner of the mouth raised, sneering".

### 32. Brawler

- **Class and stats:** regular, 26 HP; game scale size 1.05, shadow 1
- **Does:** Haymaker (1d6+4), Guard (block). Grudge passive: Block dice make it stronger, once a turn.
- **Silhouette and what it must communicate:** Bare fists wrapped in bandages, boxing stance, a black eye. No weapon: the fists are the prop. Skin tone is slightly warmer than the other pirates.

```
a stocky bare-fisted pirate brawler in a boxing stance, bandaged knuckles on both fists, a black eye, a bare chest with suspenders and a bandana, warm peach skin, a grin, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

**If the result is wrong:**
- Has a weapon: "no weapon, only fists".
- Too muscular: "stocky, belly, short arms".
- Looks like the Thug: "bare fists, bandana, no club".

### 33. Bill

- **Class and stats:** regular, 16 HP; game scale size 1, shadow 1
- **Does:** Heavy Swing (2d3+2), Sharpen Cutlass (permanent Might), Parry (block). Heartache passive with Elizabeak.
- **Silhouette and what it must communicate:** A lovesick pirate: a whetstone in one hand and a cutlass in the other, a blue scarf that matches Elizabeak's bow, and a heart tattoo. Soft eyes. Reads 'one half of a pair'.

```
a pirate named Bill sharpening a cutlass on a whetstone, a blue scarf at the neck and a small heart tattoo on the forearm, soft sad heavy-lidded eyes, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

**If the result is wrong:**
- Not paired-looking: "matching blue ribbon and a small heart".
- Looks angry: "soft sad eyes, drooping brows".
- Looks like the Ruffian: "different hat, no bandana, sailor cap".

### 34. Peg-leg

- **Class and stats:** regular, 14 HP; game scale size 1, shadow 1
- **Does:** Stretching, Removing Leg (no damage), Throwing Leg (2d4+14), Escaping (flees). A big hit on a clock.
- **Silhouette and what it must communicate:** A lopsided pirate hopping on one leg with his own wooden leg raised over his head to throw. The raised leg is the telegraph. One leg only.

```
a lopsided pirate balancing on one leg, holding his own detached wooden peg leg raised high over his head ready to throw, one trouser leg empty, a scruffy beard, a bandana, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

**If the result is wrong:**
- Two legs: "one leg only, the other trouser leg empty".
- Peg leg not clear: "large wooden peg leg raised in the air".
- Falls over: "balanced, upright, one foot flat".

### 35. Corsair Gunner

- **Class and stats:** regular, 28 HP; game scale size 1, shadow 1
- **Does:** Take Aim (block), Volley Fire (3d4+6), Reload (no action). A three-turn cycle.
- **Silhouette and what it must communicate:** One eye squinting down the barrel of a long blunderbuss, a powder horn at the belt, a feathered hat. The long gun makes the silhouette lean. Reads 'aims, fires, reloads'.

```
a corsair gunner with one eye squinting down the barrel of a long blunderbuss, a powder horn hanging from the belt, a feathered tricorn, an eyepatch over the other eye, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 90
```

**If the result is wrong:**
- Gun too short: "long blunderbuss, longer than his body".
- Eyepatch hides the aim: "eyepatch on the left, squinting right eye".
- Looks like the Captain: "plain hat, no coat".

### 36. The Bosun

- **Class and stats:** elite, 66 HP (elite); game scale size 1.15, shadow 1.2; sprite 1536 high
- **Does:** Bellow (+2 permanent Might), Belaying Pin (2d6+4), Lash (3d4+2), Brace (block). Grudge passive: every Block die you play makes him hit harder.
- **Silhouette and what it must communicate:** A big red-faced bosun, mouth wide open bellowing, a belaying pin in one fist and a coiled rope lash in the other, a bosun's whistle on a chain. The open mouth is the oversized feature. Warm skin tone.

```
a big red-faced bosun, larger, an oversized wide-open bellowing mouth as the one oversized feature, a belaying pin in one fist and a coiled rope lash in the other, a bosun's whistle on a chain around his neck, a peaked cap, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [RUFFIAN-GOLDEN] --ow 25
```

**If the result is wrong:**
- Not bigger than the Thug: "half again as big, broad chest".
- Mouth too small: "mouth as wide as his face".
- Rope too thin: "thick coiled rope lash".


## Batch G: Act 1 creatures, the Giant Conch and the Barnacle Titan (6)

The rest of Act 1: three small creatures (Seagull, Elizabeak, Barrel o' Fish, Driftnet Fish), then the two big ones. Seagull and Elizabeak share a seagull body: base the Elizabeak on the approved Seagull with `--oref [SEAGULL] --ow 90`. The **Giant Conch** (elite) and **Barnacle Titan** (boss) are 1536 high; the Titan is the biggest piece in the game so far, so generate it last and give it room. `--p m7525836703105431461` is the golden set.

### 37. Seagull

- **Class and stats:** creature, 6 HP; game scale size 1, shadow 0.5
- **Does:** Peck (2d2-1), Evade (block). A pack enemy.
- **Silhouette and what it must communicate:** A small round gull, beak open, wings half spread. Repeats three times in a fight, so keep the shape simple.

```
a small round white seagull with wings half spread and its beak wide open, a stolen biscuit in its beak, a tiny sailor collar, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Looks like the Parrot: "white and grey, yellow beak, long thin legs".
- Too detailed: "flat white shapes, two grey wing tips".
- Not pack-readable: "simple silhouette".

### 38. Elizabeak

- **Class and stats:** creature, 12 HP; game scale size 1, shadow 1
- **Does:** Flutter (-1 Might on you), Flap (block and attack), Rest (heals at half health). Heartache passive with Bill.
- **Silhouette and what it must communicate:** A plump seabird with long eyelashes and a blue bow that matches Bill's scarf, wings held up like a fan. Reads 'the other half of the pair'.

```
a plump white seabird with long eyelashes and a blue bow on its head, wings held up like a fan, a small heart-shaped locket, soft sad heavy-lidded eyes, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [SEAGULL] --ow 90
```

**If the result is wrong:**
- Not matching Bill: "blue bow, same blue as Bill's scarf".
- Too cute: "silly-serious expression, heavy lids".
- Looks like the Seagull: "plumper, bow, lashes".

### 39. Barrel o' Fish

- **Class and stats:** creature, 12 HP; game scale size 1, shadow 1
- **Does:** Rot (debuff), Feeding Frenzy (heals an ally), Snap (2d2). Support enemy.
- **Silhouette and what it must communicate:** An open wooden barrel crammed with fish tails and one big toothy fish face snapping out of the top. Reads 'bad smell, feeds friends'.

```
an open wooden barrel crammed with fish, fish tails sticking out of the top, one big toothy fish face snapping out of the opening, a green smell cloud rising, rounded forms, a barrel with a pirate accessory, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Barrel plain: "fish tails sticking out of the top".
- Smell cloud glows: "flat pale green swirl with outline".
- Face too small: "large fish face with teeth".

### 40. Driftnet Fish

- **Class and stats:** creature, 14 HP; game scale size 1, shadow 1
- **Does:** Shiny Scales (stronger when hit), Snap (1d2+3), Overwhelm (drains ink). A pack enemy.
- **Silhouette and what it must communicate:** A silver fish tangled in a torn net, scales shining. The torn net is the oversized feature. Reads 'hitting it makes it stronger'. Keep the silver in the steel (#8C939B) range.

```
a silver fish with shiny scales tangled in a torn fishing net, the net draped over one fin, a glint on a few scales, wide staring eyes, rounded forms, a fish with a pirate accessory, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Net dominates: "net small, only over one fin".
- Fish too realistic: "cartoon fish, simple scales as five rows of arcs".
- Silver too bright: "dusty steel grey".

### 41. Giant Conch

- **Class and stats:** elite, 55 HP (elite); game scale size 1, shadow 1.25; sprite 1536 high
- **Does:** Siren Hum (drains ink), Shell Slam (3d4+3), Echo (copies your last action), Retreat Inward (block). Conch layers passive: three shell layers that each break at 8/10/12 damage, then it is stunned.
- **Silhouette and what it must communicate:** A huge spiral conch shell on a pair of stubby legs with a grumpy face in the opening and three stacked shell plates that look like layers. Open mouth for Siren Hum.

```
a giant spiral conch shell on stubby legs, larger, three stacked shell plates on the spiral as the one oversized feature, a grumpy face in the shell opening with an open mouth, brass trim, menacing but comic, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Layers not readable: "three clearly separate stacked plates".
- Looks like the Turtle: "spiral cone shape, pointed, pale".
- Face missing: "large grumpy face in the opening".

### 42. Barnacle Titan

- **Class and stats:** boss, 125 HP (boss); game scale size 1, shadow 1.5; sprite 1536 high (largest figure in Act 1)
- **Does:** Crushing Slam (2d6+6), Harden Shell (block 6), Barnacle Bind (debuff).
- **Silhouette and what it must communicate:** A hulking sea giant of rock and barnacles, one gigantic fist raised to slam, a heavy shell-like back, small head. The fist is the signature weapon; the barnacle crust is the Bind.

```
a hulking sea giant made of rock and barnacles, very large fills the frame, a small head with heavy-lidded eyes between huge shoulders, one gigantic barnacle-crusted fist raised to slam as the one signature weapon, a shell-like back, moss on the shoulders, full body, three-quarter view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), heavy broad build, small head, huge shoulders, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If the result is wrong:**
- Fist too small: "fist as big as his head".
- Looks like a golem: "barnacles clustered on shoulders and fist, shell back".
- Not filling the frame: "fills the frame from top to bottom".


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
