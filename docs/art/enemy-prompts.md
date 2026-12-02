# Enemy art prompts (Midjourney), in art order

One list for every enemy, in the order of `define_enemies` in `scripts/scEnemies`. **The number on each heading is the enemy's `sEnemies` frame** (the second argument of `enemy_create`) and its place in the list. Frames 0 to 5 have art in the game; every other enemy shows a placeholder (a colour wash from `enemy_look`) until its art is imported at its number. Elites and bosses sit at the end of their act, except the Pirate Captain, who is frame 5 because his art was first. A new enemy takes the next free number at the end of the list: never renumber, or the art and the code drift apart (`node tools/check/check.js` fails on a gap or a repeat).

Act 1: 0 to 18. Act 2: 19 to 41. Act 3: 42 to 66. The Pirate King's phases 2 and 3 are reserved frames 67 and 68; the game does not swap art per phase yet.

Style rules: `docs/art/midjourney-prompt-rules.md` (read a prompt against it before pasting; read new prompts against it too). Workflow from paste to game: `docs/routines/new-enemy-art.md`.

## How to use

- Paste the whole line. The `{a, b, c, d}` block runs 4 jobs of 4 images = 16 images (4 jobs is the most a Basic plan allows; delete the braces and keep one option to run a single job). Download all 16 into `art/inbox/<enemy-name>/`.
- The moodboard is `--p m7527037645444959198`. The moodboard sets the look, so the prompts stay short and `--no` holds only the core list (`ground, cast shadow, background, grain, cropped`) plus at most three things that prompt could be mistaken for.
- Two framing phrases, never mixed. Things that stand on feet: `full-body character, the whole figure from head to feet in frame with white space around it, standing`. Things without feet (octopus-like, eels, jellyfish, ghosts, ships, chests, fish): `the whole creature in frame with white space around it` (`figure` for objects and ghosts). "Head to feet" and "standing" give a limbless creature legs.
- Proportions go in the subject: regular humans lanky, head about a quarter of the body; creatures natural animal shapes; elites and bosses taller, head about a fifth. Never "big head small body".
- Every figure: side view facing left in the prompt, but expect front-facing; pick the one that works or flip it. Elites can carry more detail than regulars, still flat colour.

The template (`[FRAMING]` is one of the two phrases, `[extras]` up to three words in `--no`):

`[subject], [FRAMING], side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped[, extras]`

If a batch comes out wrong: crops (add one or two full-body figures to the references or lower the reference weight), coloured backdrop (add "pure white background, nothing behind the figure"), too detailed (`--s` 50), grain (`--no texture`, one more extra is fine here).

## Act 1

### 0. Pirate Ruffian

- **Class:** regular, 18 HP. **Art:** frame 0, done. (Frame 0 is also the player: the combat draw uses `sEnemies` frame 0 for the player, so the Ruffian shows as the player until the player gets its own frame.)
- **Must read as:** the plain swordsman, and the human scale for everyone else.

```
a scrawny young pirate deckhand with a knotted red bandana and a striped shirt, lanky thin limbs, head one quarter of body height, holding {a short cutlass forward in one hand, a short cutlass resting on one shoulder, a short cutlass pointing down at his side, a short cutlass raised in one hand} and the other hand on his hip, a grumpy silly-serious expression, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped
```

Permutation: how the cutlass is held. 16 images; pick by a short cutlass that reads at a glance and a face like the others.

**If wrong:** too detailed: "no stitching, no wrinkles, no scratches on the blade"; too young or cute: "thin face, tired eyes, pointed nose".

### 1. Parrot

- **Class:** creature, 8 HP. **Art:** frame 1, done.
- **Must read as:** a bird that repeats what you do: head cocked, beak open mid-squawk.

```
a slim green parrot with a long tail and long thin legs, a tiny tricorn hat, head cocked sideways and beak wide open mid-squawk, {one claw raised, one wing raised, hopping with both feet off the ground, leaning forward on one leg}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped
```

Permutation: the pose. 16 images; pick by a plain silhouette (no feather lines), a clear open beak, and a bird that is not a head on a stub.

**If wrong:** realistic: "simple bird shapes, no feather detail"; too many colours: "green body, one red wing tip, one yellow beak".

### 2. Baby Kraken

- **Class:** creature, 28 HP. **Art:** frame 2, done.
- **Must read as:** a round head with a few curling tentacles, one raised to whip; the curl says Bind.

```
a baby kraken, an octopus-like sea creature with a soft rounded dusty-violet head and a few short thick curling tentacles instead of legs, a tiny sailor cap, {one tentacle raised to whip, two tentacles raised and curling, the tentacles curled in a loose spiral, one tentacle waving in the air}, a grumpy toddler expression, resting on its tentacles, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, legs, feet, humanoid
```

Permutation: how the tentacles are posed. 16 images; pick by tentacles that curl clearly, no sucker detail, and a face that matches the others.

**If wrong:** legs appear: keep "instead of legs" and "resting on its tentacles" and never use "standing" or "head to feet" (rule 13); too many thin tentacles: "a few thick short tentacles".

### 3. Turtle

- **Class:** creature, 16 HP (starts with 32 block). **Art:** frame 3, done.
- **Must read as:** a big dome shell that dominates the silhouette; shell = Block.

```
a stout sea turtle with a big domed shell with a few brass bands and a small gold earring, thick stubby legs, heavy-lidded unimpressed eyes, {head pulled halfway into the shell, head low and poking out in front, head turned to look back over the shoulder, head up high on a long neck}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped
```

Permutation: where the head sits. 16 images; pick by a shell taking about two thirds of the figure, a plain shell with bands only, and a clearly visible head.

**If wrong:** shell too small: "shell takes two thirds of the whole figure"; realistic pattern: "plain shell with three simple brass bands".

### 4. Pufferfish

- **Class:** creature, 28 HP. **Art:** frame 4, done.
- **Must read as:** a round ball with short spikes: hitting me hurts.

```
a grumpy round pufferfish half inflated and floating upright with two small fins, short triangular spines all around, {a black eyepatch over one eye, a striped bandana tied round its head, a tiny tricorn hat, a gold hoop earring}, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, legs, humanoid
```

Permutation: the one pirate accessory. 16 images; pick by a ball shape with clear spikes, one accessory, and no balloon look.

**If wrong:** spines too long and thin: "short stubby triangular spines"; looks like a balloon: "visible spines and a scowl".

### 5. Pirate Captain

- **Class:** elite, 70 HP. **Art:** frame 5, done.
- **Must read as:** the leader: taller and heavier than the Ruffian, with a huge plumed tricorn that makes the silhouette top-heavy.

```
a stout pirate captain with a huge plumed tricorn hat wider than his shoulders, a long red coat with brass buttons, broad shoulders, head one fifth of body height, {one arm raised holding a pistol, one arm pointing a pistol forward, one arm holding a pistol up beside his head, one arm holding a pistol low at his side} and a small wooden barrel under the other arm, angry thick brows, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, crown
```

Permutation: how the pistol is held. 16 images; pick by a hat that is clearly the biggest feature, a taller and heavier build than the Ruffian, and a pistol that reads at a glance.

**If wrong:** hat not oversized: "hat as wide as his shoulders"; looks like the Ruffian: "older, heavier, taller, a coat with wide cuffs".

### 6. Peg-leg
- **Class:** regular, 14 HP. **Art:** frame 6, not drawn yet.
- **Must read as:** A lopsided pirate balancing on one leg with his own wooden leg raised to throw.

```
a lopsided pirate with one leg and a bandana, thin lanky limbs, head one quarter of body height, one trouser leg empty, balancing on one foot, a stubbly chin, holding {his own wooden peg leg raised high over his head, his own wooden peg leg held back like a spear, his own wooden peg leg raised in both hands, his own wooden peg leg resting on one shoulder} as the oversized feature, a silly-serious expression, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, two legs
```

