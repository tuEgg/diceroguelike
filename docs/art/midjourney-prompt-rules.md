# Midjourney prompt rules: words that make it draw the wrong thing

Learned 2026-11-29 from the Brine Hag, which came out as a moss golem, then a bearded wizard, before it came out as a witch. Midjourney averages every word in the prompt, so one strong word can outvote the character. Read each prompt for these before pasting it, and read new prompts for them before they go in the prompt files.

The first thing in a prompt is the subject, said plainly ("a sea witch, a woman with a hooked nose"). Everything after it is a modifier and loses an argument with the subject.

## The rules (13)

1. **One material per character.** Barnacle, kelp, moss, rock, coral, rust, seaweed, "made of" and "crusted" all pull toward a mossy golem, and two of them together always win over the character. Pick one for the whole figure and put the rest on a named object (a starfish on the hat, a net shawl), not on the body.
2. **Size words make brutes.** "Larger", "enormous", "very large", "towering", "hulking", "fills the frame" scale the whole body and bulk it up. Name the one oversized feature in concrete terms instead ("one arm ends in a huge crab claw"). The game scales the sprite (`enemy_look`), so the art does not need to be big.
3. **The adult-proportions clause is for broad human fighters only.** "Adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes" turns anything into a muscular man, and fights the "big head small body" in the template. Keep it for Captain-type men (Pirate King, Bosun, Marine, Smuggler Queen's crew boss, Drowned Admiral). For women, slender, small, ghostly or non-human characters use "big head small body" and say "slender" or "thin". If an elite still comes out baby, replace the tail's "big head small body" with "sturdy body, head one third of body height" for that prompt (done for the Reef Warden).
4. **Age words grow beards.** "Elderly", "old", "ancient", "wizened" on any humanoid gives a long beard, even on a woman. Say "crone" or "gaunt", describe hair ("long stringy grey hair"), and add `beard, moustache` to `--no` for anyone who should not have one.
5. **A hidden face gets filled with a beard or a skull.** Hats, hoods and brims that cover the face make Midjourney invent one. Say "visible human face", list two or three features ("long hooked nose, pointed chin, wide grin"), and tilt the hat back.
6. **Outfit shape is read as species.** Pointed hat + robe + staff = wizard. Hood + hollow eyes + scythe = skull reaper. Long coat + tricorn = pirate captain. If the outfit says the wrong thing, change the garment ("ragged dress with a torn hem", not "robe") and add the wrong species to `--no` (`wizard, gnome`, `skull, skeleton`, `reaper`).
7. **Glow words glow, even with `--no glow`.** Fire, flame, lava, ember, spark, lantern, ghost, ghostly, spirit, mist, fog, ethereal, translucent. Say what you want drawn in the prompt itself: "flat red-orange flame shapes with an ink outline", "solid pale blue-grey fill", "flat cream cloud shapes". A fix in the notes is too late if the prompt already said "fire".
8. **Hybrids come out as one half.** Crab-man, bird-woman, snail-on-legs, eel-in-a-rock-pile: the model keeps the more familiar half. Say the main species first, then give it one human or pirate trait ("a crab standing upright on two legs, wearing a belt"). If it still drifts, generate each half's key feature separately and combine in Photoshop. Say which limb does what: "a claw holding a shield" grew claws out of the Reef Warden's head like horns; "one short arm holding a shield, the other arm ending in a big claw, no claws on the head" did not.
9. **Props and counts.** More than three distinct things (one held, one worn, one carried) and the extras are dropped or merged into the body. Numbers ("three charms", "five tendrils", "exactly four") are unreliable: ask for "a few" and fix the count in Photoshop.
10. **Names and double meanings.** Do not use a character's name or a loaded word as a description: "Calypso" (the film), "Marine" (a modern soldier), "man o' war" (a warship, and then the animal is drawn as a ship), "Bosun", "Queen" and "King" (crowns and thrones), "the Warden", "Judge". Describe what the figure is and wears. Put the name in the heading, not the prompt.
11. **"X accent" tints the whole figure.** "Sea-green accent", "ink navy and attack red accents" colour the entire body. Put the colour on a named part ("a teal coat", "a red sash") and keep the palette line from the template.
12. **Ground words draw scenery.** "Perched on a rock", "pile of rocks", "standing on a crate", "flat wave shape", "splash", "wet rock", "cloud of fog at the feet" add ground and background. Only use one when it is part of the sprite, and then say so ("a small flat rock base as part of the figure"). Otherwise cut it.
13. **Body words grow limbs.** "Standing", "feet", "head to feet", "full-body character" and "lanky" give a limbless creature legs (the Baby Kraken). For eels, squid, jellyfish, urchins and fish say "the whole creature in frame", "resting on its tentacles" or "floating", and put `legs, feet, arms, hands, humanoid` in `--no`.

## Reading a prompt: checklist

- Does the first phrase say what the character is, in plain words?
- Is there more than one material or texture word (rule 1)? More than one size word (2)?
- Is the adult-proportions clause on someone who is not a broad man (3)?
- Any age word (4), or a hat or hood that hides the face (5)?
- Does the outfit read as a different species (6)?
- Any glow word (7)? Is it described as a flat shape?
- Is it two animals at once (8), or a limbless creature with body words like standing, feet (13)? More than three props or any counts (9)?
- Does it use a name or a word with another meaning (10)? A colour "accent" (11)? A ground word (12)?
- Does `--no` include the thing the prompt could be mistaken for? Add it to the end of the template's `--no` list.

## Worked example: Brine Hag

Failed version: `a hunched sea hag, larger, enormous barnacle-crusted claw hands held out in front, tangled kelp hair, tattered green dress, a small bubbling cauldron hooked on her belt, sea-green accent, ... adult proportions, head one quarter of body height, broad shoulders, strong jaw, stern deep-set eyes`. Rules 1, 2, 3, 11 and 8: three materials and "larger" made a moss golem, the body clause made it a brute.

Second try (`pointed hat with a starfish`, `elderly woman`, `hooked nose`, `driftwood staff`, `long ragged robe`): hat worked, but a wizard with a beard. Rules 4, 5 and 6.

Working version: `a sea witch, old crone, woman with a long hooked nose and pointed chin, wide wicked grin, visible human face, long stringy grey-green hair, pointed hat tilted back with a starfish on it, ragged teal dress with a torn hem, thin bony hand holding a crooked driftwood staff, other arm ending in a huge crab claw, small bubbling cauldron at her feet, menacing, big head small body` with `--no beard, moustache, skull, wizard, gnome, hooded, moss, golem, muscular, bulky, fur`.
