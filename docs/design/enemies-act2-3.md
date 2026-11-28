# Enemies: Act 2 and Act 3 (v0.4 content pass, started 2026-11-28)

Act 1 has 17 enemies. The aim is about 50 in the game (see `docs/art/enemy-pipeline.md`). Each act gets its own sea, a one-line identity per enemy and one mechanic hook, so fights feel different and the art has something to draw.

**Scale rule (changed 2026-11-28).** No chapter scaling: every enemy's health, attack and block are hard-coded in `scEnemies`. The Act 2 numbers below are the old chapter 2 values (+50% health, +3 attack and block on the first draft). Only the 20% attack boost (`enemy_apply_attack_boost`) is still applied at fight start.

**Art.** Every new enemy uses an Act 1 sprite index as a placeholder (0 pirate, 2 seagull, 3 kraken, 4 barrel, 6 driftnet fish, 7 parrot). The Midjourney pipeline replaces them.

**Only existing mechanics so far.** Moves are ATK, BLK, HEAL, DEBUFF, BUFF, SUMMON, DRAIN, MIMIC, NONE and EXIT, with the existing buffs and debuffs and the Turtle Shell passive. New passives wait for Act 3.

## Act 2: the Smugglers' Reach (built, batch 60)

Fog, coves and drowned ships. Crews that hide, plot and steal; creatures of the reef.

HP below are the first-draft Act 1-scale values; the game now has them x1.5 (Smuggler 33, Queen 98, Admiral 158...).

| Enemy | HP | Identity and hook |
|---|---|---|
| Smuggler | 22 | The plain body: Quick Stab, Hide the Goods |
| Lookout | 14 | Signal gives an ally (or itself) permanent Might. Kill it first |
| Cutpurse | 20 | Distract drains 3 ink, then a big knife hit |
| Reef Crab | 26 | Keeps its block between turns, hits in flurries (Snip Snip) |
| Moray Eel | 26 | Ordered: hide, lunge, Coil (Bind) |
| Powder Monkey | 12 | Lights a fuse, then Boom (8 plus 2d6), then runs. Kill it in the fuse turn |
| Drowned Sailor | 26 | Rise Again: heals itself once when low |
| Jellyfish | 12 | Pack of 3: small stings and Venom (Rot) |
| Fog Wraith | 20 | Thicken the Fog drains 4 ink, then Chill Touch |
| Navigator | 24 | Plot a Course (+2 Balance, first turn), Tangle the Lines (Barnacle Bind) |
| **Elite** Smuggler Queen | 65 | Gilded Cutlass, Counting House (block), Jeer (Mock); calls a Smuggler at half health. Fights with a Cutpurse |
| **Elite** Phantom Quartermaster | 60 | Cold Ledger drains 6 on turn 1, Audit (copies your last action), Short Hands (Barnacle Bind) |
| **Elite** Brine Hag | 62 | Curse of Rot, Seaweed Snare (Bind), Barnacled Nails, Brine Broth (heals). Fights with a Jellyfish |
| **Boss** The Drowned Admiral | 105 | Raise the Flag (+2 Might all fight), Broadside, Ghostly Hull, Anchor Chain (Bind), Tolling Bell (drains 5); at half health Raise the Crew (summons a Drowned Sailor) |

Encounters ("Reach 1-8"): Smuggler + Lookout; Reef Crab; 3 Jellyfish; Moray Eel + Cutpurse; 2 Powder Monkeys + Smuggler; 2 Drowned Sailors; Fog Wraith + Navigator; 2 Smugglers + Lookout. Elites ("Reach Elite 1-3") as above. The alignment fight (Elizabeak and Bill) stays the same in every chapter.

Chapter 2 pulls only from these pools; the Act 1 pool is not used there. Bounties in chapter 2 post the Reach elites.

## Act 3: the Edge of the Map (proposed, not built)

Storm, volcano, the deep, the Pirate King. Bigger numbers and the first new mechanics. Aim: 12 regulars, 3 elites, 1 boss.

New mechanic hooks to build first (each is small):
- **Enrage** passive: gains Might every turn it isn't hit. Rewards burst.
- **Thorns** that scale: Spines already exists; make a bigger version for elites.
- **Armoured** passive: ignores the first hit each turn (like a shell layer, one per turn).
- **Splitter**: when killed, leaves a weaker copy (uses SUMMON on death).
- **Ink Eater**: gains block for each ink you hold.
- **Tide**: a move that changes every turn on a fixed cycle shown in advance (the Gunner pattern with real stakes).

Proposed regulars (identity, hook):
1. Storm Petrel: flock of 4, tiny hits, Might on the last one standing
2. Lava Crab: Armoured, burns (Rot)
3. Magma Imp: Enrage
4. Deep Angler: Ink Eater, lures you with Distract
5. Tide Witch: Tide cycle (block, curse, strike)
6. Pirate King's Marine: heavy ATK plus Balance block
7. Cannon Crew (2 dice enemies): synchronised Volley after a shared count
8. Kraken Tentacle: pack of 3, each Binds a different slot; the head is the elite
9. Siren: DRAIN then Mimic
10. Reaper's Crow: Heal itself from your damage
11. Anchor Golem: Turtle Shell and Thorns
12. Shipwreck Ghoul: Splitter

Proposed elites: **Kraken Head** (with 3 tentacles), **Calypso** (cycles Rot, Bind, Mock, heals), **The Warden of the Volcano** (Armoured and Enrage).

Proposed boss: **The Pirate King**, three phases at 100 / 60 / 30% health, each switching his move table and summoning a Marine. He is the run's final fight, so he should use every system once.

## Art

New cast (14 Act 2, about 16 Act 3) goes through `docs/art/enemy-pipeline.md`. Order: the Act 2 elites and boss, then the regulars. The Act 2 regulars that share a body (Smuggler, Lookout, Cutpurse, Navigator) can be one "crew" kit with different hats, as the pipeline suggests.

## Open questions for Jared

- ~~Chapter scaling~~: removed, numbers are hard-coded.
- Does Act 3 want to go darker and stranger, or stay comic-adventure?
- Which of the Act 3 mechanics are worth building first?