Permutation: how the peg leg is held. 16 images; pick by one leg only and a peg leg that reads as the throw.

**If wrong:** Two legs: "one leg only, the other trouser leg empty". Falls over: "balanced, upright, one foot flat".

### 7. Seagull
- **Class:** creature, 6 HP. **Art:** frame 7, not drawn yet.
- **Must read as:** A small round gull, beak open, wings half spread; simple enough to repeat three times.

```
a small round white seagull with long thin legs, wings half spread and beak wide open, a tiny sailor collar, holding {a stolen biscuit, a stolen fish tail, a stolen gold coin, a stolen sock} in its beak, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, parrot
```

Permutation: the stolen item. 16 images; pick by a simple round gull, flat white shapes, apart from the Parrot.

**If wrong:** Looks like the Parrot: "white and grey, yellow beak, long thin legs". Too detailed: "flat white shapes, two grey wing tips".

### 8. Deckhand
- **Class:** regular, 23 HP. **Art:** frame 8, not drawn yet.
- **Must read as:** A young sailor with a mop in one hand and a cutlass in the other: the lowest rank.

```
a young pirate deckhand with rolled-up sleeves and a flat cap, thin lanky limbs, head one quarter of body height, bare feet, holding {a wooden mop, a short wooden mop, a tall wooden mop, a wooden mop over one shoulder} in one hand and a short cutlass in the other, a silly-serious expression, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, bandana
```

Permutation: the mop and how it is held. 16 images; pick by a mop that says lowest rank and a face apart from the Ruffian.

**If wrong:** Looks like the Ruffian: "flat cap, bare feet, tall mop". Mop and cutlass merge: "mop in the left hand, cutlass in the right, clearly separate".

### 9. Thug
- **Class:** regular, 28 HP. **Art:** frame 9, not drawn yet.
- **Must read as:** A sturdy brute with a studded club, a scar and a sneer; wider than the Ruffian.

```
a sturdy pirate thug with a wide chest, head one quarter of body height, a scar across the cheek, a sneering smirk, a tight sleeveless vest and a gold earring, with {a studded wooden club over one shoulder, a chunky wooden club with a few brass studs held low in both hands, a studded wooden club raised in one fist, a studded wooden club pointing forward in one fist}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped
```

Permutation: the club and how it is held. 16 images; pick by a wide build and a chunky club.

**If wrong:** Not wide enough: "twice as wide as the Ruffian". Club looks realistic: "chunky club with a few brass studs".

### 10. Elizabeak
- **Class:** creature, 12 HP. **Art:** frame 10, not drawn yet.
- **Must read as:** A plump white seabird with long eyelashes and a blue bow: the other half of a pair with Bill.

```
a plump white seabird with long thin legs, long eyelashes and a blue bow on its head, rounded body like a seagull, a small heart-shaped locket round its neck, soft sad eyes, {wings held up like a fan, wings held open wide, wings held up in front of its face like a shy fan, wings folded over its chest}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped
```

Permutation: the wing pose. 16 images; pick by a plump bird with a blue bow that reads as the other half of the pair.

**If wrong:** Looks like the Seagull: "plumper, bow, lashes". Blue not matching Bill: "bow in the same blue as the scarf".

### 11. Bill
- **Class:** regular, 16 HP. **Art:** frame 11, not drawn yet.
- **Must read as:** A lovesick pirate sharpening a cutlass, with a blue scarf and a heart tattoo.

```
a lovesick pirate in a sailor cap with a blue scarf at the neck and a small heart tattoo on one forearm, thin lanky limbs, head one quarter of body height, sharpening a cutlass on a whetstone, {soft sad eyes and a wobbly frown, soft dreamy half-closed eyes, drooping brows and a small sad smile, wide teary eyes}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, bandana
```

Permutation: the lovesick expression. 16 images; pick by soft eyes that are not angry.

**If wrong:** Looks angry: "soft sad eyes, drooping brows". Looks like the Ruffian: "sailor cap, no bandana, blue scarf".

### 12. Corsair Gunner
- **Class:** regular, 28 HP. **Art:** frame 12, not drawn yet.
- **Must read as:** A gunner leaning behind a long blunderbuss, one eye squinting down the barrel.

```
a pirate gunner in a feathered tricorn hat and a plain waistcoat, thin lanky limbs, head one quarter of body height, one eye squinting along the barrel and the other eye wide open, a powder horn hanging from the belt, holding {a long blunderbuss pointed forward, a long blunderbuss with a flared brass muzzle, a long blunderbuss resting on one shoulder, a long blunderbuss aimed up at an angle} as the oversized feature, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, long coat
```

Permutation: the gun and how it is held. 16 images; pick by a long gun that makes the body lean.

**If wrong:** Gun too short: "long blunderbuss, longer than his body". Looks like the Captain: "plain waistcoat, no coat, plain hat".

### 13. Barrel o' Fish
- **Class:** creature, 12 HP. **Art:** frame 13, not drawn yet.
- **Must read as:** An open barrel crammed with fish tails and one toothy fish face snapping out of the top.

```
an open wooden barrel crammed with fish, a few fish tails sticking out of the top, {one big toothy fish face snapping out of the opening, one grinning fish face with a few teeth snapping out of the opening, one big goggle-eyed fish face gulping out of the opening, one angry fish face with a big underbite snapping out of the opening} as the oversized feature, a few flat pale green swirl shapes with a dark outline rising from the top, the whole figure in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, legs, smoke
```

Permutation: the fish face. 16 images; pick by a face that reads at a glance with tails in the barrel.

**If wrong:** Swirls too big or soft: "a few small flat swirls, solid green, dark outline". Face too small: "large fish face with teeth".

### 14. Driftnet Fish
- **Class:** creature, 14 HP. **Art:** frame 14, not drawn yet.
- **Must read as:** A dull steel-grey fish tangled in a small torn net.

```
a steel-grey fish with scales drawn as simple rows of arcs, wide staring eyes, a tail and fins, tangled in {a small torn fishing net draped over one fin, a small torn net wrapped around its tail, a small torn fishing net hanging from its mouth, a small torn fishing net draped over its back} as the oversized feature, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, legs, sparkle
```

Permutation: where the net sits. 16 images; pick by a small net and a dull steel-grey fish.

**If wrong:** Net dominates: "net small, only over one fin". Looks shiny: "dull flat steel grey, no highlights".

### 15. Brawler
- **Class:** regular, 26 HP. **Art:** frame 15, not drawn yet.
- **Must read as:** A stocky bare-fisted pirate in a boxing stance with a black eye and no weapon.

```
a stocky bare-fisted pirate brawler with a sturdy belly and short arms, head one quarter of body height, big bandaged fists as the oversized feature, a black eye, a bare chest with suspenders and a bandana, warm peach skin, a grin, {in a boxing stance, in a boxing stance with both fists up, in a boxing stance leaning forward, in a boxing stance with one fist pulled back}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, weapon, muscular
```

Permutation: the boxing stance. 16 images; pick by clear fists, no weapon and a stocky body.

**If wrong:** Has a weapon: "no weapon, only fists". Too muscular: "stocky, belly, short arms". Looks like the Thug: "bare fists, bandana, no club".

### 16. Giant Conch
- **Class:** elite, 55 HP. **Art:** frame 16, not drawn yet.
- **Must read as:** A pale spiral conch shell with a grumpy open-mouthed face and a few stacked shell plates.

```
a pale spiral conch shell creature with a grumpy face and an open mouth in the shell opening, two short stubby legs below the opening, {a few stacked shell plates on the spiral, a few clearly separate stacked shell plates on the spiral, a few stacked shell plates with brass rims, a tall pointed spiral with a few stacked shell plates} as the oversized feature, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, turtle, snail, hermit crab
```

