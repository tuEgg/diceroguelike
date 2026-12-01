# Act 3 enemy art: Midjourney prompt batches

> **Style code (2026-11-29):** every prompt carries `--p m7525836703105431461`, the Midjourney moodboard built from the five cleaned anchors (Ruffian, Parrot, Baby Kraken, Turtle, Pufferfish; flattened on pure white). It replaces the old `--sref` golden set and icon sheet. Keep the moodboard to those five. Characters go in the **Omni Reference** slot (Midjourney V7), not in the prompt text.


Written 2026-11-28 for the v0.4 enemy pass. Follows `docs/art/enemy-pipeline.md` (workflow per batch, prompt template, always a plain white background, 4 variants per run, pick one, cleanup in Photoshop) and checks against `docs/art/style-bible.md`. Names, scales and moves are the ones in `scripts/scActThree`, `scActThreeB` and `scActThreeBoss`. Nothing here changes code.

## How to use this file

1. Fill the placeholders once: `[PICKED_..._URL]` = the picked image of that enemy, put in the **Omni Reference** slot (weight slider = `--ow`). The style is already in every prompt (`--p m7525836703105431461`).
2. Paste the prompt as written. Download all 20, then see the routine for the shortlist. Work one batch at a time, in the order given.
3. Paste the whole line as it is. The `{...}` runs 5 jobs of 4 images each (20 images, 5x the fast-GPU cost of one prompt; needs a plan that allows permutations, Standard or above). Download all 20 into `art/inbox/<enemy-name>/`, then see `docs/routines/new-enemy-art.md`. To save credits, delete the braces and keep one option to run just one job.
4. `--oref [URL]` placeholders appear only where one character recurs (the King's phases, flock, tentacles, Cannon Crew, Ghoul and Shard). Fill them with the picked image from the first prompt of that family. `--ow` sets how closely to copy it: 100 is a near copy, lower lets the pose change.
5. Every prompt is self-contained: the full style string is repeated, so any one can be rerun alone.
6. Words that make Midjourney draw the wrong thing are in `docs/art/midjourney-prompt-rules.md`. Read prompts against it before pasting; new prompts too.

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
a stocky pirate soldier with a round grumpy face, a heavy dark navy coat with brass buttons, a brass helmet-shaped hat with a red plume, a big round wooden shield on one arm and {an old flintlock musket held butt-first in the other hand, an old flintlock musket held across the body in the other hand, an old flintlock musket raised high in the other hand, an old flintlock musket held upright beside him in the other hand, an old flintlock musket resting on the shoulder of the other arm}, planted wide-legged, grim silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, modern soldier, camouflage, assault rifle, army helmet, beard
```
Permutation: how the musket is held. 20 images; pick by the musket reading clearly against the shield and body.

**If it is wrong:** Too slim or flamboyant: add 'stocky, wide shoulders, short legs, square silhouette'. Musket lost in the outline: pick an option with it held across the body. Looks like an Act 1 pirate: add 'matching uniform, helmet-like hat, no bandana, no beard'. Reads as a modern soldier: the prompt says pirate soldier and musket on purpose; keep `modern soldier` in `--no` and do not add 'marine', 'army' or 'rifle'. The body clause is left out so the big head stays: only add 'adult proportions' if he comes out too cute.

### Pirate King, phase 1: the Captain

- **Game scale:** `enemy_look` size 1.6
- **In the code:** 90 HP bar. Impound (summons the Strongbox, takes your biggest die), Royal Cutlass, Broadside, Hold Fast (block), Black Spot (Mock). Boss.
- **Silhouette and what it must say:** Imposing and complete: the grandest pirate captain you can draw, huge hat and coat, a heavy cutlass raised. This is the baseline figure the next two phases change. Must read as a proud, solid, expensive enemy, a man in command (not yet monstrous).

```
a grand pirate captain, a broad man with a thick braided beard and a confident heavy-lidded sneer, a long brass-trimmed crimson coat with wide cuffs and epaulettes, a black tricorn with a gold badge, {a heavy cutlass raised in one fist, a heavy cutlass with a blade taller than his head raised in one fist, a heavy cutlass pointed forward in one fist, a heavy cutlass resting on his shoulder, a heavy cutlass held low at his side with the point down}, a brass key on a chain at his belt, full body, three-quarter view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, crown, throne, skeleton, ghost
```
Permutation: how the cutlass is carried. 20 images; pick by a clear blade silhouette that does not merge with the hat.

**If it is wrong:** Too cartoonishly jolly: 'cold, bored, regal stare'. Cutlass too small: 'oversized cutlass, blade taller than his head'. Hat blends into the body in silhouette: 'tricorn with a wide brim, clear gap between hat and shoulders'. Looks like the Act 1 Pirate Captain: 'older, heavier, more ornate, richer coat'. Crown or throne appears: the prompt says captain on purpose (rule 10); keep both in `--no`. Keep this one clean: nothing supernatural yet.

### Pirate King, phase 2: the Pact

- **Game scale:** `enemy_look` size 1.6
- **In the code:** 80 HP bar. Rising Fog and Pact-bound Blade (fog turns), Rotten Offering (Seaweed in your bag), Drowning Hex (Rot); summons a Marine. Boss.
- **Silhouette and what it must say:** The same King, now bargained with the sea: same hat, coat and stance, but seaweed, barnacles and fog have started to take him, and his eyes are wrong. Must read as the same man gone strange: the Captain's silhouette plus drifting seaweed and a fog skirt.

```
the same grand pirate captain, a broad bearded man gone strange, in the same long crimson coat and black tricorn now sodden and green-grey, strands of seaweed hanging from the hat brim and cuffs, a skirt of flat cream cloud shapes with ink outlines around his legs as part of the figure, a dripping cutlass in one fist, {solid pale grey eyes with small dark pupils, solid pale grey eyes with no pupils, one solid pale grey eye and one normal dark eye, solid pale blue-grey eyes with dark rings around them, wide pale grey eyes with thin vertical slit pupils}, stern, full body, three-quarter view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, skeleton, skull, monster, barnacles, crown, ghost --oref [PICKED_PHASE_1_URL] --ow 105
```
Permutation: the wrong eyes. 20 images; pick by eyes that look strange but stay a flat solid fill.

**If it is wrong:** Not recognisably the same man: raise to --ow 150 and add 'same coat and same hat shape as the reference'. Too much creature: 'still a man, only a little seaweed, on the hat only'. Barnacles and kelp were cut on purpose: with seaweed they make a moss figure (rule 1); add one back only on a named part. Fog reads as glow or smoke: 'fog as flat rounded cloud shapes with an ink outline, one flat shadow'. Fog drawn as scenery: 'the cloud shapes are part of the figure, attached to his legs'. Too pale: 'keep the crimson coat visible'.

### Pirate King, phase 3: the Damned

- **Game scale:** `enemy_look` size 1.6
- **In the code:** 80 HP bar, loses at most 30 health a turn (Ironbound). Damned Broadside, Cursed Cutlass, Iron Will (block), Chains of the Pact (Bind), Final Insult (Mock); summons two Marines. Boss.
- **Silhouette and what it must say:** The final form: the same King, rotted and chained in his own pact: skeletal, a crown sunk into the skull, the coat in rags, iron shackles and heavy chains over the whole body. Must read as the hardest to hurt (a plated, chained, heavy silhouette) and the angriest. Biggest, darkest, most broken, still the same hat and coat shape.

```
the same pirate captain at the end, a broad skeleton in the tattered remains of a crimson coat with a bruise purple lining and a black tricorn tilted back, an iron crown sunk into the skull beneath the hat, eye sockets drawn as flat solid dark holes, heavy iron shackles and {long chains wrapped around his arms and ribcage, long chains crossed over the chest like a sash, long chains hanging from both wrists, short thick chains linking both shoulders to the belt, one thick chain looped around his neck and waist}, a cutlass with a huge chipped blade held in one fist, full body, three-quarter view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, reaper, hooded, glowing eyes, ghost, barnacles --oref [PICKED_PHASE_1_URL] --ow 90
```
Permutation: how the chains hang on him. 20 images; pick by a heavy chained silhouette with the hat and coat still clear.

**If it is wrong:** Reads as a generic skeleton pirate: 'still has his huge beard, hat and the rags of the same crimson coat, wide heavy frame'. Not heavy enough: 'iron plate shoulders, thick chains, planted wide'. Eyes glow: 'eye sockets as flat dark holes, no glow'. Reads as a reaper: 'tricorn clearly on the head, no hood, no robe'; `reaper` and `hooded` are in `--no`. Iron is the one material (rule 1): barnacles and kelp were cut. Not the same man: --ow 150 with the Captain as the reference.

### Pirate Strongbox

- **Game scale:** `enemy_look` size 0.85
- **In the code:** 30 HP. Holds your die ('Holding your die'). Summoned by the King's Impound; break it to get the die back.
- **Silhouette and what it must say:** A squat chest, locked and angry-looking, one die visibly caged in it. Must read as a thing to smash, a container, not a creature, and as the King's (his gold skull badge on it).

```
a heavy iron-bound pirate strongbox with a giant padlock and brass corners, a little gold skull badge on the front, {the lid cracked open just enough to show a single imprisoned die behind iron bars inside, a small barred window in the front showing a single imprisoned die, a single die wedged in the gap of the lid, a single die in a small iron cage on top of the closed lid, the lid open like a mouth with a single die behind iron bars as teeth}, stubby chain-wrapped feet, two small angry eyes above the padlock, slightly menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, treasure pile, coins, skeleton, person
```
Permutation: where and how the die is caged. 20 images; pick by the die being readable at a glance.

**If it is wrong:** Looks like a friendly treasure chest: 'scowling, padlock like a clenched jaw, no smile'. Die unreadable: 'the caged die a clear cream cube with dark pips, bigger than a real die'. Too cute: 'no legs, sitting heavy on the ground with chains round it'. Coins pour out or a pile appears: 'lid shut but for a thin crack'.

### The Warden of the Volcano

- **Game scale:** `enemy_look` size 1.3
- **In the code:** 150 HP, elite. Cinder Spit (Embers into your bag), Magma Fist, Basalt Shell (block), Eruption; gains 1 Might each turn (Smoulder).
- **Silhouette and what it must say:** A hulking dark basalt jailer with a molten crack down the chest and a heavy keyring and chain. Must read as the hot, slow, getting-stronger one: an oversized fist and a furnace chest. Wider than tall.

```
a stone jailer, a heavy bull-necked man with dark grey basalt skin, flat red-orange crack shapes with an ink outline across the chest, {one raised fist as big as his own head, one fist as big as his own head drawn back to punch, one fist as big as his own head swinging down, one fist as big as his own head hanging low at his side, one open hand as big as his own head held out flat}, a ring of iron keys and a chain at his belt, a small iron cap on a broad head, heavy-lidded furious eyes, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), heavy broad build, small head, wide shoulders, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, volcano, lava, smoke, golem, robot, glowing cracks
```
Permutation: the pose of the oversized fist. 20 images; pick by a wide low silhouette with the fist clearly bigger than the head.

**If it is wrong:** Looks like a rock golem only: 'jailer's cap, keys and a chain, a prison guard'. Glowing cracks: 'cracks as flat red-orange shapes with ink outline, no glow'. Fist too small: 'one fist twice the size of his head'. Too tall and thin: 'wide, low, bull-necked, short legs'. Basalt is the one material (rule 1): if the cracks go molten, drop 'basalt' for 'dark grey stone skin'. The furnace belly was cut (too many parts); add 'a small round furnace door in the belly' only once the base works.

### The Drowned Knight

- **Game scale:** `enemy_look` size 1.25
- **In the code:** 140 HP, elite. Ghostly every other turn (Mournful Wail, Cold Grasp: each die you play deals 1), solid on Scythe and Drowned Anchor (Phasing).
- **Silhouette and what it must say:** A drowned armoured knight carrying a scythe in one hand and a ship's anchor in the other. Must read as half-there: a pale, cold look, rusted plate with water streaming from it; the two weapons say it swings hard when solid.

```
a tall armoured knight in dull rust-brown plate armour and an open-faced helmet, a gaunt visible human face with sunken cheeks and solid dark eyes, a few flat blue drip shapes with an ink outline falling from the joints, a long scythe in one hand and {a ship's anchor as big as his torso on a chain in the other, a ship's anchor as big as his torso gripped by the shank in the other, a ship's anchor as big as his torso dragged on a chain by the other, a ship's anchor as big as his torso carried on the other shoulder, a ship's anchor as big as his torso raised overhead in the other}, a tattered pale blue-grey cloak, solemn heavy-lidded stare, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, reaper, skull, skeleton, hooded, ghost, moss
```
Permutation: how the anchor is carried. 20 images; pick by scythe and anchor both readable and no hood.

**If it is wrong:** Too clean, not drowned: 'rust patches, more drips'; rust is the one material (rule 1), so kelp and barnacles were cut. See-through ghost look: 'solid flat colours, only the cloak ragged, not transparent'. Reads as a reaper (scythe plus cloak): 'face clearly visible under the helmet, no hood'. Weapons confused: 'scythe in the right hand and anchor in the left, both clearly visible'. Too comic: 'long, gaunt, tall, solemn'.

### Calypso

- **Game scale:** `enemy_look` size 1.2
- **In the code:** 135 HP, elite. Bargain, Tidal Lash, Curse of Rot, Siphon Tide (heal), Calypso's Wrath, Weed Chains (Bind), Mocking Laughter (Mock).
- **Silhouette and what it must say:** A sea witch queen with kelp hair and a long skirt of tide, one hand out offering a deal (an open palm with a pearl), the other trailing a tide-lash. Must read as the seductive deal-maker: a graceful curve against the Warden's blocky mass.

```
a sea witch, a tall slender woman with a visible human face, sharp cheekbones, a long straight nose and a sly half-smile with heavy-lidded eyes, long dark teal hair in a few thick curling wave shapes with ink outlines, a ragged dark teal dress with a torn net hem, a shell and pearl necklace, {one hand held out palm up with a round pearl on it, one hand held out with a round pearl pinched between two fingers, one hand held out palm up with an open shell holding a pearl, one hand held out with a string of pearls draped over the fingers, one hand held out closed in a fist with a pearl peeking between the fingers}, the other hand trailing a long strand of seaweed, standing on two legs, menacing, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), slender, big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, beard, moustache, mermaid, fish tail, fins, crown, wizard, muscular, bulky
```
Permutation: the offering hand. 20 images; pick by the pearl reading as a deal held out to the viewer.

**If it is wrong:** Too pretty or a generic mermaid: 'severe, sharp cheeks, a cold stare'. Offered pearl lost: 'the pearl large on the open palm, held out to the viewer'. Hair too busy: 'hair as a few thick curling shapes'. Fish tail or fins: 'standing on two legs under a long ragged dress'; both words are in `--no`. A crown or a goddess look appears: the prompt says witch on purpose (rule 10), keep `crown` in `--no`. Comes out a brute: she has no body clause (rule 3), keep 'slender'. Count of hair shapes is not reliable (rule 9): fix in Photoshop.

### Siren

- **Game scale:** `enemy_look` size 1.0
- **In the code:** 42 HP. Siren Song (drains ink, first), Echo (mimics, last); heals 2 for each max roll (Charmed). Ordered moves.
- **Silhouette and what it must say:** A slender, singing, bird-legged creature with an open mouth, the shape of a note. Must read as the lure, not a brute: small, delicate, a little wrong (too-wide mouth, too many teeth).

```
a thin pale sea-green seabird with long feathered wings and two clawed bird legs, {a woman's face with long dark hair on one side, a pale woman's face on a long thin bird neck with long dark hair on one side, a woman's face with a crest of dark feathers for hair, a woman's face with a sharp beak-like nose and long dark hair on one side, a woman's face with high thin cheekbones and long dark hair on one side}, a wide open mouth mid-song with many small teeth, a few flat dark music note shapes with an ink outline drifting from the mouth, shell earrings, hungry heavy-lidded eyes, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, skull, skeleton, harpy, mermaid, fish tail, human legs, rock
```
Permutation: the woman's face and neck. 20 images; pick by mostly bird with only the face a woman's.

**If it is wrong:** Comes out a woman with wings (rule 8): 'mostly bird, a bird's body, only the face is a woman's'. Too human and pretty: 'a long neck, the face uncanny'. If the hybrid will not hold, make the bird and the face separately and combine in Photoshop. Notes become glow: 'flat dark notes with an ink outline'. Looks like a harpy brute: 'slender, small, light'. Mouth closed: 'mouth wide open singing, shown from the side'. A rock appears under her: the prompt has no ground; keep `rock` in `--no`.

### Tide Witch

- **Game scale:** `enemy_look` size 1.1
- **In the code:** 54 HP. Ordered: Ward (block), Curse of Rot, Tide Strike; shows its next two moves (Tide).
- **Silhouette and what it must say:** A robed witch with a driftwood staff and three hanging charms (one per move). Must read as the reader of patterns: three clear bits (a shield-like robe fold, a curse charm, a striking hand) in a vertical ladder.

```
a sea witch, a gaunt crone, a woman with a long hooked nose and a thin knowing smile, visible human face, long stringy grey hair braided with fishing line, a deep blue dress patched with sailcloth with a torn hem, a tall driftwood staff topped with {a brass dial, a brass bell, a large spiral shell, an iron fishing hook, a knot of rope} in one hand, a few small shell charms on strings hanging from her belt, the other hand raised with a small flat blue wave shape over the palm, knowing heavy-lidded eyes, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, beard, moustache, wizard, gnome, hooded, skull, pointed hat
```
Permutation: what tops the staff. 20 images; pick by a woman's face, no wizard look and a clear staff head.

**If it is wrong:** Looks like a wizard or a bearded man: no hood and no robe on purpose (rules 5, 6); keep `beard` and `wizard` in `--no`, add 'a woman'. Looks like the Brine Hag: 'no hat, headscarf'. Charms unreadable: 'a few large charms hanging down in a clear column'; fix the count to three in Photoshop (rule 9). Too jolly: 'dour, unsmiling, slightly sinister'.

---

# Batch 2: beasts, fire and the deep

Lock the Lava Crab first: it is the clearest "creature in this act" test (chunky, shelled, flat red cracks). Then the Storm Petrel (one base, then its four `--oref` variations), the Kraken Tentacle (one base, then three), the Ghoul and its Shard (the Shard is the same face, smaller and broken), then the rest. Creatures stand on a flat ellipse shadow.

### Storm Petrel

- **Game scale:** `enemy_look` size 0.8
- **In the code:** 24 HP, flock of four. Peck, Dive, Wheel (block); the last one left gains 2 Might (Flock).
- **Silhouette and what it must say:** A tiny round storm bird with a stormy look; four side by side must read as a flock, each a bit different. Smallest enemy in the act: keep it simple, one clear shape.

```
a storm petrel, a small round dark grey-blue seabird with slate feathers and a hooked beak, tiny sharp wings half spread, {a flat spiky tuft of feathers on its head, a long swept-back crest of feathers on its head, a smooth round head with a cream patch above the beak, a ragged tuft with one bent feather on its head, a small round head with a ring of fluffy feathers at the neck}, a small brass ring on one leg, standing on one thin leg, fierce heavy-lidded eyes, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, seagull, rock, cloud, rain --oref [PICKED_PETREL_URL] --ow 120
```
Permutation: the head feathers. 20 images; pick by a dark round stormy bird that reads as a flock member.

**If it is wrong:** Looks like a seagull: 'dark, round, tubby, short stubby wings, stormy colours'. Too cute: 'narrowed angry eyes, hooked beak'. For the four birds, reuse the pick with --oref and these changes: (1) 'wings spread, mid-dive, beak forward', (2) 'wings folded, hunched, rain drops on the back', (3) 'one wing raised as a shield, head tucked', (4) the last one alone: 'puffed up, an angrier face, a torn feather'. Keep body size identical across the four.

### Lava Crab

- **Game scale:** `enemy_look` size 1.1
- **In the code:** 60 HP. Pincer, Harden (block), Scald (Rot); gains 6 Block the first time it is hit each turn (Clam).
- **Silhouette and what it must say:** A broad crab with a shell of rock and a lava crack, heavy claws. Must read as armoured and hot: a wide dome shell you can't get through the first time. Wide, low silhouette.

```
a chunky crab with a domed shell of dark grey rock with flat red-orange crack shapes and an ink outline, {two big pincers raised, two big pincers spread wide, one huge pincer raised and one small pincer lowered, two big pincers snapping together in front, two big pincers crossed in front like a guard}, a few flat cream puff shapes with an ink outline rising from the shell, round dark eyes on stalks under heavy lids, jagged rock plates on the legs, a tiny brass pirate hat clamped on the shell, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, lava pool, fire, smoke, volcano, rock pile
```
Permutation: the pincer pose. 20 images; pick by a wide low silhouette with both claws clear.

**If it is wrong:** Glowing cracks: 'cracks as flat red-orange shapes, no glow, no gradient'. Puffs read as smoke: 'flat cream cloud shapes, ink outline'. Looks like a normal crab: 'stone shell, jagged plates, dark rock colour'. Not wide enough: 'very wide and low, claws spread'. Hat too big: 'hat very small, clamped on top'. As the creature anchor, check the ink line against the golden set.

### Magma Imp

- **Game scale:** `enemy_look` size 0.85
- **In the code:** 36 HP. Scorch, Singe (Rot), Flare; gains 1 Might every turn (Stoke).
- **Silhouette and what it must say:** A small angry, spiky ember imp with a flame crest and a hot temper. Must read as the clock: small but getting worse, hunched forward, fists clenched. Sharp, triangular silhouette.

```
a small hunched imp with a big head and a tiny thin body, dark red skin, {a spiky crest of flat orange-red flame-shaped points on its head with an ink outline, a single tall flat orange-red point on its head with an ink outline, a swept-back crest of flat orange-red points on its head with an ink outline, a ring of short flat orange-red points around its head with an ink outline, flat orange-red points down the back of its head and neck with an ink outline}, little curled horns, sharp teeth in a furious grin, clenched fists, a ragged black bandana tied round the neck, heavy-lidded furious eyes, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, devil, pitchfork, lava, rock, fire
```
Permutation: the shape of the crest. 20 images; pick by a sharp spiky silhouette with a flat crest and no glow.

**If it is wrong:** Crest as glow: 'crest as flat orange-red points with ink outline'. Cliche devil: 'sullen, hunched, scorch marks, a bandana'. Fists on fire: not in the prompt on purpose; add 'a small flat orange-red flame shape on each fist' once the base works. Looks like a mini Warden: 'small and thin, much smaller than a Warden'. Too round: 'spiky silhouette, horns and flame crest, thin limbs'.

### Kraken Tentacle

- **Game scale:** `enemy_look` size 0.9
- **In the code:** 40 HP, pack of three. Lash, Coil (Bind a slot), Thrash.
- **Silhouette and what it must say:** A single big tentacle rising from the water, tip curled, suckers showing. Three side by side must read as three arms of one thing, each its own pose. Tall, curved silhouette.

```
a thick purple tentacle rising straight up, the lower end a plain rounded stump, curling at the tip like a question mark, big round cream suckers along the inside, {a rusted ship's chain wrapped around it, a heavy iron shackle clamped around it, a torn piece of fishing net wrapped around it, a rope tied around it in a loose knot, a torn black sail wrapped around it}, a single heavy-lidded eye near the tip, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, splash, waves, water, octopus body --oref [PICKED_TENTACLE_URL] --ow 120
```
Permutation: what is wrapped round it. 20 images; pick by a clear single wrap and the eye near the tip.

**If it is wrong:** Reads as a plain octopus arm: 'one big eye near the tip and something wrapped round it'. Splash or water appears: the base is a plain stump on purpose (rule 12). Three poses, reuse with --oref: (1) 'tip raised high, curled to strike', (2) 'coiled in a loose spiral around a broken mast stub, tip pointing at the viewer', (3) 'lashing sideways low, tip whipping'. Keep colour and thickness identical so the three read as a set.

### Reaper's Crow

- **Game scale:** `enemy_look` size 1.0
- **In the code:** 38 HP. Rend, Carrion Dive, Wing Cover; heals 2 each time it loses health, on its turn (Carrion).
- **Silhouette and what it must say:** A big hunched crow with a ragged feather cloak like a reaper's hood. Must read as a scavenger that feeds on pain: a hooked, forward-leaning body.

```
a hunched black crow leaning forward, {ragged shaggy feathers on its shoulders, a thick ruff of ragged feathers round its neck, long ragged feathers hanging from its wings like torn rags, spiky feathers sticking up along its back, a bare neck with a few ragged feathers}, dark purple wing feathers, a long hooked beak, a small curved bone charm hung from a cord at its neck, a scrap of torn red cloth caught in one claw, sharp talons, narrow heavy-lidded eyes, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, reaper, hooded, skull, scythe, cloak
```
Permutation: the ragged feathers. 20 images; pick by a hunched scavenger shape with no hood look.

**If it is wrong:** Looks like a plain crow: 'shaggy shoulder feathers, bone charm, one clawed foot raised'. A reaper or hood appears: the prompt says crow only, no cloak (rule 6); keep those words in `--no`. Too cute: 'gaunt, narrow shoulders, long beak'. Lost in the dark colour on the slate card: 'a paper-light feather edge, pale beak and talons'.

### Anchor Golem

- **Game scale:** `enemy_look` size 1.3
- **In the code:** 70 HP. Drop Anchor, Rust Over (block), Chain Sweep (block and attack); keeps its block between turns and grows Barnacle Spines each turn (Anchor Hull).
- **Silhouette and what it must say:** A big blocky golem built from ship anchors and chain, barnacles growing spiky on it. Must read as a wall: heavy, wide, planted, with spines you won't want to hit.

```
a stocky figure of dark rusty iron with a barrel-shaped chest and thick short legs, a ship's wheel set in the chest, {one arm ending in a huge ship's anchor like a club, one arm ending in two huge anchor hooks like claws, one arm holding a huge ship's anchor over its shoulder, one arm ending in a huge ship's anchor dragging behind it on its chain, one arm ending in a huge ship's anchor raised overhead}, thick chains wound round the other arm, a row of sharp spikes along the shoulders and back, a small round porthole as one eye under a heavy lid, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, robot, stone golem, mossy, barnacles, shiny metal
```
Permutation: the anchor arm. 20 images; pick by a heavy wide planted wall with the anchor clearly the weapon.

**If it is wrong:** Looks like a generic robot: 'anchors for arms and shoulders, chains, ship's wheel'. Comes out stone or mossy: rust iron is the one material (rule 1), so barnacles were cut; keep them out. Spines vague: 'a row of big sharp spikes along the shoulders'. Too tall: 'short thick legs, wide stance'. Too shiny: 'rust brown and dark steel, flat, no shine'.

### Deep Angler

- **Game scale:** `enemy_look` size 1.15
- **In the code:** 50 HP. Lure (drains ink, first), Snap, Dive (block); gains 1 Block per ink you hold when it acts (Ink Eater).
- **Silhouette and what it must say:** A huge-mouthed anglerfish with a lantern lure dangling over its face. Must read as the lure and the maw: a big head, enormous teeth, a bait that tempts. Mouth and lure are the silhouette.

```
a dark navy anglerfish with a round body and an underbite mouth as wide as its whole head full of crooked needle teeth, {a long stalk growing from the head ending in a flat yellow ball with an ink outline, a long stalk curling forward over its mouth ending in a flat yellow ball with an ink outline, a long stalk ending in a flat yellow coin with an ink outline, a long stalk ending in a flat yellow star shape with an ink outline, a long stalk ending in a flat yellow cube with dark pips and an ink outline}, tiny round heavy-lidded eyes, ragged fins like torn sails, an inkpot hung from a hook on its lip, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, lantern, light rays, shark
```
Permutation: the bait on the stalk. 20 images; pick by a flat bait with no glow and the mouth still the biggest shape.

**If it is wrong:** Lure glows or becomes a lantern: 'lure a flat yellow shape with an outline, no glow, no rays'. Too cute: 'crooked teeth, nasty stare'. No personality: 'huge underbite, stalk curving over the head'. Ink detail lost: 'an inkpot clearly hanging from the mouth like bait'.

### Shipwreck Ghoul

- **Game scale:** `enemy_look` size 1.15
- **In the code:** 64 HP. Claw, Lurch, Barnacle Skin (block); splits at half health into a Ghoul Shard (Wreckage).
- **Silhouette and what it must say:** A lurching hulk made of a drowned sailor and broken ship planks, barnacles and rope. Must read as breakable: visibly built in two halves (hull side and body side), one big crack down the middle.

```
a hunched drowned sailor with grey-green skin, {a broken ship plank growing out of his back, a row of ship ribs growing out of his back, ship planks nailed over one side of his body, a broken ship plank sticking out of his chest, a broken mast leaning over his shoulder}, a torn striped shirt, long dragging arms with claws, one big crack running down the chest, small heavy-lidded eyes in a sunken face, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, skeleton, gore, blood, barnacles, seaweed, moss
```
Permutation: how the ship half shows. 20 images; pick by a clear hull piece and a split that the Shard can copy.

**If it is wrong:** Looks like a plain zombie: 'a ship's hull plank and ribs growing out of the back'. The hull half is lost (rule 8): make the hull piece separately and combine in Photoshop. Barnacles and seaweed were cut on purpose (rule 1). Crack unclear: 'one bold crack from neck to belt, the two halves different colours'. Too gory: 'flat dull colours, no blood, comic-gruesome'. This is the parent: its Shard must be a clear half of this one.

### Ghoul Shard

- **Game scale:** `enemy_look` size 0.8
- **In the code:** 30 HP, summoned when the Ghoul splits. Gnash, Cower (block).
- **Silhouette and what it must say:** The other half of the Ghoul: smaller, a snapping head and one arm on a chunk of hull, hopping on a stub. Must read as a piece of the big one at a glance: same colours, same planks, same face.

```
a small broken half of a grey-green drowned sailor: one clawed arm, {half a head with one eye and a snapping jaw, half a head with one eye and a wide open jaw full of small sharp teeth, half a head with one eye and the jaw hanging loose, half a head with one eye and a lopsided grin with a few crooked teeth, half a head with one eye and a long tongue hanging out of a snarling mouth}, a chunk of ship plank for a body, hopping on a splintered stub, a scrap of striped shirt, an angry heavy-lidded eye, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, skeleton, gore, blood, barnacles, seaweed --oref [PICKED_GHOUL_URL] --ow 150
```
Permutation: the half head and jaw. 20 images; pick by the face matching the parent Ghoul.

**If it is wrong:** Does not look like the parent: --oref on the picked Ghoul with --ow 150 and 'a smaller half of the same creature'. Too complete: 'only half a body, torn edge where it split'. Too cute: 'snarling, sharp teeth'. Leave a little space at the top so it does not fill the frame more than the parent did.

### Thing in the Net

- **Game scale:** `enemy_look` size 1.25
- **In the code:** 60 HP. Thrash, Drag Under, Entangle (Bind), Curl Up (block); changes its move if hurt before it acts (Restless).
- **Silhouette and what it must say:** A writhing mass tangled in a fishing net: too many limbs, unsettled eyes showing through the mesh. Must read as unreadable: restless, lumpy, wrong. A net pulled tight over a bulge.

```
a lumpy dull teal-grey blob wrapped tight in a torn fishing net, a few mismatched round eyes of different sizes looking out through the holes, {a few thin suckered arms pushing out through the mesh, a few human hands pushing out through the mesh, a few long thin fingers pressing out through the mesh, a wide mouth with crooked teeth pushing out through the mesh, a few crab claws poking out through the mesh}, a few cork floats and rope knots tied to the net, heavy-lidded eyes, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, octopus, kraken, sack, ghost, gore
```
Permutation: what pushes out through the net. 20 images; pick by a lumpy wrong shape that is not an octopus.

**If it is wrong:** Too clear a creature: 'no clear species, lumpy mass, mismatched eyes, one arm is a human hand'. Reads as an octopus: keep it a blob, one thing at a time (rule 8). Net unreadable: 'thick bold net lines in rope colour over the body'. Too horrific: 'comic-gruesome, flat colour, no gore'. Too small: 'a wide round bulge, net stretched tight'.

---

# Batch 3: ships, spirits and the gun crew

Lock the Mist Wight first (the ghost anchor: pale blue-grey, ink outline, solid fill, never see-through). Then the Cannon Crew as a pair (the Cannoneer first, then the Powder Boy with `--oref` on it), then the ships and the rest.

**Ship note.** The pipeline fixes `--ar 3:4`, so the ships are drawn tall: a side view with a low hull and masts and sails reaching up the frame. If a ship comes out too small in the frame, the variation note gives a `--ar 4:3` rerun; crop and recentre in Photoshop. Ships have a plain flat hull edge, no waves (rule 12); the game draws the shadow.

### Mist Wight

- **Game scale:** `enemy_look` size 1.05
- **In the code:** 48 HP. Cold Touch, Wail, Dissolve (block); every third turn your dice are face down (Mist).
- **Silhouette and what it must say:** A tall, thin, wispy figure whose lower half is fog, a hood and two hollow eyes. Must read as the one who hides things: a shape fading to nothing at the bottom, fog drifting over the face like a veil.

```
a tall thin sad sailor in a ragged pale blue-grey coat, solid pale blue-grey fill with an ink outline, no legs, {the body ends in a few flat cream cloud shapes with ink outlines as part of the figure, the coat tail ends in one big flat cream cloud shape with an ink outline as part of the figure, the body tapers to a thin tail of flat cream cloud swirls with ink outlines as part of the figure, the coat hangs in ragged strips ending in small flat cream cloud shapes with ink outlines, the body tapers into a long flat pale blue-grey tail with a wavy edge and an ink outline}, long thin arms and fingers, a visible gaunt face with two round dark eyes under heavy lids, a tattered block blue scarf, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, skull, skeleton, reaper, hooded, sheet ghost, transparent, smoke
```
Permutation: how the lower body fades. 20 images; pick by a solid fill that stays visible on white with no smoke.

**If it is wrong:** Transparent: 'solid flat blue-grey fill, not see-through, no glow'. Vanishes on the white background: 'blue-grey body, darker ink outline'. Too scary: 'sad, sleepy, slightly silly'. Cloud shapes as smoke: 'a few rounded cloud shapes with outline'. Comes out a reaper or sheet ghost (rules 5, 6): the prompt has no hood and no word ghost, mist or fog; keep it that way and the face visible.

### Cannoneer

- **Game scale:** `enemy_look` size 1.0
- **In the code:** 30 HP. Ordered: Load, Load, Volley (3d6+6). Pairs with the Powder Boy; they fire on turns 3, 6, 9.
- **Silhouette and what it must say:** A broad gunner hugging a cannon, cotton in his ears and a lit fuse in hand. Must read as the heavy gun: the cannon is the silhouette. The Powder Boy beside it is smaller, with a powder keg.

```
a stocky pirate gunner in a striped shirt and a leather apron with a bandana on his head, {hugging a short heavy black cannon under one arm, carrying a short heavy black cannon on one shoulder, resting one elbow on top of a short heavy black cannon, hauling a short heavy black cannon on a rope behind him, pushing a short heavy black cannon on small wheels}, a short rope fuse in the other hand with a small flat orange star shape at its tip, sooty face, slow heavy-lidded eyes, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, bomb, explosion, smoke, fire
```
Permutation: how he handles the cannon. 20 images; pick by the cannon being the silhouette and a pose the Powder Boy can pair with.

**If it is wrong:** Cannon unclear: 'cannon large, muzzle pointing forward-left, a clear round muzzle'. Fuse glows or burns: 'fuse tip a flat orange star shape with outline'. Cotton in the ears and the cannonball sack were cut (too many props, rule 9): add 'white cotton tufts in his ears' once the base works. Too like the Marine: 'bare-armed, sleeveless, short, round belly'. The Powder Boy must match this hat and shirt.

### Powder Boy

- **Game scale:** `enemy_look` size 0.85
- **In the code:** 26 HP. Ordered: Load, Volley (2d6+4), Reload. The smaller half of the Cannon Crew.
- **Silhouette and what it must say:** A skinny kid carrying a powder keg, wide-eyed and nervous. Must read as the cannoneer's helper: small, same crew, the keg is his silhouette.

```
a powder boy, a small thin pirate kid in an oversized striped shirt and a floppy bandana, {hugging a big powder keg with a red X painted on it, carrying a big powder keg on his back with a red X painted on it, balancing a big powder keg on his head with a red X painted on it, holding a big powder keg out in front at arm's length with a red X painted on it, dragging a big powder keg on a rope with a red X painted on it}, a ramrod over one shoulder, soot on his cheeks, wide anxious heavy-lidded eyes, silly-serious expression, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, skull, adult, beard, bomb, fire --oref [PICKED_CANNONEER_URL] --ow 75
```
Permutation: how he carries the keg. 20 images; pick by the keg and red X reading clearly and the same crew look as the Cannoneer.

**If it is wrong:** Not matching the Cannoneer: --oref on the Cannoneer with --ow 75, 'the same crew, smaller and younger, same shirt and bandana style'. Keg unreadable: 'keg big as his torso, red X mark'. The mark is an X on purpose: a skull makes a skull-faced kid. Too cute: 'nervous, gap-toothed, sooty'.

### Brittle Idol

- **Game scale:** `enemy_look` size 1.3
- **In the code:** 66 HP. Stone Fall, It Is Time (last, each use gives +3 Might), Hold (block); each attack die deals 1 more than the one before it this turn (Brittle).
- **Silhouette and what it must say:** A tall cracked stone idol with a stern carved face, crumbling, a countdown look. Must read as fragile but ancient: cracks and chips, a hand held up in a stop gesture, so a swarm of small hits seems right.

```
a cracked sandstone statue of a sea god with a stern carved face, a crown of carved wave shapes, one stone hand raised palm out and {the other holding a stone hourglass, the other holding a stone hourglass up at the front, the other holding a stone hourglass tipped on its side, the other resting on top of a stone hourglass, the other holding a cracked stone hourglass}, many chips and cracks across the body, a chunk missing from one shoulder, a brass ring at the neck, carved eyes with heavy lids, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, grey stone, moss, golem, robot, seaweed
```
Permutation: how the hourglass is held. 20 images; pick by the hourglass reading clearly and the body looking cracked.

**If it is wrong:** Generic statue: 'carved sea god, wave crown, an hourglass in one hand'. Comes out a mossy golem: sandstone is the one material (rule 1), barnacles were cut. Too whole: 'many large cracks, missing chunks, a bit leaning'. Too grey: 'warm sand and brass colour, not grey'. Hourglass lost: 'hourglass large, held at the front'.

### Sea's Judge

- **Game scale:** `enemy_look` size 1.25
- **In the code:** 72 HP. Verdict, Gavel (1d12+2, last), Scorn (Mock); takes 2 more from each die while your alignment is under 20 or over 80 (Conviction).
- **Silhouette and what it must say:** A tall, severe magistrate with a gavel and a barnacle wig, a robe like a wave. Must read as someone who judges you: an upright, symmetrical figure with a gavel held high and scales in the other hand.

```
a tall stern man in a long black robe and a big curled white wig with a few small shells pinned to it, a pair of brass scales hanging from one hand and {a wooden gavel raised in the other, a wooden gavel slamming down in the other, a wooden gavel pointed forward like an accusing finger in the other, a wooden gavel held against his chest in the other, a wooden gavel resting on the shoulder of the other arm}, a ruffled paper-white collar, grey-green skin, a long sour face with heavy-lidded disapproving eyes, rounded forms, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, beard, modern, courtroom, wizard, muscular
```
Permutation: the gavel pose. 20 images; pick by gavel and scales both clear in an upright symmetrical figure.

**If it is wrong:** Too friendly: 'cold, sour, down-turned mouth'. Gavel and scales unclear: 'gavel big and high, scales hanging from the other hand'. Wig reads as a hat: 'curled white wig, rows of curls, a few shells pinned in'. Blends with the Knight: 'upright, symmetrical, no armour'. Comes out a brute or a wizard: he has no body clause (rule 3) and is a thin man; keep 'tall, thin'.

### Fire Ship

- **Game scale:** `enemy_look` size 1.15
- **In the code:** 48 HP. Hot Shot, Ram (1d10+4, last), Bank the Fires (block); gains 4 Heat each turn and blasts you for it if it dies (Heat).
- **Silhouette and what it must say:** A burning old sloop, hull alight, with a ram prow. Must read as dangerous to destroy: flames and powder barrels, a bomb waiting to go off. Smaller than the Grey Galleon, hot where it is cold.

```
a small old pirate sloop with one tall black mast and tattered burnt sails, {a sharp iron ram on the bow, a long spiked iron beak on the bow, a blunt iron cap shaped like a fist on the bow, a row of short iron spikes along the bow, a big iron anchor hung at the bow}, red powder barrels stacked on the deck, flat red-orange flame shapes with ink outlines rising from the deck, the hull bottom a plain flat edge, tall composition, mast reaching the top of the frame, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, water, waves, sea, smoke, explosion, modern ship
```
Permutation: the bow. 20 images; pick by a dangerous prow and a small squat sloop unlike the Galleon.

**If it is wrong:** Flames glow: 'flat flame shapes, outline, no glow, no smoke gradient'. Too like the Grey Galleon: 'small, one mast, short and squat, red barrels'. Too small in the frame: rerun with --ar 4:3. Bomb feeling missing: 'powder barrels big and red, clearly visible on deck'. Water appears under it: the prompt has no wave on purpose (rule 12); cut the waterline in Photoshop. Skull flag, figurehead and red-hot gun ports were cut (too many props, rule 9); add one back only after the base works.

### Grey Galleon

- **Game scale:** `enemy_look` size 1.5
- **In the code:** 300 HP, you cannot sink it: it sinks on its own after 5 turns and loses Might for each hit you land (Sinking). Broadside, Grapeshot, Run Out the Guns.
- **Silhouette and what it must say:** A huge grey ghost ship, rotting, listing and half sunk, guns run out. Must read as the biggest regular in the act, and as doomed: tilting, waterline high, rigging in rags, a big hull with rows of gun ports.

```
a grey old wooden galleon sailing ship tilted to one side with its hull low, several tall masts with ragged grey sails full of holes, a row of gun ports with black cannon muzzles run out, a pale blue-grey flag with a skull on the top mast, {a carved figurehead of a woman at the bow, a carved figurehead of a snarling lion at the bow, a carved figurehead of a screaming face at the bow, a broken figurehead snapped off at the neck at the bow, a carved figurehead of a bird with spread wings at the bow}, tall composition, masts reaching the top of the frame, full body, side view facing left, cartoon adventure style, thick dark brown ink outline of even weight, flat colours, one flat shadow tone on the bottom right, limited muted palette (parchment cream, brass, attack red, block blue, heal green), big head small body, expressive heavy-lidded eyes, plain white background --p m7525836703105431461 --ar 3:4 --s 150 --no gradients, glow, 3d, realistic, texture, background scenery, ghost, transparent, water, waves, sea, fire, modern ship
```
Permutation: the figurehead. 20 images; pick by a doomed tilted hull with the figurehead readable.

**If it is wrong:** Too clean: 'rotted planks, torn sails, listing'; weathered wood is the one material (rule 1), so seaweed and barnacles were cut. Too small in the frame: rerun with --ar 4:3 and recentre. Not doomed: 'tilted 15 degrees, hull low, sails in rags'. Water appears: the prompt has no wave on purpose (rule 12); cut it in Photoshop. The mast count is not reliable (rule 9). Looks like the Fire Ship: 'no fire, three tall masts, grey and cold, big'. Glowing ghost look: 'pale blue-grey fill, no glow, no transparency'.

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
