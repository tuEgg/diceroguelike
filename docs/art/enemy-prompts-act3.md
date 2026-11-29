# Act 3 enemy art: Midjourney prompt batches

> **Style code (2026-11-29):** every prompt carries `--p m7525836703105431461`, the Midjourney moodboard built from the five cleaned anchors (Ruffian, Parrot, Baby Kraken, Turtle, Pufferfish; flattened on pure white). It replaces the old `--sref` golden set and icon sheet. Keep the moodboard to those five. Characters go in the **Omni Reference** slot (Midjourney V7), not in the prompt text.


Written 2026-11-28 for the v0.4 enemy pass. Follows `docs/art/enemy-pipeline.md` (workflow per batch, prompt template, always a plain white background, 4 variants per run, pick one, cleanup in Photoshop) and checks against `docs/art/style-bible.md`. Names, scales and moves are the ones in `scripts/scActThree`, `scActThreeB` and `scActThreeBoss`. Nothing here changes code.

## How to use this file

1. Fill the placeholders once: `[PICKED_..._URL]` = the picked image of that enemy, put in the **Omni Reference** slot (weight slider = `--ow`). The style is already in every prompt (`--p m7525836703105431461`).
2. Paste the prompt as written. Pick one of the four, then upscale. Work one batch at a time, in the order given.
3. `--oref [URL]` placeholders appear only where one character recurs (the King's phases, flock, tentacles, Cannon Crew, Ghoul and Shard). Fill them with the picked image from the first prompt of that family. `--ow` sets how closely to copy it: 100 is a near copy, lower lets the pose change.
4. Every prompt is self-contained: the full style string is repeated, so any one can be rerun alone.

## Act 3 direction

Darker and stranger than Acts 1 and 2 (the map's edge, drowned things, wrong stars, the deep, the Pirate King's pact), but still the same game: the same ink line, flat colour and one shadow. The darkness comes from shape and mood (hollow eyes, wrong proportions, bent silhouettes, unsettling-serious faces), not from darker rendering. Keep the pipeline palette. Each enemy may add up to two accent colours from the pigment family (dusk teal, ink navy, ember orange-red, bruise purple, brine green), muted to the saturation of attack red. The enemy tints in code are brighter than this on purpose (they tint UI); do not copy them literally. Ghosts and mist are pale blue-grey and paper-light, never a white fill, so they survive on the white background and on both cards.

Fire is flat red-orange shapes with an ink outline, never a glow. Water and mist are flat shapes with ink contours.

## Scale chart (the `enemy_look` size value)

Draw the figure to fill the frame the same way in every image (touching nearly top and bottom) and let the game scale do the rest: the size relative to the others lives in the code, not in the art. Use this chart when you place cutouts side by side to check proportions. The exception is the ships, which are wide: see the ship note in batch 3.

| Size | Enemies |
|---|---|
| 1.6 | Pirate King (all three phases) |
| 1.5 | Grey Galleon |
| 1.3 | The Warden of the Volcano, Anchor Golem, Brittle Idol |
| 1.25 | The Drowned Knight, Thing in the Net, Sea's Judge |
| 1.2 | Calypso |
| 1.15 | Shipwreck Ghoul, Fire Ship, Deep Angler |
| 1.1 | Lava Crab, Marine, Tide Witch |
| 1.05 | Mist Wight |
| 1.0 | Cannoneer, Reaper's Crow, Siren |
| 0.9 | Kraken Tentacle |
| 0.85 | Magma Imp, Powder Boy, Pirate Strongbox |
| 0.8 | Storm Petrel, Ghoul Shard |

## Batch order

| Batch | Contents | Locks |
|---|---|---|
| 1 | Marine, Pirate King (Captain, Pact, Damned), Pirate Strongbox, The Warden of the Volcano, The Drowned Knight, Calypso, Siren, Tide Witch (10 images) | Marine is the Act 3 human anchor; the Captain is the elite and boss anchor |
| 2 | Storm Petrel, Lava Crab, Magma Imp, Kraken Tentacle, Reaper's Crow, Anchor Golem, Deep Angler, Shipwreck Ghoul, Ghoul Shard, Thing in the Net (10 images) | Lava Crab is the creature anchor |
| 3 | Grey Galleon, Fire Ship, Mist Wight, Brittle Idol, Sea's Judge, Cannoneer, Powder Boy (7 images) | Mist Wight is the ghost anchor |

The elites and boss go first, as `docs/design/enemies-act2-3.md` says for the art order: they set the mood for the act, and the regulars are checked against them.

---

# Batch 1: the crew, the elites and the Pirate King

Run the Marine first and lock the best one: it is a plain human in the new style, and the Siren and Tide Witch are checked against it for line weight. Then the King's Captain (lock it as the elite and boss anchor). Run the Pact and the Damned with `--oref` on the Captain so the figure stays recognisable. Run the Strongbox, then the three elites, then the Siren and the Tide Witch. Elites and the boss are drawn at 1536 high: upscale the pick and check the outline is still about 3% of the height.

### Marine

- **Game scale:** `enemy_look` size 1.1
- **In the code:** 44 HP. Rifle Butt (2d6+6, last), Shield Wall (block), Stand Firm (+2 Balance, first turn). Heavy hits, heavy block.
- **Silhouette and what it must say:** Square, upright, planted: a wide shield-and-rifle block shape, the Pirate King's soldier. Must read as the sturdy heavy hitter, a wall, not a swashbuckler.

```
a Marine, the Pirate King's soldier, a pirate in a heavy dark navy coat with a brass-buttoned breastplate and a plumed tricorn, a big round tower shield in one hand and a rifle held butt-first in the other, planted wide-legged, grim silly-serious expression, ink navy and attack red accents, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Too slim or flamboyant: add 'stocky, wide shoulders, short legs, square silhouette'. Rifle lost in the outline: 'rifle held across the body, butt forward'. Looks like an Act 1 pirate: add 'matching uniform, helmet-like hat, no bandana, no beard'.

### Pirate King, phase 1: the Captain

- **Game scale:** `enemy_look` size 1.6
- **In the code:** 90 HP bar. Impound (summons the Strongbox, takes your biggest die), Royal Cutlass, Broadside, Hold Fast (block), Black Spot (Mock). Boss.
- **Silhouette and what it must say:** Imposing and complete: the grandest pirate captain you can draw, huge hat and coat, a heavy cutlass raised. This is the baseline figure the next two phases change. Must read as a proud, solid, expensive enemy, a man in command (not yet monstrous).

```
the Pirate King, a towering pirate captain in a long brass-trimmed crimson coat with huge cuffs and epaulettes, a giant black tricorn with a gold skull badge, a heavy royal cutlass raised in one fist and a brass key on a chain at his belt, thick beard braided with brass rings, confident heavy-lidded sneer, ink navy and attack red accents, very large, fills the frame, one signature weapon, full body, three-quarter view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Too cartoonishly jolly: 'cold, bored, regal stare'. Cutlass too small: 'oversized cutlass, blade taller than his head'. Hat blends into the body in silhouette: 'tricorn with a wide brim, clear gap between hat and shoulders'. Looks like the Act 1 Pirate Captain: 'older, heavier, more ornate, a king not a captain'. Keep this one clean: nothing supernatural yet.

### Pirate King, phase 2: the Pact

- **Game scale:** `enemy_look` size 1.6
- **In the code:** 80 HP bar. Rising Fog and Pact-bound Blade (fog turns), Rotten Offering (Seaweed in your bag), Drowning Hex (Rot); summons a Marine. Boss.
- **Silhouette and what it must say:** The same King, now bargained with the sea: same hat, coat and stance, but seaweed, barnacles and fog have started to take him, and his eyes are wrong. Must read as the same man gone strange: the Captain's silhouette plus drifting seaweed and a fog skirt.

```
the same Pirate King, now bound by a sea pact, towering pirate captain in the same long crimson coat and black tricorn gone sodden and green-grey, strands of seaweed hanging from the hat brim and cuffs, barnacles on one shoulder and one arm, pale sea fog curling around his legs as flat rounded cloud shapes with ink outlines, a barnacle-crusted blade dripping brine in one fist, hollow pale eyes, a chain of kelp tied to his wrist, very large, fills the frame, one signature weapon, ink navy and brine green accents, full body, three-quarter view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [PICKED_PHASE_1_URL] --ow 105
```

**If it is wrong:** Not recognisably the same man: raise to --ow 150 and add 'same coat and same hat shape as the reference'. Too much creature: 'still a man, only a little seaweed, barnacles only on one arm'. Fog reads as glow or smoke: 'fog as flat rounded cloud shapes with an ink outline, one flat shadow'. Too pale: 'keep the crimson coat visible'.

### Pirate King, phase 3: the Damned

- **Game scale:** `enemy_look` size 1.6
- **In the code:** 80 HP bar, loses at most 30 health a turn (Ironbound). Damned Broadside, Cursed Cutlass, Iron Will (block), Chains of the Pact (Bind), Final Insult (Mock); summons two Marines. Boss.
- **Silhouette and what it must say:** The final form: the same King, rotted and chained in his own pact: skeletal, a crown sunk into the skull, the coat in rags, iron shackles and heavy chains over the whole body. Must read as the hardest to hurt (a plated, chained, heavy silhouette) and the angriest. Biggest, darkest, most broken, still the same hat and coat shape.

```
the same Pirate King at the end, the Damned, a huge skeletal pirate lord in the tattered remains of his crimson coat and black tricorn, a rusted iron crown fused into the skull beneath the hat, eye sockets drawn as flat dark holes, heavy iron shackles and long chains wrapped around his arms and ribcage, barnacles and kelp crusted across the shoulders, a huge cursed cutlass with a chipped blade, ink navy and bruise purple accents, very large, fills the frame, one signature weapon, full body, three-quarter view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [PICKED_PHASE_1_URL] --ow 90
```

**If it is wrong:** Reads as a generic skeleton pirate: 'still has his huge beard, hat and the rags of the same crimson coat, wide heavy frame'. Not heavy enough: 'iron plate shoulders, thick chains, planted wide'. Eyes glow: 'eye sockets as flat dark holes, no glow'. Not the same man: --ow 150 with the Captain as the reference.

### Pirate Strongbox

- **Game scale:** `enemy_look` size 0.85
- **In the code:** 30 HP. Holds your die ('Holding your die'). Summoned by the King's Impound; break it to get the die back.
- **Silhouette and what it must say:** A squat chest, locked and angry-looking, one die visibly caged in it. Must read as a thing to smash, a container, not a creature, and as the King's (his gold skull badge on it).

```
a heavy iron-bound pirate strongbox with a giant padlock and brass corners, a little gold skull badge on the front, the lid cracked open just enough to show a single imprisoned die behind iron bars inside, stubby chain-wrapped feet, two small hollow eyes above the padlock, slightly menacing, brass and ink navy accents, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Looks like a friendly treasure chest: 'scowling, padlock like a clenched jaw, no smile'. Die unreadable: 'the caged die a clear cream cube with dark pips, bigger than a real die'. Too cute: 'no legs, sitting heavy on the ground with chains round it'.

### The Warden of the Volcano

- **Game scale:** `enemy_look` size 1.3
- **In the code:** 150 HP, elite. Cinder Spit (Embers into your bag), Magma Fist, Basalt Shell (block), Eruption; gains 1 Might each turn (Smoulder).
- **Silhouette and what it must say:** A hulking dark basalt jailer with a molten crack down the chest and a heavy keyring and chain. Must read as the hot, slow, getting-stronger one: an oversized fist and a furnace chest. Wider than tall.

```
the Warden of the Volcano, a huge hulking jailer made of dark basalt rock with flat ember-red cracks across the chest and arms, a furnace grate open in his belly showing flat orange coals, a massive oversized fist raised, a ring of giant iron keys and a chain at his belt, a small iron jailer's cap on a broad head, heavy-lidded furious eyes, ink navy and ember red accents, larger, one oversized feature, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), heavy broad build, small head, huge shoulders, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Looks like a rock golem only: 'jailer's cap, keys and a chain, a prison warden'. Glowing lava: 'lava as flat red-orange crack shapes with ink outline, no glow'. Fist too small: 'one fist twice the size of his head'. Too tall and thin: 'wide, low, bull-necked, short legs'.

### The Drowned Knight

- **Game scale:** `enemy_look` size 1.25
- **In the code:** 140 HP, elite. Ghostly every other turn (Mournful Wail, Cold Grasp: each die you play deals 1), solid on Scythe and Drowned Anchor (Phasing).
- **Silhouette and what it must say:** A drowned armoured knight carrying a scythe in one hand and a ship's anchor in the other. Must read as half-there: a pale, cold look, rusted plate with water streaming from it; the two weapons say it swings hard when solid.

```
the Drowned Knight, a tall armoured knight in rusted, barnacle-crusted plate armour with a crown of kelp, water pouring from the visor and joints as flat blue shapes, a long scythe in one hand and a huge barnacled ship's anchor on a chain in the other, pale blue-grey cloak in tatters, hollow dark eye slits, solemn heavy-lidded stare, ink navy and block blue accents, larger, one oversized feature, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Too clean, not drowned: 'barnacles, kelp, rust patches, dripping'. See-through ghost look: 'solid flat colours, only the cloak ragged, not transparent'. Weapons confused: 'scythe in the right hand and anchor in the left, both clearly visible'. Too comic: 'long, gaunt, tall, solemn'.

### Calypso

- **Game scale:** `enemy_look` size 1.2
- **In the code:** 135 HP, elite. Bargain, Tidal Lash, Curse of Rot, Siphon Tide (heal), Calypso's Wrath, Weed Chains (Bind), Mocking Laughter (Mock).
- **Silhouette and what it must say:** A sea witch queen with kelp hair and a long skirt of tide, one hand out offering a deal (an open palm with a pearl), the other trailing a tide-lash. Must read as the seductive deal-maker: a graceful curve against the Warden's blocky mass.

```
Calypso, a tall sea goddess with long dark teal kelp hair rising like flat ink-outlined waves, a gown of layered waves and fishing net, shell and pearl jewellery, one hand held out palm up holding a plain round pearl in offering, the other hand trailing a whip of seaweed, a sly knowing half-smile with heavy-lidded eyes, brine green and ink navy accents, larger, one oversized feature, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Too pretty or a generic mermaid: 'a witch queen, severe, sharp cheeks'. Offered pearl lost: 'the pearl large on the open palm, held out to the viewer'. Hair too busy: 'hair as four or five thick curling shapes'. Fish tail instead of skirt: 'standing on two legs under a long skirt of waves'.

### Siren

- **Game scale:** `enemy_look` size 1.0
- **In the code:** 42 HP. Siren Song (drains ink, first), Echo (mimics, last); heals 2 for each max roll (Charmed). Ordered moves.
- **Silhouette and what it must say:** A slender, singing, bird-legged creature with an open mouth, the shape of a note. Must read as the lure, not a brute: small, delicate, a little wrong (too-wide mouth, too many teeth).

```
a siren, a thin pale sea-green woman-bird creature with long feathered wing-arms and clawed bird legs perched on a rock, long dark hair covering one eye, a wide open mouth mid-song with too many small teeth, a few small flat ink-outlined musical notes drifting from the mouth, shell earrings, hungry heavy-lidded eyes, teal and brass accents, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Too human and pretty: 'a bird-woman with a long neck, the face uncanny'. Notes become glow: 'flat dark notes with an ink outline'. Looks like a harpy brute: 'slender, small, light'. Mouth closed: 'mouth wide open singing, shown from the side'.

### Tide Witch

- **Game scale:** `enemy_look` size 1.1
- **In the code:** 54 HP. Ordered: Ward (block), Curse of Rot, Tide Strike; shows its next two moves (Tide).
- **Silhouette and what it must say:** A robed witch with a driftwood staff and three hanging charms (one per move). Must read as the reader of patterns: three clear bits (a shield-like robe fold, a curse charm, a striking hand) in a vertical ladder.

```
a tide witch, an old pirate witch in a deep blue hooded cloak patched with sailcloth, a tall driftwood staff topped with a brass tide dial, three small charms of a shell, a skull and a wave hanging on strings from her belt, wild grey hair braided with fishing line, a hooked nose, one hand raised with a flat wave of water over the palm, knowing heavy-lidded eyes, block blue and ink navy accents, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Looks like a generic wizard: 'sailcloth cloak, barnacle-studded staff, fishing-line hair'. Three charms unreadable: 'three large charms hanging down in a clear column'. Too jolly: 'dour, unsmiling, slightly sinister'.

---

# Batch 2: beasts, fire and the deep

Lock the Lava Crab first: it is the clearest "creature in this act" test (chunky, shelled, flat red cracks). Then the Storm Petrel (one base, then its four `--oref` variations), the Kraken Tentacle (one base, then three), the Ghoul and its Shard (the Shard is the same face, smaller and broken), then the rest. Creatures stand on a flat ellipse shadow.

### Storm Petrel

- **Game scale:** `enemy_look` size 0.8
- **In the code:** 24 HP, flock of four. Peck, Dive, Wheel (block); the last one left gains 2 Might (Flock).
- **Silhouette and what it must say:** A tiny round storm bird with a stormy look; four side by side must read as a flock, each a bit different. Smallest enemy in the act: keep it simple, one clear shape.

```
a storm petrel, a small round dark grey-blue seabird with slate feathers and a hooked beak, tiny sharp wings half spread, a flat spiky tuft of feathers like a storm cloud on its head, a small brass ring on one leg, standing on one leg on a wet rock, fierce heavy-lidded eyes, block blue and ink navy accents, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [PICKED_PETREL_URL] --ow 120
```

**If it is wrong:** Looks like a seagull: 'dark, round, tubby, short stubby wings, stormy colours'. Too cute: 'narrowed angry eyes, hooked beak'. For the four birds, reuse the pick with --oref and these changes: (1) 'wings spread, mid-dive, beak forward', (2) 'wings folded, hunched, rain drops on the back', (3) 'one wing raised as a shield, head tucked', (4) the last one alone: 'puffed up, an angrier face, a torn feather'. Keep body size identical across the four.

### Lava Crab

- **Game scale:** `enemy_look` size 1.1
- **In the code:** 60 HP. Pincer, Harden (block), Scald (Rot); gains 6 Block the first time it is hit each turn (Clam).
- **Silhouette and what it must say:** A broad crab with a shell of rock and a lava crack, heavy claws. Must read as armoured and hot: a wide dome shell you can't get through the first time. Wide, low silhouette.

```
a lava crab, a big chunky crab with a domed shell of dark volcanic rock with flat ember-red cracks, two oversized pincers raised, steam coming off in flat ink-outlined puffs, little coal-like eyes on stalks under heavy lids, jagged rock plates on the legs, a tiny brass pirate hat clamped on the shell, ink navy and ember red accents, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Glowing lava: 'lava cracks as flat red-orange shapes, no glow, no gradient'. Looks like a normal crab: 'stone shell, jagged plates, dark rock colour'. Not wide enough: 'very wide and low, claws spread'. Hat too big: 'hat very small, clamped on top'. As the creature anchor, check the ink line against the golden set.

### Magma Imp

- **Game scale:** `enemy_look` size 0.85
- **In the code:** 36 HP. Scorch, Singe (Rot), Flare; gains 1 Might every turn (Stoke).
- **Silhouette and what it must say:** A small angry, spiky ember imp with a flame crest and a hot temper. Must read as the clock: small but getting worse, hunched forward, fists clenched. Sharp, triangular silhouette.

```
a magma imp, a small hunched demon of dark red rock with a big head and tiny body, a flat spiky crest of flame shapes as hair, curled little horns, sharp teeth in a furious grin, clenched fists with tiny flames drawn as flat ink-outlined flame shapes, a scorched pirate bandana tied round the head, heavy-lidded furious eyes, ember red and ink navy accents, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Flame as glow: 'flames as flat orange-red shapes with ink outline'. Cliche devil: 'sullen, hunched, scorch marks, a bandana'. Looks like a mini Warden: 'small and thin, much smaller than a Warden'. Too round: 'spiky silhouette, horns and flame crest, thin limbs'.

### Kraken Tentacle

- **Game scale:** `enemy_look` size 0.9
- **In the code:** 40 HP, pack of three. Lash, Coil (Bind a slot), Thrash.
- **Silhouette and what it must say:** A single big tentacle rising from the water, tip curled, suckers showing. Three side by side must read as three arms of one thing, each its own pose. Tall, curved silhouette.

```
a kraken tentacle, one thick purple sea tentacle rising up from a small flat splash and curling at the tip like a question mark, big round suckers along the inside, a barnacled ring and a rusted ship's chain wrapped around it, a single heavy-lidded eye on the tip, ink navy and bruise purple accents, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [PICKED_TENTACLE_URL] --ow 120
```

**If it is wrong:** Reads as a plain octopus arm: 'one big eye on the tip, barnacles and a chain'. Three poses, reuse with --oref: (1) 'tip raised high, curled to strike', (2) 'coiled in a loose spiral around a broken mast stub, tip pointing at the viewer', (3) 'lashing sideways low, tip whipping'. Keep colour and thickness identical so the three read as a set.

### Reaper's Crow

- **Game scale:** `enemy_look` size 1.0
- **In the code:** 38 HP. Rend, Carrion Dive, Wing Cover; heals 2 each time it loses health, on its turn (Carrion).
- **Silhouette and what it must say:** A big hunched crow with a ragged feather cloak like a reaper's hood. Must read as a scavenger that feeds on pain: a hooked, forward-leaning body.

```
a reaper's crow, a large hunched black-and-bruise-purple crow with ragged feathers like a tattered hood and cloak, a long hooked beak, a small scythe-shaped bone hung from a cord at its neck, a scrap of torn red cloth caught in one claw, sharp talons, hollow heavy-lidded eyes, bruise purple and ink navy accents, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Looks like a plain crow: 'hooded feather cloak, bone charm, one clawed foot raised'. Too cute: 'gaunt, narrow shoulders, long beak'. Lost in the dark colour on the slate card: 'a paper-light feather edge, pale beak and talons'.

### Anchor Golem

- **Game scale:** `enemy_look` size 1.3
- **In the code:** 70 HP. Drop Anchor, Rust Over (block), Chain Sweep (block and attack); keeps its block between turns and grows Barnacle Spines each turn (Anchor Hull).
- **Silhouette and what it must say:** A big blocky golem built from ship anchors and chain, barnacles growing spiky on it. Must read as a wall: heavy, wide, planted, with spines you won't want to hit.

```
an anchor golem, a huge slow golem built from rusted ship anchors, chains and a ship's wheel, a barrel of a chest, a giant anchor held in one fist like a club, thick chains wound round its arms, sharp grey-and-cream barnacle spines growing from the shoulders and back, a small round porthole as one eye under a heavy lid, ink navy and rust accents, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Looks like a generic robot: 'anchors for arms and shoulders, chains, ship's wheel, barnacles'. Spines vague: 'a row of five big sharp barnacle spikes along the shoulders'. Too tall: 'short thick legs, wide stance'. Too shiny: 'rust brown and dark steel, flat, no shine'.

### Deep Angler

- **Game scale:** `enemy_look` size 1.15
- **In the code:** 50 HP. Lure (drains ink, first), Snap, Dive (block); gains 1 Block per ink you hold when it acts (Ink Eater).
- **Silhouette and what it must say:** A huge-mouthed anglerfish with a lantern lure dangling over its face. Must read as the lure and the maw: a big head, enormous teeth, a bait that tempts. Mouth and lure are the silhouette.

```
a deep angler, a big round dark navy anglerfish with an enormous underbite mouth full of crooked needle teeth, a long stalk growing from the head ending in a round lantern lure drawn as a flat gold bulb with ink outline, tiny round heavy-lidded eyes, ragged fins like torn sails, an inkpot hung from a hook on its lip, ink navy and gold accents, a sea animal with a pirate accessory, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Lure glows: 'lure a flat gold circle with an outline, no glow, no rays'. Too cute: 'crooked teeth, nasty stare'. No personality: 'huge underbite, stalk curving over the head'. Ink detail lost: 'an inkpot clearly hanging from the mouth like bait'.

### Shipwreck Ghoul

- **Game scale:** `enemy_look` size 1.15
- **In the code:** 64 HP. Claw, Lurch, Barnacle Skin (block); splits at half health into a Ghoul Shard (Wreckage).
- **Silhouette and what it must say:** A lurching hulk made of a drowned sailor and broken ship planks, barnacles and rope. Must read as breakable: visibly built in two halves (hull side and body side), one big crack down the middle.

```
a shipwreck ghoul, a hunched drowned sailor corpse fused with a broken ship's hull, wooden planks and ribs growing out of its back and one shoulder, barnacles and seaweed crusting the skin, a torn striped shirt, long dragging arms with claws, one big crack running down the chest, small dim heavy-lidded eyes in a sunken face, sea-green and ink navy accents, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Looks like a plain zombie: 'hull planks and ribs growing out of the back, barnacles'. Crack unclear: 'one bold crack from neck to belt, the two halves different colours'. Too gory: 'flat dull colours, no blood, comic-gruesome'. This is the parent: its Shard must be a clear half of this one.

### Ghoul Shard

- **Game scale:** `enemy_look` size 0.8
- **In the code:** 30 HP, summoned when the Ghoul splits. Gnash, Cower (block).
- **Silhouette and what it must say:** The other half of the Ghoul: smaller, a snapping head and one arm on a chunk of hull, hopping on a stub. Must read as a piece of the big one at a glance: same colours, same planks, same face.

```
a ghoul shard, a small broken half of the shipwreck ghoul: one clawed arm, half a head with one eye and a snapping jaw, a chunk of ship plank for a body, hopping on a splintered stub, barnacles and a scrap of striped shirt, an angry heavy-lidded eye, sea-green and ink navy accents, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [PICKED_GHOUL_URL] --ow 150
```

**If it is wrong:** Does not look like the parent: --oref on the picked Ghoul with --ow 150 and 'a smaller half of the same creature'. Too complete: 'only half a body, torn edge where it split'. Too cute: 'snarling, sharp teeth'. Leave a little space at the top so it does not fill the frame more than the parent did.

### Thing in the Net

- **Game scale:** `enemy_look` size 1.25
- **In the code:** 60 HP. Thrash, Drag Under, Entangle (Bind), Curl Up (block); changes its move if hurt before it acts (Restless).
- **Silhouette and what it must say:** A writhing mass tangled in a fishing net: too many limbs, unsettled eyes showing through the mesh. Must read as unreadable: restless, lumpy, wrong. A net pulled tight over a bulge.

```
the thing in the net, a restless lumpy sea creature wrapped and tangled in a torn fishing net, no clear shape, a bulging mass of grey-green flesh with too many eyes of different sizes looking out through the mesh, a few suckered limbs and a human hand pushing through the holes, floats and rope knots hanging off it, seaweed strands, heavy-lidded eyes, dull teal and ink navy accents, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Too clear a creature: 'no clear species, lumpy mass, mismatched eyes, a human hand'. Net unreadable: 'thick bold net lines in rope colour over the body'. Too horrific: 'comic-gruesome, flat colour, no gore'. Too small: 'wide, bulging, taller than other regulars'.

---

# Batch 3: ships, spirits and the gun crew

Lock the Mist Wight first (the ghost anchor: pale blue-grey, ink outline, solid fill, never see-through). Then the Cannon Crew as a pair (the Cannoneer first, then the Powder Boy with `--oref` on it), then the ships and the rest.

**Ship note.** The pipeline fixes `--ar 3:4`, so the ships are drawn tall: a side view with a low hull and masts and sails reaching up the frame. If a ship comes out too small in the frame, the variation note gives a `--ar 4:3` rerun; crop and recentre in Photoshop. Ships sit on a flat wave shape instead of the ellipse shadow.

### Mist Wight

- **Game scale:** `enemy_look` size 1.05
- **In the code:** 48 HP. Cold Touch, Wail, Dissolve (block); every third turn your dice are face down (Mist).
- **Silhouette and what it must say:** A tall, thin, wispy figure whose lower half is fog, a hood and two hollow eyes. Must read as the one who hides things: a shape fading to nothing at the bottom, fog drifting over the face like a veil.

```
a mist wight, a tall thin ghost of a drowned sailor in a hooded cloak, the body fading into a tail of flat pale fog shapes at the bottom, long thin arms and fingers, a face half covered by drifting fog wisps, two dark hollow heavy-lidded eyes, a tattered scarf, pale blue-grey and paper-light solid colours with an ink outline, block blue accent, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Transparent: 'solid flat blue-grey fill, not see-through, no glow'. Vanishes on the white background: 'blue-grey body, darker ink outline'. Too scary: 'sad, sleepy, slightly silly'. Fog as smoke: 'fog as three or four rounded cloud shapes with outline'.

### Cannoneer

- **Game scale:** `enemy_look` size 1.0
- **In the code:** 30 HP. Ordered: Load, Load, Volley (3d6+6). Pairs with the Powder Boy; they fire on turns 3, 6, 9.
- **Silhouette and what it must say:** A broad gunner hugging a cannon, cotton in his ears and a lit fuse in hand. Must read as the heavy gun: the cannon is the silhouette. The Powder Boy beside it is smaller, with a powder keg.

```
a cannoneer, a big pirate gunner in a striped shirt and leather apron with a bandana and cotton in his ears, hugging a short heavy black cannon under one arm, a burning fuse rope in the other hand, a sack of cannonballs on his hip, sooty face, slow heavy-lidded eyes, silly-serious expression, rust brown and ink navy accents, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Cannon unclear: 'cannon large, muzzle pointing forward-left, a clear round muzzle'. Fuse glows: 'fuse spark a flat orange star shape with outline'. Too like the Marine: 'bare-armed, sleeveless, short, round belly'. The Powder Boy must match this hat and shirt.

### Powder Boy

- **Game scale:** `enemy_look` size 0.85
- **In the code:** 26 HP. Ordered: Load, Volley (2d6+4), Reload. The smaller half of the Cannon Crew.
- **Silhouette and what it must say:** A skinny kid carrying a powder keg, wide-eyed and nervous. Must read as the cannoneer's helper: small, same crew, the keg is his silhouette.

```
a powder boy, a small thin pirate kid in an oversized striped shirt and a floppy bandana, hugging a big barrel marked with a skull, a ramrod over one shoulder, soot on his cheeks, wide anxious heavy-lidded eyes, silly-serious expression, rust brown and parchment accents, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery --oref [PICKED_CANNONEER_URL] --ow 75
```

**If it is wrong:** Not matching the Cannoneer: --oref on the Cannoneer with --ow 75, 'the same crew, smaller and younger, same shirt and bandana style'. Keg unreadable: 'keg big as his torso, skull mark'. Too cute: 'nervous, gap-toothed, sooty'.

### Brittle Idol

- **Game scale:** `enemy_look` size 1.3
- **In the code:** 66 HP. Stone Fall, It Is Time (last, each use gives +3 Might), Hold (block); each attack die deals 1 more than the one before it this turn (Brittle).
- **Silhouette and what it must say:** A tall cracked stone idol with a stern carved face, crumbling, a countdown look. Must read as fragile but ancient: cracks and chips, a hand held up in a stop gesture, so a swarm of small hits seems right.

```
a brittle idol, a tall cracked sandstone sea-god idol statue with a stern carved face, a tall crown of carved waves, one stone hand raised palm out and the other holding a stone hourglass, chips and cracks across the body and chunks missing from the shoulder, tiny barnacles and a gold ring at the neck, hollow carved heavy-lidded eyes, sand and brass accents, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Generic statue: 'carved sea god, wave crown, an hourglass in one hand'. Too whole: 'many large cracks, missing chunks, a bit leaning'. Too grey: 'warm sand and brass colour, not grey'. Hourglass lost: 'hourglass large, held at the front'.

### Sea's Judge

- **Game scale:** `enemy_look` size 1.25
- **In the code:** 72 HP. Verdict, Gavel (1d12+2, last), Scorn (Mock); takes 2 more from each die while your alignment is under 20 or over 80 (Conviction).
- **Silhouette and what it must say:** A tall, severe magistrate with a gavel and a barnacle wig, a robe like a wave. Must read as someone who judges you: an upright, symmetrical figure with a gavel held high and scales in the other hand.

```
the Sea's Judge, a tall stern drowned magistrate in a long black robe and a curled wig crusted with barnacles and shells, a pair of old brass scales hung from one hand and a huge wooden gavel raised in the other, a collar of rope and shells, grey-green skin, a long sour face with heavy-lidded disapproving eyes, paper-light collar and ink navy accents, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Too friendly: 'cold, sour, down-turned mouth'. Gavel and scales unclear: 'gavel big and high, scales hanging from the other hand'. Wig reads as a hat: 'curled wig clearly made of barnacles and shells'. Blends with the Knight: 'upright, symmetrical, no armour'.

### Fire Ship

- **Game scale:** `enemy_look` size 1.15
- **In the code:** 48 HP. Hot Shot, Ram (1d10+4, last), Bank the Fires (block); gains 4 Heat each turn and blasts you for it if it dies (Heat).
- **Silhouette and what it must say:** A burning old sloop, hull alight, with a ram prow. Must read as dangerous to destroy: flames and powder barrels, a bomb waiting to go off. Smaller than the Grey Galleon, hot where it is cold.

```
a fire ship, a small burning old pirate sloop packed with powder barrels and red-hot cannon ports, a sharp iron ram on the prow, sails burnt to tatters on a black mast, flat red and orange flames drawn as ink-outlined flame shapes licking up from the deck, a skull flag on fire, a scorched hull with a fanged figurehead, ember red and ink navy accents, side view facing left on a flat wave shape, tall composition, mast reaching the top of the frame, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Flames glow: 'flat flame shapes, outline, no glow, no smoke gradient'. Too like the Grey Galleon: 'small, one mast, short and squat, red barrels'. Too small in the frame: rerun with --ar 4:3. Bomb feeling missing: 'powder barrels visible, red flat shapes at the portholes'.

### Grey Galleon

- **Game scale:** `enemy_look` size 1.5
- **In the code:** 300 HP, you cannot sink it: it sinks on its own after 5 turns and loses Might for each hit you land (Sinking). Broadside, Grapeshot, Run Out the Guns.
- **Silhouette and what it must say:** A huge grey ghost ship, rotting, listing and half sunk, guns run out. Must read as the biggest regular in the act, and as doomed: tilting, waterline high, rigging in rags, a big hull with rows of gun ports.

```
a grey galleon, a huge drowned ghost ship, a tall rotting grey three-masted galleon listing hard to one side and half sunk, ragged grey sails full of holes, rows of gun ports with black cannon muzzles run out, seaweed and barnacles hanging from the hull, a pale blue-grey flag with a skull, a hollow-eyed figurehead of a woman, a flat wave shape washing over the lower deck, grey steel and ink navy accents, side view facing left, tall composition, masts reaching the top of the frame, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery
```

**If it is wrong:** Too clean: 'rotted planks, torn sails, barnacles, listing'. Too small in the frame: rerun with --ar 4:3 and recentre. Not doomed: 'tilted 15 degrees, deck partly under the waves'. Looks like the Fire Ship: 'no fire, three tall masts, grey and cold, big'. Glowing ghost look: 'pale blue-grey fill, no glow, no transparency'.

---

# Checklist (every batch)

- [ ] Fill any `[PICKED_..._URL]` placeholders before running.
- [ ] Run the batch in the listed order; lock the batch's anchor pick first and use it in the Omni Reference slot for the rest.
- [ ] Each pick: ink outline about 3% of its height, even weight, matches the golden set.
- [ ] One flat shadow tone, bottom right; one highlight at most; light from the top left. No gradient, no glow, no transparency (fire, ghosts, mist, lure and eyes included).
- [ ] Palette: nothing outside the style bible table (the build script snaps and reports strays). No pure white or pure black fills; ghosts are pale blue-grey and paper-light.
- [ ] Silhouette test at 48 px: Storm Petrel, Magma Imp, Kraken Tentacle, Reaper's Crow, Siren and Powder Boy told apart; Lava Crab, Anchor Golem, Warden and Knight told apart.
- [ ] Recurring bodies agree: four Petrels, three Tentacles, Cannoneer and Powder Boy, Ghoul and Shard, the King's three phases (same hat, coat shape and face).
- [ ] Relative size: place the cutouts together at their `enemy_look` sizes (chart above). Pirate King largest, Grey Galleon second, Storm Petrel and Ghoul Shard smallest.
- [ ] Shown on the parchment card and on the dark slate card, both.
- [ ] Gameplay reads: Clam (Lava Crab), Flock (Petrel), Stoke (Imp), Spines (Golem), Ink Eater (Angler), Mist (Wight), Heat (Fire Ship), Sinking (Galleon), Brittle (Idol), Conviction (Judge), Tide (Witch), Phasing (Knight), Smoulder (Warden), Bargain (Calypso), Impound (Strongbox, King).
- [ ] Cleanup: remove background, redraw the outline to the standard weight, check the shadow tone, export 1024-high PNGs for regulars and 1536-high for elites, boss and Strongbox, transparent background; one `.psd` per enemy with outline, colour and shadow layers.
- [ ] Keep prompts and source images in `docs/art/` as the AI-use record (pipeline: Disclosure).