Permutation: the shell plates. 16 images; pick by clearly separate layers and a shape apart from the Turtle.

**If wrong:** Layers not readable: "clearly separate stacked plates"; fix the count to three in Photoshop. Looks like a snail: "no eyestalks, no soft body, only two legs and a face".

### 17. The Bosun
- **Class:** elite, 66 HP. **Art:** frame 17, not drawn yet.
- **Must read as:** A stocky red-faced sailor bellowing, a belaying pin in one fist and a coiled rope in the other.

```
a stocky red-faced sailor in a peaked cap, visible face, broad shoulders, head one fifth of body height, {an oversized wide-open bellowing mouth, a bellowing mouth as wide as his face, a wide-open bellowing mouth with a big tongue, a wide-open bellowing mouth with one gold tooth} as the oversized feature, a belaying pin in one fist and a thick coiled rope in the other, warm skin, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, soldier, officer
```

Permutation: the bellowing mouth. 16 images; pick by a mouth that is the biggest thing on the face.

**If wrong:** Not bigger than the Thug: "taller, broad chest". Mouth too small: "mouth as wide as his face". Rope too thin: "thick coiled rope".

### 18. Barnacle Titan
- **Class:** boss, 125 HP. **Art:** frame 18, not drawn yet.
- **Must read as:** A sea giant with smooth grey skin, a small head and one fist raised to slam.

```
a sea giant, a man-shaped brute with smooth grey skin, a small head with heavy-lidded eyes, head one fifth of body height, wide round shoulders with a few small cream shell bumps on one shoulder, a heavy hunched back, {one big fist raised to slam, one big fist as large as his head raised over his head to slam, one big fist swung down to slam, one big fist drawn back to punch} as the signature weapon, the other arm hanging at his side, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, moss, golem, rock
```

Permutation: the fist. 16 images; pick by a fist that is the signature and smooth grey skin with no moss.

**If wrong:** Looks like a golem: "smooth grey skin, a few cream shell bumps on one shoulder only". Fist too small: "fist as big as his head".

## Act 2

### 19. Smuggler
- **Class:** regular, 33 HP. **Art:** frame 19, not drawn yet.
- **Must read as:** A cloaked, hunched sneak with a loot sack on one shoulder and a dagger low.

```
a lean smuggler with a visible human face, a patched cloak with the hood pushed back and a striped scarf, thin lanky limbs, head one quarter of body height, a dagger in one hand and {a bulging loot sack over the other shoulder, a lumpy cloth sack tied with rope over the other shoulder, a bulging loot sack with one gold coin showing over the other shoulder, a bulging loot sack hanging from the other hand}, a shifty sideways look, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, skull, reaper
```

Permutation: the loot sack. 16 images; pick by a sack that reads as loot and a build apart from the Ruffian.

**If wrong:** Looks like the Ruffian: "hood on the back, scarf up to the chin, no bandana". Dagger too big: "small dagger".

### 20. Lookout
- **Class:** regular, 21 HP. **Art:** frame 20, not drawn yet.
- **Must read as:** A short lean crewman with one arm raised high holding a spyglass or flag: the raised arm is the buff.

```
a short lean lookout in a patched cloak with the hood pushed back and a striped scarf, visible human face, thin lanky limbs, head one quarter of body height, one arm raised high holding {a long brass spyglass pointing up, a short brass spyglass pointing up, a small red flag, a brass spyglass held to one eye}, a sling hanging from the belt, a silly-serious expression, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped
```

Permutation: the raised prop. 16 images; pick by a raised arm that reads as the buff.

**If wrong:** Spyglass unreadable: "long brass spyglass pointing up". Not smaller than the Smuggler: "short, child-sized". The crate from the old prompt is dropped (ground word); add it as a flat part of the figure only if needed.

### 21. Cutpurse
- **Class:** regular, 30 HP. **Art:** frame 21, not drawn yet.
- **Must read as:** A lean pickpocket leaning forward, dagger hidden behind the back, stolen purses at the belt.

```
a lean cutpurse in a patched cloak with the hood pushed back, visible human face, thin lanky limbs, head one quarter of body height, leaning forward with {a long thin dagger hidden behind the back, a short dagger hidden behind the back, a thin dagger tucked up one sleeve, a long thin dagger held low and half hidden}, a few stolen coin purses dangling from the belt, one raised eyebrow and a smirk, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, reaper
```

Permutation: where the blade is hidden. 16 images; pick by a forward lean and a blade that is hidden but readable.

**If wrong:** Dagger in plain sight: "dagger hidden behind the back". Looks like the Smuggler: "purple scarf, no sack". Fix the purse count in Photoshop.

### 22. Reef Crab
- **Class:** regular, 39 HP. **Art:** frame 22, not drawn yet.
- **Must read as:** A squat red crab with two mismatched claws raised like fists.

```
a squat red crab with a wide plain shell and short legs, a scallop shell strapped to its back like a backpack, a tiny bandana tied round one eye stalk, {one big claw and one tiny claw raised, one big claw raised high and one small claw down, two mismatched claws raised like fists, one big claw held out in front and one small claw tucked in}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, barnacles, rocks
```

Permutation: the claws. 16 images; pick by clearly mismatched claws.

**If wrong:** Claws same size: "one big claw, one tiny claw". Shell plate missing: "a flat scallop shell strapped to the back like a backpack".

### 23. Moray Eel
- **Class:** regular, 39 HP. **Art:** frame 23, not drawn yet.
- **Must read as:** A green eel rising upright in a loose S-curve with its jaw wide open.

```
a green moray eel rising upright in a loose S-curve, a fin along the back, a loose coil in the tail, a tiny gold hoop earring, {jaw wide open, jaw wide open showing a few chunky teeth, jaw wide open with a grumpy brow, jaw open in a lopsided grin}, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, snake, dragon, legs
```

Permutation: the jaw and expression. 16 images; pick by an upright eel with a readable open jaw.

**If wrong:** Lies flat: "vertical, rising upright". Looks like a snake: "eel with a fin along the back, round eyes". Too many teeth: "a few chunky teeth".

### 24. Powder Monkey
- **Class:** creature, 18 HP. **Art:** frame 24, not drawn yet.
- **Must read as:** A small monkey hugging a powder barrel with a fuse on top.

```
a small monkey in a crooked sailor cap hugging a little powder barrel, a long curly tail, wide eyes, {a short rope fuse, a long rope fuse, a long curly rope fuse, a thick short rope fuse} on top of the barrel ending in a flat red-orange star shape with a dark outline, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, fire, flames, smoke
```

Permutation: the fuse. 16 images; pick by a visible fuse with a flat star tip and no flames.

**If wrong:** Fuse drawn as flames: "flat star shape at the tip, no flame". Monkey looks realistic: "chunky cartoon monkey, round head".

### 25. Drowned Sailor
- **Class:** regular, 39 HP. **Art:** frame 25, not drawn yet.
- **Must read as:** A slumped, soggy sailor in a torn striped shirt with seaweed on the hat.

```
a slumped soggy sailor with {sea-green skin, pale blue-green skin, grey-green skin, pale teal skin}, visible face, thin lanky limbs, head one quarter of body height, a torn striped shirt, a droopy hat with a strand of seaweed hanging from it, a dripping cutlass, tired eyes, a few flat blue drops falling, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, zombie, skeleton, skull
```

Permutation: the skin colour. 16 images; pick by a soggy cartoon sailor, not horror and not the Ruffian.

**If wrong:** Too horror: "cartoon comic sailor, no gore". Looks like the Ruffian: "sea-green skin, droopy hat". Seaweed everywhere: "seaweed only on the hat".

### 26. Jellyfish
- **Class:** creature, 18 HP. **Art:** frame 26, not drawn yet.
- **Must read as:** A small dome-bell jellyfish with short tendrils and a few flat green drips.

```
a jellyfish with {a solid opaque muted pink dome bell, a solid opaque muted lilac dome bell, a solid opaque muted peach dome bell, a solid opaque muted pink dome bell with a few flat cream spots}, a few short trailing tendrils with flat green drips, tiny sleepy eyes on the bell, a little paper pirate hat, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, transparent, translucent, legs
```

Permutation: the bell colour. 16 images; pick by a solid opaque bell simple enough to repeat three times.

**If wrong:** Translucent or glowing: "opaque flat colour, no transparency". Tendrils too long: "short tendrils".

### 27. Fog Wraith
- **Class:** creature, 30 HP. **Art:** frame 27, not drawn yet.
- **Must read as:** A pale sailor with a curled tail instead of legs and long thin arms reaching forward.

```
a slender sailor with a solid flat {pale lavender, pale lilac, pale blue-grey, pale grey-violet} body with a dark outline that ends in a curled tail instead of legs, a visible sad round face with a hood pushed back, two long thin arms reaching forward, two small flat cream cloud shapes with a dark outline curling round the tail, sad eyes, the whole figure in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, ghost, skull, scythe
```

Permutation: the body colour. 16 images; pick by an opaque body with a round soft face.

**If wrong:** Looks see-through: "opaque flat solid fill". Looks like the Phantom Quartermaster: "no book, no hat, just a hood and long arms". Skull face: "round soft human face, two sad eyes".

### 28. Navigator
- **Class:** regular, 36 HP. **Art:** frame 28, not drawn yet.
- **Must read as:** A cloaked crewman holding up a brass instrument in one hand and a boarding axe in the other.

```
a navigator in a patched cloak with a blue collar and a tricorn hat, visible human face, thin lanky limbs, head one quarter of body height, holding up {a brass sextant, a simple brass compass with a big needle, a brass spyglass, a round brass astrolabe} in one hand and a short boarding axe in the other, a smug expression, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, captain
```

Permutation: the held instrument. 16 images; pick by an instrument that reads as navigation.

**If wrong:** Sextant looks like a gadget: "simple brass compass with a big needle". Not like the crew: "same patched cloak and striped scarf".

### 29. Kelp Tangler
- **Class:** creature, 42 HP. **Art:** frame 29, not drawn yet.
- **Must read as:** A short round leafy creature with a grumpy face and a vine in one hand.

```
a short round sea creature with two short stubby legs and a grumpy face in the middle of its body, flat green leafy fronds all over, one frond arm holding {a loose rope-like vine, a vine like a whip, a vine tied in a knot, a vine coiled over the arm} and the other frond arm hanging down, a tiny shell for a hat, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, bush, tree, golem
```

Permutation: the vine in hand. 16 images; pick by a short body with a face that does not read as a bush.

**If wrong:** Looks like a bush: "short round body with a face, flat leaf shapes, dripping". Frond detail too busy: "a few fat fronds".

### 30. Albatross
- **Class:** creature, 48 HP. **Art:** frame 30, not drawn yet.
- **Must read as:** A plump white bird with wings spread wide and a tricorn: hard to hit.

```
a plump white albatross with a long yellow beak and long thin legs, a small tricorn hat, sleepy eyes, a few long dark feathers at each wing tip, {wings spread wide and raised upward, wings spread wide like a fan, wings spread wide and tilted back, one wing raised and one wing out to the side}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, seagull
```

Permutation: the wing pose. 16 images; pick by wide wings that read as hard to hit.

**If wrong:** Wings folded: "wings spread wide and raised". Wrong feather count: fix to three in Photoshop. Too realistic: "simple white shapes".

### 31. Ink Eater
- **Class:** creature, 42 HP. **Art:** frame 31, not drawn yet.
- **Must read as:** A bloated dark navy octopus with an open beak dripping ink and an inkwell.

```
an octopus with a bloated dark navy body and an open beak with flat navy ink drips falling from it, a tiny quill stuck in its head, {thick tentacles holding an empty inkwell, thick tentacles hugging a big inkwell, thick tentacles holding an empty inkwell upside down, thick tentacles holding up a small ink bottle}, the other tentacles curled under its body, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, legs, hands, humanoid
```

Permutation: the tentacles and the ink pot. 16 images; pick by a navy body apart from the Baby Kraken.

**If wrong:** Looks like the Baby Kraken: "wide squat body, beak, navy, inkwell". Too dark: "dusty navy with paper-cream highlights".

### 32. Man o' War
- **Class:** creature, 66 HP. **Art:** frame 32, not drawn yet.
- **Must read as:** A tall blue bell float with a seam down the middle and long tentacles below.

```
a jellyfish-like sea creature with a tall solid blue-violet bell float with {a bold stitched seam down the middle, a bold stitched seam with big cross stitches, a thick dark seam line down the middle, a zigzag stitched seam down the middle}, a face on the float, a bundle of long tentacles below, a tiny white collar, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, ship, boat, sail
```

Permutation: the seam. 16 images; pick by a seam that clearly telegraphs the split.

**If wrong:** Drawn as a ship: "a sea animal, no sails, no hull, no mast". Looks like the Jellyfish: "taller float, much longer tentacles".

### 33. Man o' War Half
- **Class:** summon, 33 HP. **Art:** frame 33, not drawn yet.
- **Must read as:** Half of the Man o' War: a flat cut side with the stitch showing, tentacles on one side only.

```
half of a jellyfish-like sea creature, a blue-violet bell float cut in two with {one flat cut side showing a stitched seam, one flat cut side facing right showing a stitched seam, one flat cut side showing a bold seam with loose thread ends, one straight cut side showing big stitches}, one eye, tentacles hanging from one side only, lopsided, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, ship, boat, sail
```

Permutation: the cut side. 16 images; pick by a half that clearly looks cut in two.

**If wrong:** Looks like a full jellyfish: "cut vertically in half, flat side facing right". Too small to read: "one big eye". Match the Man o' War colour.

### 34. Sea Urchin
- **Class:** creature, 45 HP. **Art:** frame 34, not drawn yet.
- **Must read as:** A round plum ball with uneven spines and a grumpy face low down.

```
a round plum-purple sea urchin with {long thin spines of uneven length all around, fewer bolder spines of uneven length all around, long thin spines with brass tips all around, long thin spines all pointing up and out}, a grumpy face low on the front, a tiny striped bandana tied round the top, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, legs, hedgehog, pufferfish
```

Permutation: the spines. 16 images; pick by a silhouette apart from the Pufferfish.

**If wrong:** Looks like the Pufferfish: "much longer thin spines, a flat bottom, no fins". Too many spines: "fewer, bolder spines".

### 35. Strongbox
- **Class:** summon, 27 HP. **Art:** frame 35, not drawn yet.
- **Must read as:** A small ironbound chest with a padlock and a die peeking out of the gap.

```
a small wooden treasure chest bound with iron bands, a big brass padlock and a chain wrapped round it, one keyhole eye, the lid slightly open with {a white die with a six pip face peeking out, one white die with pips sticking out of the gap, a big white die with pips sticking out of the gap, a small white die sitting in the gap}, the whole figure in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, teeth, tongue, mimic
```

Permutation: the die in the gap. 16 images; pick by a die you can see and a chest with no teeth.

**If wrong:** No die visible: "one white die with pips sticking out of the gap". Too ornate: "plain planks, a few iron bands".

### 36. Smuggler Queen
- **Class:** elite, 98 HP. **Art:** frame 36, not drawn yet.
- **Must read as:** A smug woman in a long teal coat with a wide feathered hat and a gilded cutlass.

```
a smug woman pirate boss with a visible face, a sharp chin and a smirk, a feathered tricorn hat wider than her shoulders, a long teal coat with gold braid on the sleeves, thin limbs, head one fifth of body height, a bulging coin purse at her belt, holding {a gilded cutlass forward, a gilded cutlass raised overhead, a gilded cutlass resting on one shoulder, a gilded cutlass pointing down at her side}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, crown, beard
```

Permutation: the cutlass. 16 images; pick by a hat that is the biggest feature and a woman's face.

**If wrong:** Gold too bright: "dull brass gold, not yellow". Too elegant: "cartoon caricature, lopsided". Cutlass too thin: "fat gilded cutlass with a curled guard".

### 37. Phantom Quartermaster
- **Class:** elite, 90 HP. **Art:** frame 37, not drawn yet.
- **Must read as:** A thin pale clerk ending in a curled tail, hugging a tall ledger, keys at the belt.

```
a gaunt pirate clerk, slender, head one fifth of body height, a long thin face with tiny round spectacles, a solid flat pale teal body with a dark outline that ends in a curled tail instead of legs, hugging {a tall ledger book, a ledger book as tall as his torso, a ledger book with a brass clasp, a ledger book held open} as the oversized feature, a ring of iron keys at his belt, the whole figure in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, skull, ghost, beard
```

Permutation: the ledger. 16 images; pick by a ledger that reads at a glance and a solid body.

**If wrong:** Looks see-through: "solid opaque flat pale teal fill". Comes out as a sheet ghost or skull: "a thin man's face, round spectacles, coat". No keys: "a ring of large iron keys".

### 38. Brine Hag
- **Class:** elite, 93 HP. **Art:** frame 38, not drawn yet.
- **Must read as:** A crooked sea witch with a starfish hat and one arm ending in a huge crab claw.

```
a sea witch, old crone, woman with a long hooked nose and pointed chin, wide wicked grin, visible human face, long stringy grey-green hair, pointed hat tilted back with a starfish on it, ragged teal dress with a torn hem, thin hunched body, head one fifth of body height, thin bony hand holding a crooked driftwood staff, other arm ending in {a huge crab claw, a huge lobster claw, a huge claw as big as her head, a huge crab claw held out in front}, small bubbling cauldron at her feet, menacing, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, beard, wizard
```

Permutation: the claw. 16 images; pick by a clear big claw and a woman's face with no beard.

**If wrong:** Wizard with a beard again: "woman's face, no beard, dress not robe". Claw too small: "claw as big as her head". Cauldron missing: "small iron pot bubbling by her feet".

### 39. Reef Warden
- **Class:** elite, 100 HP. **Art:** frame 39, not drawn yet.
- **Must read as:** A tall upright red crab with a clamshell shield on one arm and one big claw on the other.

```
a tall red crab warrior, upright on two strong legs, a round red shell body with a sturdy chest, head one third of body height, a slate-blue belt with a conch horn on it, one short arm holding {a clamshell shield in front of him, a ridged clamshell shield in front of him, a scallop shell shield held out to one side, a clamshell shield strapped to the forearm} as the oversized feature, the other arm ending in one big crab claw, both arms at the sides of the body, no claws on the head, no horns, a stern face with round eyes, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, horns, claws on the head, human
```

Permutation: the shield and how it is held. 16 images; pick by a shield that reads as Block, claws on the arms only and a body that does not look baby.

**If wrong:** Claws grow from the head: "claws only at the ends of the arms, no claws on the head". Looks like a man in a crab suit: "crab shell, red claws, round crab eyes".

### 40. Moray Matriarch
- **Class:** elite, 95 HP. **Art:** frame 40, not drawn yet.
- **Must read as:** A big scarred eel rising upright in a tall S-curve, jaw wide open.

```
a green moray eel rising upright in a tall S-curve, {a wide open jaw full of crooked teeth, a wide open jaw with a few chunky teeth, a wide open jaw with big fangs at the front, a wide open jaw tilted back} as the oversized feature, a scarred snout, a gold hoop earring, a fin along the back, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, snake, dragon, legs
```

Permutation: the open jaw. 16 images; pick by a big jaw with chunky cartoon teeth, upright, not a snake.

**If wrong:** Lies horizontal: "rising upright, vertical S-curve, tall narrow body". Looks like a snake: "smooth eel skin, a fin along the back, round eyes".

### 41. The Drowned Admiral
- **Class:** boss, 158 HP. **Art:** frame 41, not drawn yet.
- **Must read as:** A broad naval officer in a long navy coat and bicorne, with a pale sea-green face and a huge anchor.

```
a naval officer with a pale sea-green face and a stern look, a long navy blue coat with brass buttons and a bicorne hat with a few barnacles on it, broad shoulders, head one fifth of body height, a small ship's bell at his belt, carrying one anchor as big as his torso {on a chain over his shoulder, on a chain in one fist, in both hands, resting on one shoulder}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, skull, zombie, ship
```

Permutation: how the anchor is carried. 16 images; pick by a readable anchor and a navy officer, not a pirate captain.

**If wrong:** Too skeletal: "cartoon, sea-green grumpy face, not a skeleton". Looks like a pirate captain: "navy blue coat, plain bicorne hat, pale sea-green face". Too many details: "remove the bell".

## Act 3

### 42. Grey Galleon
- **Class:** regular, 300 HP. **Art:** frame 42, not drawn yet.
- **Must read as:** A doomed grey sailing ship, tilted, hull low, rigging in rags, rows of gun ports.

```
a grey old wooden sailing ship tilted to one side with its hull low, a few tall masts with ragged grey sails full of holes, a row of gun ports with black cannon muzzles, a pale blue-grey flag on the top mast, {a carved figurehead of a woman at the bow, a carved figurehead of a snarling lion at the bow, a carved figurehead of a screaming face at the bow, a broken figurehead snapped off at the neck at the bow}, the hull bottom a plain flat edge, the whole figure in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, waves, modern ship
```

Permutation: the figurehead. 16 images; pick by a doomed tilted hull with the figurehead readable.

**If wrong:** Too clean: "rotted planks, torn sails, listing". Water appears under it: cut the waterline in Photoshop. Too small in the frame: rerun with --ar 4:3 and recentre.

### 43. Mist Wight
- **Class:** regular, 48 HP. **Art:** frame 43, not drawn yet.
- **Must read as:** A tall thin sad sailor whose lower half fades into flat cloud shapes.

```
a tall thin sad sailor in a ragged pale blue-grey coat, solid pale blue-grey fill, lanky thin arms and long fingers, head one quarter of body height, a visible gaunt face with two round dark eyes under heavy lids, a tattered blue scarf, no legs, {the body ends in a few flat cream cloud shapes with ink outlines as part of the figure, the coat tail ends in one big flat cream cloud shape with an ink outline as part of the figure, the body tapers to a thin tail of flat cream cloud swirls with ink outlines as part of the figure, the coat hangs in ragged strips ending in small flat cream cloud shapes with ink outlines}, the whole figure in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, skull, hooded, smoke
```

Permutation: how the lower body fades. 16 images; pick by a solid fill that stays visible on white, with a visible face.

**If wrong:** See-through or lost on white: "solid flat blue-grey fill, darker outline, not transparent". Legs appear: keep "no legs" and pick an option with a cloud tail. Reads as a hooded reaper: "face clearly visible, no hood".

### 44. Thing in the Net
- **Class:** creature, 60 HP. **Art:** frame 44, not drawn yet.
- **Must read as:** A lumpy mass wrapped tight in a torn fishing net, wrong eyes showing through.

```
a lumpy dull teal-grey blob wrapped tight in a torn fishing net, a few mismatched round eyes of different sizes looking out through the holes, {a few thin suckered arms pushing out through the mesh, a few human hands pushing out through the mesh, a few long thin fingers pressing out through the mesh, a wide mouth with crooked teeth pushing out through the mesh}, a few cork floats tied to the net, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, octopus, sack
```

Permutation: what pushes out through the net. 16 images; pick by a lumpy wrong shape that is not an octopus.

**If wrong:** Reads as an octopus: keep it a blob, "no clear species, one arm is a human hand". Net unreadable: "thick bold net lines in rope colour over the body". Too clear a creature: "lumpy mass, mismatched eyes".

### 45. Fire Ship
- **Class:** regular, 48 HP. **Art:** frame 45, not drawn yet.
- **Must read as:** A small squat burning sloop with a ram prow and red powder barrels.

```
a small old wooden pirate sloop with one tall black mast and tattered burnt sails, {a sharp iron ram on the bow, a long spiked iron beak on the bow, a blunt iron cap shaped like a fist on the bow, a row of short iron spikes along the bow}, red powder barrels on the deck, flat red-orange flame shapes with ink outlines on the deck, the hull bottom a plain flat edge, the whole figure in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, waves, smoke, modern ship
```

Permutation: the bow. 16 images; pick by a dangerous prow on a small squat sloop unlike the Galleon.

**If wrong:** Flames glow or turn to smoke: "flat flame shapes with an ink outline, no smoke". Too like the Grey Galleon: "small, one mast, short and squat". Too small in the frame: rerun with --ar 4:3.

### 46. Brittle Idol
- **Class:** regular, 66 HP. **Art:** frame 46, not drawn yet.
- **Must read as:** A cracked sandstone sea statue, one hand up, an hourglass in the other.

```
a cracked warm sand-coloured sandstone statue of a sea god with a stern carved face and a crown of carved wave shapes, head one quarter of body height, many chips and cracks across the body, a chunk missing from one shoulder, one stone hand raised palm out and {the other holding a stone hourglass, the other holding a stone hourglass up at the front, the other holding a stone hourglass tipped on its side, the other resting on top of a stone hourglass}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, moss, golem
```

Permutation: how the hourglass is held. 16 images; pick by a clear hourglass and a visibly cracked body.

**If wrong:** Comes out a mossy golem: sandstone is the one material, keep moss out. Too whole: "many large cracks, missing chunks, leaning a little". Too grey: "warm sand and brass colour".

### 47. Sea's Judge
- **Class:** regular, 72 HP. **Art:** frame 47, not drawn yet.
- **Must read as:** A tall thin sour magistrate with a gavel in one hand and brass scales in the other.

```
a tall thin man in a long black robe and a big curled white wig with a few small shells pinned to it, lanky thin limbs, head one quarter of body height, grey-green skin, a long sour face with heavy-lidded disapproving eyes, a ruffled paper-white collar, a pair of brass scales hanging from one hand and {a wooden gavel raised in the other, a wooden gavel slamming down in the other, a wooden gavel pointed forward like an accusing finger in the other, a wooden gavel held against his chest in the other}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, beard, wizard
```

Permutation: the gavel pose. 16 images; pick by gavel and scales both clear in an upright figure.

**If wrong:** Too friendly: "cold, sour, down-turned mouth". Wig reads as a hat: "rows of curls". Comes out a bearded wizard or a brute: keep "tall thin".

### 48. Siren
- **Class:** creature, 42 HP. **Art:** frame 48, not drawn yet.
- **Must read as:** A slender singing seabird with a woman's face and a wide open mouth.

```
a slim pale sea-green seabird with long feathered wings and two thin clawed bird legs, {a woman's face with long dark hair on one side, a pale woman's face on a long thin neck with long dark hair on one side, a woman's face with a crest of dark feathers for hair, a woman's face with a sharp beak-like nose and long dark hair on one side}, a wide open mouth mid-song with small sharp teeth, a few flat dark music note shapes with ink outlines drifting from the mouth, shell earrings, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, skull, harpy, mermaid
```

Permutation: the woman's face and neck. 16 images; pick by mostly bird with only the face a woman's.

**If wrong:** Comes out a woman with wings: "mostly bird, a bird's body, only the face is a woman's". If the hybrid will not hold, make bird and face separately and combine in Photoshop. Mouth closed: "mouth wide open singing".

### 49. Tide Witch
- **Class:** regular, 54 HP. **Art:** frame 49, not drawn yet.
- **Must read as:** A gaunt sea witch with a driftwood staff and charms at her belt.

```
a sea witch, a gaunt crone, a woman with a long hooked nose and a thin knowing smile, visible human face, thin limbs, head one quarter of body height, long stringy grey hair braided with fishing line, a deep blue dress patched with sailcloth with a torn hem, a few small shell charms on strings hanging from her belt, a tall driftwood staff in one hand topped with {a brass dial, a brass bell, a spiral shell, an iron fishing hook}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, beard, moustache, wizard
```

Permutation: what tops the staff. 16 images; pick by a woman's face, no wizard look and a clear staff head.

**If wrong:** Looks like a wizard or a bearded man: "a woman", keep beard in --no. Looks like the Brine Hag: "no hat, headscarf". Charms unreadable: "a few large charms hanging in a clear column".

### 50. Deep Angler
- **Class:** creature, 50 HP. **Art:** frame 50, not drawn yet.
- **Must read as:** A big-mouthed anglerfish with a bait on a stalk over its face.

```
a dark navy anglerfish with a round body and an underbite mouth as wide as its whole head full of crooked needle teeth, tiny round eyes, ragged fins like torn sails, a small inkpot hanging from a hook on its lip, {a long stalk growing from the head ending in a flat yellow ball with an ink outline, a long stalk curling forward over its mouth ending in a flat yellow ball with an ink outline, a long stalk ending in a flat yellow coin with an ink outline, a long stalk ending in a flat yellow star shape with an ink outline}, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, legs, shark
```

Permutation: the bait on the stalk. 16 images; pick by a flat bait with no glow and the mouth still the biggest shape.

**If wrong:** Bait glows or becomes a lamp: "a flat yellow shape with an outline, no rays". Too cute: "crooked teeth, nasty stare". Inkpot lost: "an inkpot clearly hanging from the lip like bait".

### 51. Storm Petrel
- **Class:** creature, 24 HP. **Art:** frame 51, not drawn yet.
- **Must read as:** A tiny round dark stormy seabird, one of a flock.

```
a storm petrel, a small round dark grey-blue seabird with a hooked beak and tiny sharp wings half spread, natural simplified bird shape, standing on two thin legs, fierce narrowed eyes, {a flat spiky tuft of feathers on its head, a long swept-back crest of feathers on its head, a smooth round head with a cream patch above the beak, a ragged tuft with one bent feather on its head}, a small brass ring on one leg, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, seagull, rain
```

Permutation: the head feathers. 16 images; pick by a dark round stormy bird that reads as a flock member.

**If wrong:** Looks like a seagull: "dark, round, tubby, short wings". Too cute: "narrowed angry eyes, hooked beak". For the flock of four, rerun the pick with --oref and a new pose each time.

### 52. Lava Crab
- **Class:** creature, 60 HP. **Art:** frame 52, not drawn yet.
- **Must read as:** A wide low rock-shelled crab with red cracks and heavy pincers.

```
a chunky crab with a domed shell of dark grey rock with flat red-orange crack shapes and an ink outline, round dark eyes on stalks under heavy lids, a tiny brass pirate hat on the shell, {two big pincers raised, two big pincers spread wide, one big pincer raised and one small pincer lowered, two big pincers snapping together in front}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, fire, smoke
```

Permutation: the pincer pose. 16 images; pick by a wide low shape with both pincers clear.

**If wrong:** Glowing cracks: "flat red-orange shapes, no glow". Looks like a normal crab: "stone shell, dark rock colour". Not wide enough: "wide and low, pincers spread".

### 53. Magma Imp
- **Class:** creature, 36 HP. **Art:** frame 53, not drawn yet.
- **Must read as:** A small hunched spiky imp with clenched fists and a flat orange-red crest.

```
a small hunched imp with thin limbs and dark red skin, two little curled horns, a sharp-toothed furious grin, clenched fists, a ragged black bandana tied round the neck, {a spiky crest of flat orange-red points on its head with an ink outline, a single tall flat orange-red point on its head with an ink outline, a swept-back crest of flat orange-red points on its head with an ink outline, a ring of short flat orange-red points around its head with an ink outline}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, devil, pitchfork
```

Permutation: the shape of the crest. 16 images; pick by a sharp spiky silhouette with a flat crest.

**If wrong:** Crest as glow: "flat orange-red points with an ink outline". Cliche devil: "sullen, hunched, a bandana". Too round: "spiky silhouette, thin limbs".

### 54. Marine
- **Class:** regular, 44 HP. **Art:** frame 54, not drawn yet.
- **Must read as:** A sturdy pirate soldier with a round shield and a musket: a wall, not a swashbuckler.

```
a sturdy pirate soldier with a round grumpy face, a heavy dark navy coat with brass buttons, a brass helmet-shaped hat with a red plume, lanky legs, head one quarter of body height, a big round wooden shield on one arm and {an old flintlock musket held butt-first in the other hand, an old flintlock musket held across the body in the other hand, an old flintlock musket raised high in the other hand, an old flintlock musket held upright beside him in the other hand}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, modern soldier, camouflage, beard
```

Permutation: how the musket is held. 16 images; pick by the musket reading clearly against the shield and body.

**If wrong:** Reads as a modern soldier: keep "pirate soldier" and the --no term. Looks like an Act 1 pirate: "matching uniform, helmet-like hat, no bandana". Musket lost in the outline: pick the one held across the body.

### 55. Cannoneer
- **Class:** regular, 30 HP. **Art:** frame 55, not drawn yet.
- **Must read as:** A gunner with a short black cannon as his silhouette and a fuse in hand.

```
a lanky pirate gunner in a striped shirt and a leather apron with a bandana on his head, head one quarter of body height, a sooty face, a short rope fuse in one hand with a small flat orange star shape at its tip, {hugging a short black cannon under the other arm, carrying a short black cannon on one shoulder, resting one elbow on top of a short black cannon, hauling a short black cannon on a rope behind him}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, bomb, explosion
```

Permutation: how he handles the cannon. 16 images; pick by the cannon as the silhouette, in a pose the Powder Boy can pair with.

**If wrong:** Cannon unclear: "a clear round muzzle pointing forward-left". Fuse glows or burns: "tip a flat orange star shape with an outline". Too like the Marine: "bare-armed, short, round belly". The Powder Boy must match this hat and shirt.

### 56. Powder Boy
- **Class:** regular, 26 HP. **Art:** frame 56, not drawn yet.
- **Must read as:** A thin nervous pirate kid hugging a powder keg, same crew as the Cannoneer.

```
a thin pirate kid in a baggy striped shirt and a floppy bandana, same crew look as the gunner, lanky thin limbs, head one quarter of body height, soot on his cheeks, wide anxious eyes, {hugging a powder keg with a red X painted on it, carrying a powder keg on his back with a red X painted on it, balancing a powder keg on his head with a red X painted on it, holding a powder keg out in front at arm's length with a red X painted on it}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, adult, beard, bomb
```

Permutation: how he carries the keg. 16 images; pick by the keg and red X readable, same crew look as the Cannoneer.

**If wrong:** Not matching the Cannoneer: add the picked Cannoneer as --oref at --ow 75 and "the same crew, younger". Keg unreadable: "keg as wide as his torso, red X". Too cute: "nervous, gap-toothed, sooty".

### 57. Kraken Tentacle
- **Class:** creature, 40 HP. **Art:** frame 57, not drawn yet.
- **Must read as:** One thick purple tentacle rising up, tip curled, one eye near the tip.

```
a thick purple tentacle rising straight up with a plain rounded stump at the lower end and the tip curling like a question mark, a few big round cream suckers along the inside, a single heavy-lidded eye near the tip, {a rusted iron chain wrapped around it, a heavy iron shackle clamped around it, a torn piece of fishing net wrapped around it, a rope tied around it in a loose knot}, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, water, octopus body
```

Permutation: what is wrapped round it. 16 images; pick by a clear single wrap and the eye near the tip.

**If wrong:** Reads as a plain octopus arm: "one big eye near the tip and something wrapped round it". Water appears: the plain stump base is on purpose. For three poses rerun the pick with --oref and keep colour and thickness identical.

### 58. Reaper's Crow
- **Class:** creature, 38 HP. **Art:** frame 58, not drawn yet.
- **Must read as:** A hunched scavenger crow with ragged feathers and a hooked beak.

```
a hunched black crow leaning forward with a long hooked beak and sharp talons, dark purple wing feathers, narrow heavy-lidded eyes, natural simplified bird shape, {ragged shaggy feathers on its shoulders, a thick ruff of ragged feathers round its neck, long ragged feathers hanging from its wings like torn rags, spiky feathers sticking up along its back}, a small curved bone charm on a cord at its neck, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, reaper, hooded, skull
```

Permutation: the ragged feathers. 16 images; pick by a hunched scavenger shape with no hood look.

**If wrong:** Reads as a plain crow: "shaggy shoulder feathers, bone charm". A hood or reaper appears: the prompt says crow only, keep those in --no. Lost on a dark card: "pale beak and talons".

### 59. Anchor Golem
- **Class:** regular, 70 HP. **Art:** frame 59, not drawn yet.
- **Must read as:** A wide planted iron figure with an anchor for a weapon and spikes on the back.

```
a stocky figure of dark rusty iron with a barrel-shaped chest and thick short legs, a ship's wheel set in the chest, a small round porthole as one eye under a heavy lid, a row of sharp spikes along the shoulders and back, {one arm ending in a big ship's anchor like a club, one arm ending in two big anchor hooks like claws, one arm holding a big ship's anchor over its shoulder, one arm ending in a big ship's anchor dragging behind it on its chain}, thick chains wound round the other arm, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, robot, stone, moss
```

Permutation: the anchor arm. 16 images; pick by a heavy wide planted figure with the anchor clearly the weapon.

**If wrong:** Looks like a generic robot: "anchors for arms, chains, ship's wheel". Comes out stone or mossy: iron is the one material. Too tall: "short thick legs, wide stance". Too shiny: "flat rust brown, no shine".

### 60. Shipwreck Ghoul
- **Class:** regular, 64 HP. **Art:** frame 60, not drawn yet.
- **Must read as:** A hunched drowned sailor with ship planks growing from him and one bold crack down the chest.

```
a hunched drowned sailor with grey-green skin and a torn striped shirt, lanky thin limbs, head one quarter of body height, long dragging arms with claws, small heavy-lidded eyes in a sunken face, one bold crack running down the chest, {a broken ship plank growing out of his back, a row of ship ribs growing out of his back, ship planks nailed over one side of his body, a broken ship plank sticking out of his chest}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, skeleton, gore, seaweed
```

Permutation: how the ship half shows. 16 images; pick by a clear hull piece and a split the Shard can copy.

**If wrong:** Looks like a plain zombie: "a hull plank and ribs growing out of the back". Hull half lost: make the hull piece separately and combine in Photoshop. Too gory: "flat dull colours, no blood".

### 61. Ghoul Shard
- **Class:** creature, 30 HP. **Art:** frame 61, not drawn yet.
- **Must read as:** The smaller broken half of the Ghoul: same face, same planks, hopping on a stub.

```
a small broken half of a grey-green drowned sailor with one clawed arm, a chunk of ship plank for a body, hopping on a splintered stub, a scrap of striped shirt, one angry heavy-lidded eye, {half a head with a snapping jaw, half a head with a wide open jaw full of small sharp teeth, half a head with the jaw hanging loose, half a head with a lopsided grin with a few crooked teeth}, the whole creature in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, skeleton, gore, legs
```

Permutation: the half head and jaw. 16 images; pick by a face that matches the picked Ghoul.

**If wrong:** Does not look like the parent: add the picked Ghoul as --oref at --ow 150. Too complete: "only half a body, torn edge where it split". Too cute: "snarling, sharp teeth".

### 62. The Warden of the Volcano
- **Class:** elite, 150 HP. **Art:** frame 62, not drawn yet.
- **Must read as:** A hot, slow stone jailer with a furnace chest and one oversized fist.

```
a stone jailer, a bull-necked man with dark grey stone skin and flat red-orange crack shapes with an ink outline across the chest, heavy broad build, head one fifth of body height, a small iron cap, a ring of iron keys at his belt, heavy-lidded furious eyes, {one raised fist as big as his own head, one fist as big as his own head drawn back to punch, one fist as big as his own head swinging down, one fist as big as his own head hanging low at his side}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, golem, lava
```

Permutation: the pose of the big fist. 16 images; pick by a wide low shape with the fist clearly bigger than the head.

**If wrong:** Looks like a rock golem only: "jailer's cap, keys, a prison guard". Glowing cracks: "flat red-orange shapes, no glow". Too tall and thin: "wide, low, bull-necked, short legs".

### 63. The Drowned Knight
- **Class:** elite, 140 HP. **Art:** frame 63, not drawn yet.
- **Must read as:** A gaunt knight in rusted plate with a scythe in one hand and a ship's anchor in the other.

```
a tall armoured knight in dull rust-brown plate armour and an open-faced helmet, a gaunt visible human face with sunken cheeks and solid dark eyes, broad shoulders, head one fifth of body height, a few flat blue drip shapes with ink outlines falling from the joints, a tattered pale blue-grey cloak, a long scythe in one hand and {a big ship's anchor on a chain in the other, a big ship's anchor gripped by the shank in the other, a big ship's anchor dragged on a chain by the other, a big ship's anchor carried on the other shoulder}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, skull, reaper, hooded
```

Permutation: how the anchor is carried. 16 images; pick by scythe and anchor both readable and no hood.

**If wrong:** Reads as a reaper: "face clearly visible under the helmet, no hood". See-through look: "solid flat colours, only the cloak ragged". Too clean: "rust patches, more drips".

### 64. Calypso
- **Class:** elite, 135 HP. **Art:** frame 64, not drawn yet.
- **Must read as:** A graceful sea witch holding out a pearl as a deal.

```
a sea witch, a tall slender woman with a visible human face, sharp cheekbones, a long straight nose and a sly half-smile, head one fifth of body height, long dark teal hair in a few thick curling wave shapes with ink outlines, a ragged dark teal dress with a torn net hem, on two legs, the other hand trailing a long strand of seaweed, {one hand held out palm up with a round pearl on it, one hand held out with a round pearl pinched between two fingers, one hand held out palm up with an open shell holding a pearl, one hand held out with a string of pearls draped over the fingers}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, mermaid, fish tail, crown
```

Permutation: the offering hand. 16 images; pick by the pearl reading as a deal held out to the viewer.

**If wrong:** Generic mermaid or too pretty: "severe, sharp cheeks, a cold stare". Fish tail: "two legs under a long ragged dress". Pearl lost: "the pearl large on the open palm".

### 65. Pirate Strongbox
- **Class:** summon, 30 HP. **Art:** frame 65, not drawn yet.
- **Must read as:** A squat locked iron chest with a die caged in it: a thing to smash.

```
a squat iron-bound pirate strongbox with a big padlock and brass corners, a small gold skull badge on the front, two small angry eyes above the padlock, {the lid cracked open just enough to show a single die behind iron bars inside, a small barred window in the front showing a single die, a single die wedged in the gap of the lid, a single die in a small iron cage on top of the closed lid}, the whole figure in frame with white space around it, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, coins, legs, person
```

Permutation: where the die is caged. 16 images; pick by the die readable at a glance.

**If wrong:** Looks like a friendly chest: "scowling, padlock like a clenched jaw". Die unreadable: "a clear cream cube with dark pips". Coins appear: "lid shut but for a thin crack".

### 66. Pirate King, phase 1: the Captain
- **Class:** boss, 90 HP. **Art:** frame 66, not drawn yet.
- **Must read as:** A proud, solid pirate captain in command, nothing supernatural yet.

```
a grand pirate captain, a broad man with a thick braided beard and a confident heavy-lidded sneer, visible face, a long brass-trimmed crimson coat with wide cuffs, a black tricorn with a gold badge tilted back, broad shoulders, head one fifth of body height, a brass key on a chain at his belt, {a heavy cutlass raised in one fist, a heavy cutlass with a long blade raised in one fist, a heavy cutlass pointed forward in one fist, a heavy cutlass resting on his shoulder}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, crown, skeleton
```

Permutation: how the cutlass is carried. 16 images; pick by a clear blade silhouette that does not merge with the hat.

**If wrong:** Too jolly: "cold, bored stare". Hat blends into the body: "wide brim, clear gap between hat and shoulders". Crown or throne appears: keep crown in --no. Looks like the Act 1 captain: "older, heavier, richer coat".

### 66b. Pirate King, phase 2: the Pact
- **Class:** boss, 80 HP. **Art:** frame 67 (reserved), not drawn yet.
- **Must read as:** The same man as phase 1, gone strange: same hat and coat, sodden, seaweed on the hat, a cloud skirt, wrong eyes.

```
the same grand pirate captain, a broad bearded man gone strange, in the same long crimson coat and black tricorn now sodden and green-grey, a few strands of seaweed hanging from the hat brim, a skirt of flat cream cloud shapes with ink outlines around his legs as part of the figure, a dripping cutlass in one fist, head one fifth of body height, {solid pale grey eyes with small dark pupils, solid pale grey eyes with no pupils, one solid pale grey eye and one normal dark eye, solid pale blue-grey eyes with dark rings around them}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, skull, crown --oref [PICKED_PHASE_1] --ow 105
```

Permutation: the wrong eyes. 16 images; pick by eyes that look strange but stay a flat solid fill.

**If wrong:** Not recognisably the same man: raise --ow to 150 and add "same coat and hat shape as the reference". Too much creature: "still a man, only a little seaweed on the hat". Cloud skirt drawn as scenery: "the cloud shapes are attached to his legs".

### 66c. Pirate King, phase 3: the Damned
- **Class:** boss, 80 HP. **Art:** frame 68 (reserved), not drawn yet.
- **Must read as:** The same man as phase 1, now a skeleton in the rags of the same coat, chained and heavy.

```
the same pirate captain at the end, a broad skeleton with the same thick braided beard on the jaw, in the tattered remains of a crimson coat with a purple lining and a black tricorn tilted back, eye sockets as flat solid dark holes, broad shoulders, head one fifth of body height, a cutlass with a chipped blade held in one fist, heavy iron shackles and {long chains wrapped around his arms and ribcage, long chains crossed over the chest like a sash, long chains hanging from both wrists, short thick chains linking both shoulders to the belt}, full-body character, the whole figure from head to feet in frame with white space around it, standing, side view facing left, flat vector illustration, flat colours, simple shapes and minimal detail, one flat shadow tone, medium-weight dark outline, round eyes with small pupils and thick angled brows, plain white background, isolated --p m7527037645444959198 --ar 3:4 --s 75 --no ground, cast shadow, background, grain, cropped, reaper, hooded --oref [PICKED_PHASE_1] --ow 105
```

Permutation: how the chains hang on him. 16 images; pick by a heavy chained silhouette with hat and coat still clear.

**If wrong:** Reads as a generic skeleton pirate: "same beard, hat and crimson coat rags, wide heavy frame". Reads as a reaper: "tricorn clearly on the head, no hood". Not the same man: raise --ow to 150.
