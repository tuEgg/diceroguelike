# Slay the Spire enemies, act by act, and what to borrow (v0.4)

Research for the v0.4 enemy pass, 2026-11-28. The rules for this pass: Act 1 stays mostly as it is, new mechanics start in late Act 1 and Act 2, Act 3 (the last act, ending at the Pirate King) gets darker and stranger, and every enemy's stats are hard-coded, with no chapter scaling.

Read with `analysis-archetypes.md` (the seven builds), `enemies-act2-3.md` (the Reach cast and the Act 3 proposal) and `principles.md`.

**Sources and confidence.** StS1 facts come from the wiki (slaythespire.wiki.gg) and are reliable. HP figures are Ascension 0 and approximate. StS2 is in early access (since March 2026). Its wiki pages blocked automated reads, so the StS2 facts come from guide sites (allthings.how, gamerblurb, bloxodes), which sometimes disagree and may be out of date after patches. Where they conflict, this doc says so.

---

## 1. Slay the Spire 1, act by act

### How StS teaches

- **Easy pool first.** The first 3 fights of Act 1, and the first 2 of Acts 2 and 3, come from a "weak" encounter list. Each act opens with plain bodies before the gimmicks arrive.
- **Hallway teaches, elite tests, boss combines.** A mechanic shows up mildly on a regular enemy, an elite then makes it hurt, and the boss mixes two or three ideas. Examples: Cultist's Ritual leads to the Gremlin Nob and Lagavulin clocks. Slimes splitting leads to the Slime Boss. Sentries' Dazed leads to Hexaghost's Burns.
- **Elites are optional and visible on the map.** You choose when you're ready for one. That is the biggest single fairness valve in the game.
- **The boss is shown at the start of the act,** so you can draft toward it (for example, take AoE before Act 3 if you know Awakened One is coming).
- **No act scaling.** Every enemy has its own stats. The jump is roughly 1.5 to 2x HP per act for regulars, and more for elites and bosses. This matches the plan to hard-code per enemy.

| | Act 1 (Exordium) | Act 2 (City) | Act 3 (Beyond) | Act 4 |
|---|---|---|---|---|
| Regular HP | 10-55 | 25-120 | 30-200 (Transient 999) | n/a |
| Elite HP | 40x3 to 110 | 140-165 (or a trio of ~50) | 180-500 | Shield 110 + Spear 160 |
| Boss HP | 140-250 | 280-420 | 300 (+300) to 456 | Heart 750 |

### Act 1: Exordium. "Can your deck deal damage and block a big hit?"

**Regulars and what each teaches**
- **Jaw Worm, Cultist** (easy pool). Jaw Worm: attack, block, Bellow (Strength). Cultist does nothing on turn 1, then gains 3 Strength every turn (Ritual): **a scaling clock**, the first lesson that slow decks lose.
- **Louses.** Curl Up gives Block the first time they're hit, which teaches that a lot of small hits beat a reactive shield. One louse grows its Strength, the other applies Weak.
- **Slimes.** Large slimes split at half HP into two medium slimes, each with the large one's current HP. A big hit that drops it far below half before the split means the children start smaller. Slimes also put Slimed (a junk card) in your deck. This is **the first status card**.
- **Fungi Beast** applies Vulnerable to you when it dies (death triggers). **Looter** steals gold and flees on turn 3 or 4 (urgency). **Blue/Red Slaver** apply Entangle (you can't play attacks for a turn). **Gremlin Gang** is a pack of small gremlins, a pressure test for single-target decks.

**Elites (one of three, all built around a clock)**
- **Gremlin Nob** (~84 HP). Turn 1 Bellow: gains Enrage (+2 Strength every time you play a Skill) and does nothing else, which is a free turn for you. After that, heavy hits and Skull Bash (Vulnerable). **Lesson: race it, don't turtle.** It punishes skill-heavy and block-heavy decks, and rewards front-loaded attacks. Notoriously the run-ender for an early Silent.
- **Lagavulin** (~110 HP). Starts asleep behind 8 Metallicize (Block every turn). It wakes after 3 turns or when it takes HP damage. Awake, it alternates 18-damage hits with Siphon Soul (-1 Strength, -1 Dexterity, for the whole fight). **Lesson: set up while it sleeps, then burst.** Its debuff is permanent for the fight, so every turn awake costs more.
- **3 Sentries** (~40 each). They alternate Beam (damage) with Bolt (2 Dazed into your discard), offset so one is always doing each, and each has 1 Artifact. **Lesson: statuses clog your hand; AoE or a fast kill order wins.**

**Bosses**
- **Slime Boss** (140). Big telegraphed Slam, Goop Spray (Slimed cards). Splits at half HP into two large slimes. Burst the threshold.
- **The Guardian** (240). Mode Shift: after taking 30 damage it switches to Defensive Mode, with Block and Sharp Hide (3 damage back per Attack played). The threshold grows by 10 each cycle. It teaches pacing: hit hard in offence mode, stop attacking with many small hits in defence mode.
- **Hexaghost** (250). Turn 2 Divider deals 6 hits of (your HP / 12 + 1), so it scales with your health. Sear adds Burns (damage at end of turn if held), and Inferno upgrades every Burn. It's a status-escalation fight on a fixed cycle you can read.

### Act 2: The City. "Can your deck handle more than one problem at once?"

The theme is **target priority and disruption**. Healers behind tanks, minions, multi-hit and card restrictions.

**Regulars**
- **Byrds** (~28 each, in packs of 3). Flying 3: they take 50% damage, and each hit removes a stack. At 0 they fall, stunned, and take full damage. **Rewards multi-hit, punishes one big hit.**
- **Chosen** (~97). Hex: every non-Attack card you play shuffles a Dazed into your draw pile. It punishes skill and power decks with clog rather than damage.
- **Centurion + Mystic.** The Mystic heals and buffs, and the Centurion blocks for it. Teaches kill order.
- **Snecko** (~117). Confused: your cards' costs are randomised. It wrecks careful curves and favours cheap, flat decks.
- **Snake Plant** (~77). Malleable: gains Block every time it's hit, and the amount rises with each hit. Punishes multi-hit, and is the counterweight to Byrds.
- **Shelled Parasite** (Plated Armor 14), **Spheric Guardian** (Barricade: its Block never decays, 40 starting Block, Artifact 3) and **Mugger** (a gold thief, like Looter).

**Elites**
- **Gremlin Leader** (~144). Summons gremlins and gives them Strength and Block (Encourage). Kill the leader and the rest flee. A focus-fire puzzle.
- **Book of Stabbing** (~162). Multi-Stab: the number of hits grows every use. Painful Stabs: every unblocked attack adds a Wound to your deck. A defence check.
- **Slavers trio**: Blue and Red (Entangle) plus the Taskmaster, who adds Wounds. A clog and lockout check.

**Bosses**
- **Bronze Automaton** (300). Two Bronze Orbs each take one of your cards (Stasis) until the orb dies. Hyper Beam is a telegraphed ~45 hit, after which it is stunned for a turn. Teaches killing the small thing for your stuff back, and blocking on cue.
- **The Collector** (282). Summons Torch Heads, and turn 4 Mega Debuff (Weak, Vulnerable and Frail, 3 each). A minion and tempo test.
- **The Champ** (420). Taunt (Weak and Vulnerable), Defensive Stance (Metallicize). At half HP, Anger removes his debuffs and he gains lots of Strength, then Execute. A phase change that punishes any deck that can't finish.

### Act 3: The Beyond. "Does your deck have an answer to the weird stuff?"

Every regular is a puzzle with a rule. This is where StS goes strange, and it is the model for our Act 3.

**Regulars**
- **Darklings** (3 bodies, ~50 each). Each revives at half HP unless all three die in the same turn. Wants AoE. The most-cited unfair fight for single-target decks.
- **Orb Walker** (~93, +3 Strength every turn, Burns) and **Spiker** (Thorns that grow every time it buffs). Clocks for slow decks, and Thorns for multi-hit.
- **Exploder** (explodes for 30 after 3 turns, then dies) and **Repulsor** (Dazed). Countdowns.
- **Writhing Mass** (160). Reactive: its intent changes every time it's hit. Malleable. Implant adds a Parasite curse that costs max HP if removed later. Reading intents stops working, which is the strangest fight in the game.
- **Transient** (999 HP). Fading: it dies by itself after 5 turns. Its attacks grow by 10 each turn, and Shifting means damage taken lowers its Strength for the turn. **You survive it, you don't kill it**, so it rewards defence and punishes glass cannons.
- **Maw** (300, multi-hit that grows), **Spire Growth** (Constrict: damage to you every turn), **Jaw Worm horde**.

**Elites**
- **Giant Head** (500). Slow: it takes 10% more damage for each card you played this turn. After a few turns, It Is Time grows every turn. It rewards playing many cards per turn and a fast kill.
- **Nemesis** (~185). Intangible every other turn (all damage becomes 1). Heavy Scythe, plus Burns. Punishes one-big-hit decks that hit on the wrong turn; rewards planning around a telegraph.
- **Reptomancer** (~185). Summons daggers that hit hard and die. A target priority and AoE check.

**Bosses**
- **Awakened One** (300, then reborn at 300). Curiosity: gains Strength every time you play a Power. Phase 2 removes its debuffs and starts over at full HP. Punishes power-heavy setup decks and slow decks.
- **Time Eater** (456). Time Warp: every 12 cards you play ends your turn and it gains Strength (the counter is visible). At half HP it heals and cleanses once (Haste). Punishes card-spam (Shiv) decks.
- **Donu and Deca** (250 each, Artifact 2). Donu buffs both with Strength, Deca blocks both and adds Dazed. Kill order, and statuses again.

### Act 4: the Heart. "Is your deck complete?"

- **Spire Shield and Spire Spear.** You're Surrounded: an attack from behind does 50% more, and you turn to face whichever you last hit. The Shield removes Strength or Focus, the Spear adds Burns. It tests targeting.
- **Corrupt Heart** (750). Invincible: it loses at most 300 HP a turn. Beat of Death: 1 damage to you for every card played. Debilitate (Weak, Vulnerable and Frail, plus 5 different status cards), Blood Shots (multi-hit), and +Strength every cycle. One fight that checks damage, defence, scaling and status handling together. Beat of Death is brutal on Shiv decks, a known sore point.

---

## 2. Slay the Spire 2 (early access, thin data)

The act structure has changed. **Act 1 has two variants** (Overgrowth or Underdocks, picked per run), then **Act 2 is the Hive** and **Act 3 is Glory**. Each act still has three possible bosses, one per run. Guide sites list about 108 enemies. Act 2 and 3 regulars are poorly documented so far.

| Act | Elites (key mechanic) | Bosses (key mechanic) |
|---|---|---|
| **1: Overgrowth** | **Byrdonis** (~82): multi-peck, gains Strength at the end of every turn (the plain clock elite). **Phrog Parasite** (~62): Infect adds status cards, then 4-hit Lash; spawns more enemies on death. **Bygone Effigy** (127): sleeps, then wakes into big Slashes. Sources disagree on the details: one says it takes more Attack damage per card you play that turn (Slow). | **Vantom** (173): 9 Slippery charges, each turning a hit into 1 damage; a big hit shuffles in 3 Wounds. **Ceremonial Beast** (252): stunned at a threshold and loses its Strength, then phase 2 Ringing (you may play only one card a turn). **Kin Priest + Followers**: followers buff and attack, and flee when the priest dies. |
| **1: Underdocks** | **Phantasmal Gardener** (~28 each, group): each one's move depends on its position in the line, and they gain Block the first time they're damaged each turn. **Skulking Colony** (75): Hardened Shell caps the HP it can lose per turn; its attacks add statuses. **Terror Eel** (140): heavy hits; stunned the first time it drops below about half HP. | **Lagavulin Matriarch** (222): StS1's elite promoted to boss. Asleep with Plating for 3 turns, then drains your Strength and Dexterity. **Soul Fysh** (211): Beckon cards cost you 6 HP if held at end of turn. **Waterfall Giant** (250): builds Steam every turn; when killed it is stunned and invulnerable for a turn, then explodes for the stored amount. |
| **2: Hive** | **Decimillipede**: linked segments that revive while others live. **Entomancer**: every Attack that hits it adds Dazed to your draw pile (punishes multi-hit). **Infested Prism**: Vital Spark gives *you* energy on your first attack each turn, a helpful enemy mechanic. | **The Insatiable** (321): Sandpit, a 4-turn countdown to instant death; cards that extend it cost more each time. **Knowledge Demon** (379): each curse makes you **choose** one of several penalties. **Kaiser Crab** (two claws, ~195 each): back attacks; if one claw dies, the other gets 5 Strength and 99 Block that turn. |
| **3: Glory** | **Knight trio** (Flail, Spectral, Magi): the Spectral Knight's debuff "breaks your deck" but players find it turns into a buff once understood. **Mecha Knight** (Artifact, big hits). **Soul Nexus** (Weak and Vulnerable on hit). | **Doormaker**: kill the Door; he is stunned, then retreats into a new Door with 20 more HP. **The Queen + Amalgam**: Chains of Binding (of your first 3 draws each turn you may play only one); huge debuff stacks. **Test Subject #C10** (100, then 200, then 300): revives twice; phase 1 gains Strength per Skill, phase 2 adds Wounds on unblocked damage, phase 3 Intangible every other turn plus Burns. |

**Trends in StS2 worth noting**
1. **Player choice inside a punishment** (Knowledge Demon). Each deck picks the curse that hurts it least, so the mechanic is fair by design.
2. **Helpful enemy mechanics** (Infested Prism's energy, the Spectral Knight's debuff that becomes a buff). The fight has a trick to learn rather than just a tax.
3. **Per-turn caps and thresholds** (Skulking Colony, Terror Eel, Ceremonial Beast). Pacing puzzles: overkill is wasted and the timing of a threshold matters.
4. **Death isn't the end** (Waterfall Giant, Doormaker, Test Subject, Phrog Parasite). The kill turn becomes a puzzle.
5. **Old elites as new bosses** (Lagavulin Matriarch). Familiar enemies return bigger, a cheap way to reuse art and teaching.
6. **Position matters** (Gardener, Kaiser Crab back attacks). The enemy line is part of the board.
7. **Hard lockouts are rarer, and boss-only** (Ringing, Chains of Binding).

---

## 3. Which decks struggle and which shine

Archetypes are from `analysis-archetypes.md`: **Ink** (full ink), **Might** (infinite might, thin bag), **Valleys**, **Coins** (coin swarm), **Heavy** (heavy hitters), **Fortress**, **Align** (alignment extremes). StS mechanics also imply some new axes:
- **Wide** (many dice or hits a turn, mostly Coins)
- **Tall** (few huge dice, mostly Heavy)
- **Burst** (lots of damage in the first slots of a turn)
- **AoE** (damage to every enemy). **We have almost none** (Captain's Ledger, Rusty Rudder's random hit). That is a real gap; see section 5.
- **Cycle** (redraw and thinning, which shrug off junk dice)

| Mechanic (StS source) | Our version | Struggles | Shines | Unfair risk and how StS softens it |
|---|---|---|---|---|
| Scaling clock (Cultist, Byrdonis, Orb Walker) | Permanent Might each turn | Fortress, slow Ink | Heavy, Burst, Valleys | Low. Universal pressure; StS gives a free first turn (Ritual turn) |
| Punish a play type (Nob, Chosen, Awakened One, Test Subject) | **Grudge**: Might per Block die played | Fortress | Heavy, Might, Burst | High vs one build. StS keeps it on optional elites, and the punished card type is still playable |
| Flying / Slippery (Byrd, Vantom) | **Aloft**: halves each die; 4 hits in a turn ground it | Heavy, Tall | Coins, Wide | Medium. Grounding is a stun plus full damage, so tall decks get a window |
| Reactive Block (Louse, Snake Plant, Gardener) | **Clam**: Block on the first hit each turn | Coins, Wide | Heavy (lead with the big die) | Low. It's an ordering puzzle |
| Thorns (Spiker, Guardian Sharp Hide) | **Spines** that grow | Coins, Wide | Heavy, Fortress (Block soaks thorns) | Medium. Keep the damage per hit small and visible |
| Status cards (Slimed, Dazed, Wound, Burn) | **Junk dice** in your bag for the fight | Might (thin bag clogs), Coins (hand spots) | Ink (redraw), Cycle, big bags | Medium. StS's junk can be exhausted or played away; ours should go overboard when played |
| Steal a card (Automaton's orbs) | **Impound**: a Strongbox holds your biggest die | Heavy, Might | Wide, Coins, Burst (kill the box) | High for a 7-die bag. The orb is low HP and gives the card back |
| Split at threshold (Slime Boss) | **Split** at half HP with current HP | Coins (chip damage) | Heavy, Burst | Low |
| Threshold stun (Terror Eel, Ceremonial Beast, Hyper Beam) | **Fuse / Brace**: enough damage before it acts cancels the move | Fortress, slow Ink | Heavy, Burst, Ink (move its marker later) | Low. Native to our timeline |
| Slow (Giant Head, Bygone Effigy?) | **Brittle**: +1 damage per die per die already played this turn | Heavy, Tall | Coins, Wide | Low. A place for Coins to shine |
| Card counter (Time Eater, Beat of Death) | **Hourglass**: every 10 dice played ends your turn | Coins, Wide | Heavy, Tall | High vs Coins. The counter must be visible; boss or elite only |
| Fading (Transient) | **Ghost ship** that sinks after 5 turns | Glass cannons (Heavy with no Block) | Fortress | Medium. The goal changes from kill to survive; say so on the intent |
| Intangible (Nemesis, Test Subject) | **Phasing**: every other turn each die deals 1 | Heavy, Tall | Fortress, Ink (timeline), Coins | Medium. Alternating and telegraphed |
| Reactive intent (Writhing Mass) | **Restless**: rerolls its intent when hit | Ink (rewrite wasted), Fortress (can't plan) | Burst (hit it before it acts to swap a bad intent) | Low if it's rare |
| Mind games on costs (Snecko) | **Mist**: your dice are face down until placed | Valleys, Heavy (slot thresholds) | Ink (reveal), Coins | Medium. One turn only |
| Revive unless together (Darklings, Decimillipede) | **Choir**: bodies rise unless all die in one turn | Everyone without AoE (all of us now) | AoE (doesn't exist) | **Too high today.** Skip until AoE exists |
| Per-turn cap (Heart, Skulking Colony) | **Ironbound**: loses at most N a turn | Burst, Heavy | Fortress, steady builds | Medium. Final boss only |
| Choose your penalty (Knowledge Demon) | **Bargain**: pick one of 3 curses | Nobody much | Everyone (each picks its own least-bad) | Built-in fairness. Use it to soften a boss |
| Death detonation (Waterfall Giant, Exploder) | **Fire ship**: explodes for its stored heat the turn after it sinks | Glass cannons | Fortress, timing | Low. Telegraphed |
| Hold-and-hurt (Burn, Beckon) | **Ember** dice: damage if still in hand at end of turn | Few-play builds (Kraken's Grasp), Heavy | Coins, Cycle, Ink (redraw) | Medium |
| Ink pressure (no direct StS analogue; Hex is closest) | **Ink Eater**: Block per ink you hold when it acts | Ink hoarders (Guerrilla Coin, Assassin) | Spenders (Deepdiver), no-ink builds | Low |
| Alignment check (none in StS) | **Judge**: takes more per die at extreme alignment | Middling alignment (mild) | Align | Low. Align has no other place to shine |
| Max rolls punished or rewarded (none in StS) | **Siren**: each max you roll heals it 2 | Coins (d2s max half the time), Heavy | Valleys | Low. Valleys has no foil today |

### How StS keeps punishers fair (and what we should copy)

1. **Optional and visible.** Elites are chosen on the map and the boss is shown at the start of the act. Our map shows elites. **Show the chapter boss at the start of the chapter** if it isn't already, so a Fortress player can see the Bosun-style punisher coming.
2. **A tax, not a lock.** Nob doesn't stop Skills, it makes them expensive. Our version: Grudge counts Block dice, it never forbids them.
3. **The out is already in your deck.** Every StS punisher has an answer that any deck owns (block the beam, kill the orb, stop playing Powers). Ours: kill the Strongbox, ground the Albatross with three hits from anything, redraw junk with ink.
4. **Counters are on screen.** Time Eater's count, Guardian's Mode Shift threshold, Fading turns. Our amount buffs already show a number on the icon, so counters are nearly free.
5. **Hard counters are boss-only, and soft for regulars.** A hallway fight that one build can't win is the worst kind of unfair, because you can't route around it.
6. **Variance.** One of 3 elites and 1 of 3 bosses means no build meets its nemesis every run. We have 1 boss per chapter, so the boss must be broad, not a punisher.

**Where StS failed to be fair (to avoid):** Darklings and Reptomancer vs no-AoE decks, Beat of Death and Time Eater vs Shiv, Writhing Mass's Implant (a permanent run penalty from one hallway fight), Snecko on an expensive deck, and Nob for an early Silent. The pattern: **one build fully stopped, in a fight you couldn't avoid or with damage that lasts past the fight.**

---

## 4. Mechanic families to borrow, in our terms

Our levers: **plays** (the real limit, `principles.md`), a **6-die hand** rolled on deal, **slots** built from pips with a place bonus, the **timeline** (each enemy acts after slot N), **ink** (12 cap: reveal 2, reroll/redraw 3, move a marker 3, rewrite 6), the **bag** (Overboard already removes dice for the fight), and **alignment**.

HP bands assume hard-coded stats at roughly **1.5x per act**: Act 1 as now (regulars 6-28, elites 55-70, boss 125); Act 2 regulars about 20-45, elites 90-105, boss about 170; Act 3 regulars 35-70, elites 130-160, Pirate King about 250 over three phases. This roughly matches StS's jump between acts and today's +50% chapter scaling, so the **Reach cast needs its numbers multiplied when chapter scaling goes** (about 1.5x HP, +3 to attack and block bonuses), or chapter 2 gets easier overnight.

Move notation: `2d6+4` = `dice_amount 2, dice_value 6, bonus 4`. Text in quotes is proposed in-game text (short, per the game text rule).

### Act 1: the scaling elite Jared asked for

**The Bosun** (elite, HP 66). Gremlin Nob, translated. *Changed 2026-12-03 (F422): Grudge is once a turn and Bellow is +1; the per-die version reached +10 Might by turn 3.*
- Passive **Grudge**: "Gains 1 Might whenever you play a Block die." Permanent Might stacks (`duration: -1`). Builders count as played (F238), so a Block die that builds a slot counts too.
- Turn 1 **Bellow** (`use_trigger: FIRST`): BUFF itself 2 permanent Might and nothing else. This is Nob's free turn: it tells the player "hit me now".
- **Belaying Pin** `2d6+4` ATK (weight 45). **Lash** `3d4+2` ATK, `timing: last` (weight 35). **Brace** `2d4+4` BLK (weight 20), so it isn't a pure race.
- **Counter-play:** race it in 3-4 turns; take a hit instead of placing a small Block die; play Block only against Lash. Ink can push its marker later so a big hit lands after your attack slots.
- **Shines:** Heavy, Valleys burst, Might. **Struggles:** Fortress. Ink can only delay it, not stop it.
- **Why Grudge, not a plain clock:** a decision beats a timer. In Act 1 nobody has a Fortress engine yet. Everyone holds starter Block dice, so "don't block, race it" is a lesson for every build, which is exactly Nob's role. It also pushes players to draft damage early, as Jared wants.
- **Teach it first:** a hard-pool Act 1 regular with a small Grudge, the **Brawler** (HP 26: Haymaker `1d6+4`, Grudge on 1 Might). The player meets the rule cheaply before the elite tests it.
- **Option B (Lagavulin), the Sleeping Figurehead** (HP 80): starts with 14 kept Block (Turtle Shell), "Asleep" for 2 turns or until it loses HP, then alternates `3d6+6` with Barnacle Bind. This teaches "set up, then burst". It's good, but "don't hit it" is a fiddlier lesson. Save it for an Act 2 regular or the Act 2 boss's Act 1 echo.

### Act 2 (the Reach): new mechanics, mostly retrofitted onto the built cast

Retrofits are cheaper than new enemies (no new art), and the Reach is already built from existing mechanics. These add one rule each.

**1. Fuse (threshold interrupt). Powder Monkey retrofit.** Native to our timeline, so it goes first.
- "Fuse: 6 damage before it acts puts it out." If its HP drops by 6 before its point on the track, the Boom is cancelled (it's stunned and then runs).
- Teaches that **slot order versus the enemy's point matters**: put attack slots before its marker, or move the marker later with ink (3).
- **Shines:** Heavy, Burst, Ink. **Struggles:** Fortress (it can just block the 8+2d6, which is fine).
- Elite version: **the Moray Matriarch** (HP 95), the Terror Eel. Stunned the first time it falls below half HP, so a big turn through the threshold buys a free turn.

**2. Junk dice. Brine Hag, then the Drowned Admiral.** StS uses statuses in every act; we have none.
- **Seaweed** (generic d2 that rolls 0, can't build a slot, Overboard): "Does nothing. Play it to throw it overboard."
- Brine Hag gets **Kelp Snare**: "Adds 2 Seaweed to your bag." The Drowned Admiral's **Barnacle Shot** `2d6+3` adds 1 Seaweed per hit that isn't blocked (Book of Stabbing's Wounds: block well or clog).
- Teach on a regular first: the **Kelp Tangler** (HP 28: Snare, Slap `2d4+2`).
- **Counter-play:** redraw with ink (3), play it away (it costs a play), or just carry a big bag.
- **Shines:** Ink, Cycle, big bags. **Struggles:** Might (thin bag), Coins (hand spots).
- **Rule:** junk always leaves at fight end, the same as Overboard. Never a run curse (see section 5).

**3. Aloft. A new regular: the Albatross** (HP 32, a pair in some encounters).
- "Aloft: Takes half damage from each die. Four hits in a turn knock it down." Knocked down: stunned 1 turn, full damage, Aloft returns when it acts again.
- **Dive** `2d4+3` ATK, **Ride the Wind** `1d4+3` BLK.
- **Shines:** Coins, Wide. **Struggles:** Heavy, Tall. The out for tall decks is any three dice, including coins, then the big die on the grounded turn.

**4. Clam. Reef Crab retrofit** (it keeps its block between turns today).
- "Clam: Gains 6 Block the first time it's hit each turn." The counterweight to the Albatross.
- **Shines:** Heavy (open with the big die and the Block absorbs only what follows). **Struggles:** Coins and Wide, unless they bait it with a coin first. That makes it an ordering puzzle for every build.

**5. Impound. Phantom Quartermaster retrofit** (the Bronze Automaton orb).
- **Impound** (`use_trigger: FIRST`): summons a **Strongbox** (HP 18, no moves, `timing: last`). "Holds your biggest die. Break it to get the die back."
- **Shines:** Wide, Burst. **Struggles:** Heavy, Might.
- **Fairness:** it takes your biggest die, not your only one, and the box is low HP. If the bag is under 8 dice it takes the second biggest. This is the most build-targeted idea here, so keep it to one elite.

**6. Ink Eater. Fog Wraith or Cutpurse retrofit, or a new Cuttlefish** (HP 30).
- "Ink Sac: Gains 1 Block per ink you hold when it acts."
- Hoarding ink (Guerrilla Coin, Assassin) feeds it; spending ink before its point starves it. Cheap, readable, and Full ink's first foil that isn't a Drain.

**7. Split. A new regular: the Man o' War** (HP 44).
- "Splits in two at half health." Each child gets its current HP; the Slime Boss rule.
- **Shines:** Heavy, Burst: a big hit through half leaves small children. **Struggles:** chip damage.
- This replaces "Splitter on death" from the brief (see the verdicts below).

**8. Spines that grow. A new regular: the Sea Urchin** (HP 30).
- Bristle: "+1 Spines" (permanent, stacks), alternating with `2d4+2`.
- **Shines:** Heavy, Fortress (Block soaks thorns, since Spines deals ATK damage to you through `process_action`). **Struggles:** Coins, Wide.

**9. Tide preview. Navigator retrofit.** Its intent shows the next two moves (fixed cycle). This is the Corsair Gunner pattern with the future visible.
- **Shines:** Ink (plan rewrites two turns out), Fortress (bank Block for the big turn).
- It needs UI (a second, faded intent tag), so it's lower priority.

**Act 2 elite slot:** one elite should be a **Wide versus Tall check** without a punisher, the Byrd/Snake Plant pair. **The Reef Warden** (HP 100) has Clam, and fights with two Albatrosses. Both kinds of deck get a solvable problem in the same fight.

### Act 3 (the Edge of the Map): darker and stranger

Act 3 regulars should each have a rule, the Beyond model. Tone: the map's edge, where the sea stops behaving. Drowned things, wrong stars, the Pirate King's pact with the deep.

**1. The Grey Galleon** (Fading; regular-elite hybrid, HP 300, effectively unkillable).
- "Sinks after 5 turns." Attacks grow each turn: `2d6+4`, then +6 per turn. Shifting: "Each hit lowers its next attack by 1."
- The goal is **survive**, the one fight where Fortress is the best build. The intent tag should say "Sinks in N".
- **Shines:** Fortress. **Struggles:** glass-cannon Heavy. Damage still helps through Shifting, so every build has a plan.

**2. Mist. A new regular: the Mist Wight** (HP 40).
- "Mist: Your dice are face down until placed." Lasts one turn, every third turn.
- **Ink** reveal shows faces (reuse reveal: 1 ink per die?).
- **Shines:** Ink, Coins (small dice, low stakes). **Struggles:** Valleys and Heavy (slot thresholds need known pips).
- The strangest-feeling idea here, and cheap to telegraph: the intent is an eye with a cloud.

**3. Restless. A new regular: the Thing in the Net** (HP 55).
- "Restless: Changes its move when hit." Hitting it **before** its point rerolls a bad intent: a free rewrite for attack builds, a twist on Writhing Mass that fits our timeline.
- **Shines:** Burst. **Struggles:** Ink (rewrites wasted), Fortress (can't plan Block).
- No Implant.

**4. Embers. The Warden of the Volcano** (elite, HP 150; was in the proposal).
- **Cinder Spit** adds 2 **Ember** dice. Ember: "If it's in your hand at the end of your turn, take 3 damage." Plus a clock (+1 Might per turn).
- Embers force plays, so builds with few plays (Kraken's Grasp) feel it, while Coins and redraw shrug it off.

**5. The Fire Ship** (regular, HP 45; Waterfall Giant and Exploder).
- "Stores 4 heat a turn. When sunk, explodes next turn for its heat." The kill turn is a choice: sink it early while the heat is low, or kill it and then block.
- **Shines:** Fortress, Burst. **Struggles:** slow decks.

**6. Phasing. The Drowned Knight** (elite, HP 140; Nemesis).
- "Ghostly: Every other turn, each die deals 1." Its big Scythe `3d6+8` lands on the solid turns.
- **Shines:** Fortress (block the solid turns), Ink (move its marker), Coins (1 per die adds up). **Struggles:** Heavy on ghostly turns. Always telegraphed.

**7. The Hourglass. Calypso** (elite, HP 135; Time Eater).
- "Every 10 dice you play, your turn ends and she gains 2 Might." Visible count on her icon. Her moves cycle Rot, Bind and Mock as proposed.
- **Shines:** Heavy, Tall. **Struggles:** Coins. That's intended: Coins shines against the Albatross and the Brittle Idol.
- **Alternative,** if a coin-swarm punisher feels too pointed: **Bargain**, the Knowledge Demon. Each curse is "Choose: -1 play next turn / 2 Seaweed / lose your ink / take 6". Every build picks its least-bad, and it needs a choice popup.

**8. The Brittle Idol** (regular, HP 60; Giant Head's Slow).
- "Brittle: Each die deals 1 more for each die you've played this turn." This is Coin swarm's place to shine; Act 3 is when that build is built.
- Plus an "It Is Time" countdown attack that grows.

**9. The Sea's Judge** (regular or elite, HP 70; no StS analogue).
- "Respects conviction: Takes 2 more from each die while your alignment is below 20 or above 80."
- Alignment gets somewhere to shine, at no cost to other builds.

**10. The Siren** (regular, HP 40; the proposal had DRAIN then Mimic).
- Add "Charmed: Heals 2 for each max you roll." Valleys gets a fight it wins and Coins one it hates.

**The Pirate King** (boss, three phases at HP 100 / 80 / 70). "Uses every system once" risks Heart-style debuff soup. **One new idea per phase**, each a test of something taught earlier:
- **Phase 1, the Captain.** Impound (Strongbox), plus Marines (summon). Tests kill order, taught in Act 2.
- **Phase 2, the Pact.** Below 60%: Tide preview, plus Mist every other turn, plus Kelp/Barnacle junk. Tests reading and redraw.
- **Phase 3, the Damned.** Below 30%: "Ironbound: Loses at most 30 a turn," plus +2 Might per turn. Tests sustain and defence.
- Phase changes clear his debuffs and summon a Marine. A phase change is a new move table, which is the one big engine change the boss needs (hook 5).
- **Not:** Beat of Death (1 damage per die played would erase Coins) or Hourglass (already Calypso's).

### Verdicts on the brief in enemies-act2-3.md

| Brief idea | Verdict |
|---|---|
| **Enrage** (Might each turn it isn't hit) | **Reshape.** "Not hit" rarely happens: almost every deck attacks every turn, so it tests nothing. Use **Grudge** (Bosun) for the punish and a plain **Might clock** (Cultist/Byrdonis) for pressure. |
| **Thorns that scale** | **Keep**, as the Sea Urchin (Act 2) and on the Anchor Golem. Grows by 1 a turn, never by hit count. |
| **Armoured** (ignore the first hit each turn) | **Cut, merge into Aloft and Clam.** It's a flat tax on Tall that Aloft does better: Aloft has a state change and a reward window. If kept, elite-only. |
| **Splitter** (weaker copy on death) | **Reshape to split at half HP** (Slime Boss). An on-death copy only makes the fight longer; the threshold split rewards a big hit. |
| **Ink Eater** (Block per ink held) | **Keep, Act 2.** Small, readable, and a foil for ink hoarding. |
| **Tide** (fixed cycle shown in advance) | **Keep, but the value is the preview UI.** `ordered` cycles already exist (Gunner). Showing the next move is the new part. Navigator first, then the Pirate King's phase 2. |
| Proposed Act 3 list | Keep Lava Crab (as Clam plus Rot), Magma Imp (Might clock), Deep Angler (Ink Eater), Tide Witch, Marine, Cannon Crew (synced count = Fuse in reverse), Siren (plus Charmed), Anchor Golem, Kraken Tentacles. **Change** Storm Petrel (a pack with Might on the last one = fine as is), Shipwreck Ghoul (Split, not Splitter), Reaper's Crow (healing from your damage = Ink-style lifesteal; keep it small). **Add** Grey Galleon, Mist Wight, Thing in the Net, Fire Ship, Brittle Idol, Sea's Judge. |

---

## 5. Recommended introduction order (teach, then test)

| Where | Teaches (regular, mild) | Tests (elite or boss) |
|---|---|---|
| Act 1, early | As now: plain bodies, Bind, Mock, Rot, Drain, Spines, kept Block, Mimic | (none) |
| Act 1, hard pool | **Brawler** (Grudge 1) | **The Bosun** (Grudge, Bellow): a third Act 1 elite beside the Pirate Captain and Giant Conch |
| Act 1, boss | Barnacle Titan unchanged | (none) |
| Act 2, early | **Powder Monkey Fuse**, **Kelp Tangler** (junk), **Albatross** (Aloft), **Reef Crab Clam** | (none) |
| Act 2, mid | **Man o' War** (Split), **Sea Urchin** (Spines grow), **Cuttlefish/Fog Wraith** (Ink Eater), **Navigator Tide preview** | **Reef Warden** (Clam plus Albatrosses: Wide vs Tall), **Phantom Quartermaster Impound**, **Brine Hag** junk, **Moray Matriarch** (threshold stun) |
| Act 2, boss | (none) | **Drowned Admiral**: Barnacle Shot junk plus Raise the Crew. Combines junk with kill order |
| Act 3, regulars | Every regular has a rule: **Grey Galleon, Mist Wight, Thing in the Net, Fire Ship, Brittle Idol, Sea's Judge, Siren (Charmed)**, plus the proposal's Might clocks and Spines | (none) |
| Act 3, elites | (none) | **Warden of the Volcano** (Embers plus clock), **Drowned Knight** (Phasing), **Calypso** (Hourglass, or Bargain) |
| Act 3, boss | (none) | **Pirate King**: Impound, then Tide plus Mist plus junk, then Ironbound plus clock |

Every archetype gets at least one fight to shine and one to struggle by the end of Act 3:

| Archetype | Shines vs | Struggles vs |
|---|---|---|
| Ink | Fuse, Tide, Mist, junk, Phasing | Ink Eater, Restless, drains |
| Might | Bosun, Split | Junk, Impound |
| Valleys | Siren, Bosun | Mist |
| Coins | Albatross, Brittle Idol | Clam, Urchin, Calypso |
| Heavy | Clam, Split, Fuse, Hourglass | Albatross, Drowned Knight, Impound |
| Fortress | Grey Galleon, Fire Ship, Urchin, Drowned Knight | Bosun, Might clocks |
| Align | Sea's Judge | (nothing targets it, fine) |

### Engine hooks to build first (ordered by value)

1. **Reactive enemy passives on player events.** Grudge, Ink Eater, Hourglass, Brittle, Charmed. Enemy buffs already receive `combat_trigger_effects` (`on_dice_played_to_slot`, `on_die_rolled`, `on_turn_start`), so each is a buff template that checks the ctx (die type, max roll, ink held). Cheapest, and it unlocks the Bosun. **Build first.**
2. **Per-turn damage rules in `before_enemy_take_damage`.** Aloft (per-die halving plus a hit count that stuns), Clam (first hit each turn), Phasing, Ironbound (per-turn cap). The Conch's layers already do this; they need a per-turn counter reset on `on_turn_start`.
3. **Junk dice.** A move that adds temporary dice to the bag (or discard) for the fight, removed at `win_fight`/CleanUp the way `overboard_dice` is restored. A die keyword for "does nothing", plus an end-of-turn-in-hand trigger for Embers. Unlocks the biggest StS family (Kelp, Barnacle Shot, Embers, the Pirate King).
4. **HP thresholds beyond SUMMON.** Split (summon two with the current HP and remove self), threshold stun, Fuse (damage taken before `after_slot`), and **move-table swap** for phases. `use_trigger: HEALTH 50` is the start; generalise it to "HEALTH N: do X".
5. **Impound.** A Strongbox enemy that holds a die struct and returns it on death. Medium, and needed for only two enemies, so it comes last.

Not on the list: Tide preview (UI, nice-to-have), Mist (UI, Act 3 only), Bargain (a choice popup). Build them when their enemies come up.

---

## 6. What StS got wrong, or what doesn't translate

1. **Debuff soup.** Weak, Vulnerable and Frail stacked on each other (Collector, the Heart, the Queen in StS2) are numbers on numbers, hard to read and hard to show. Our debuffs are visible on the board: Bind's chain, Rot's ooze, Mock's mark. Keep it that way. **Don't add Vulnerable or Frail clones;** give each new debuff a mark on the slot or die it affects.
2. **Artifact.** It only matters because StS players apply lots of debuffs. Ours barely do (the Conch stun). Skip it.
3. **Cost-based mechanics.** Snecko's Confused, Insatiable's growing cost, the energy economy: we have plays, not costs. Translate to plays (Barnacle Bind) or to ink. And **plays are scarcer than cards**: StS draws 5 and plays most; we have a handful of plays. "Only one card a turn" (Ringing, Chains of Binding) is mild in StS and crippling for us. **-1 play is the biggest lock we should ever use**, and only for one turn.
4. **Permanent penalties from a fight.** Writhing Mass's Implant, Lagavulin's Siphon in long fights, Looter's gold theft: players remember these as unfair. Keep every enemy effect inside the fight (junk leaves, the Strongbox returns, no gold theft). This matches the Overboard rule.
5. **Packs that need AoE.** Darklings, Reptomancer, the Gremlin Gang: StS has plenty of AoE cards and they're still the most-complained-about fights. We have almost none. **No "kill together" rule until AoE exists**, and keep pack HP low. If packs grow in Act 3, add one common AoE die first (a Broadside: hits every enemy for half).
6. **HP-scaled attacks** (Hexaghost's Divider). Opaque, and it punishes the scarce healing we already have. Skip.
7. **Beat of Death** (damage per card played). It erases one build in the final fight with no way around it. Don't put a per-die tax on the Pirate King.
8. **Hiding intents.** StS's Reactive intent works because it's one weird enemy among readable ones. Our whole ink system is built on reading and rewriting intents. Restless and Mist should each appear once, with clear telegraphs, never as a general Act 3 rule.
9. **One boss per chapter.** StS spreads punishers across 3 boss options; we can't, yet. **Our bosses must be broad tests** (kill order, block timing, junk), never a single-build punisher. Keep the punishers on optional elites. If a second boss per chapter is ever added, it can be the pointed one.
10. **HP ranges** (Jaw Worm 40-44) are a cheap win StS gets right: a small random range (+/-2, seeded) stops exact kill-turn memorising. Worth adding to `enemy_copy_for_fight` when stats are hard-coded.

---

## Sources

- StS1: [Slay the Spire Wiki (wiki.gg)](https://slaythespire.wiki.gg/) for monster, elite and boss pages.
- StS2 bosses: [allthings.how, Every boss in Slay the Spire 2](https://allthings.how/every-boss-in-slay-the-spire-2-organized-by-act-and-location/)
- StS2 elites: [gamerblurb, elites guide](https://gamerblurb.com/articles/slay-the-spire-2-elites-guide-every-elite-enemy-in-each-act), [untapped.gg elites intro](https://sts2.untapped.gg/en/guides/elites-intro), [mobalytics elites](https://mobalytics.gg/slay-the-spire-2/encounters/elites)
- StS2 enemies and moves: [bloxodes enemy list](https://bloxodes.com/wiki/slay-the-spire-2/enemies), [mobalytics monsters](https://mobalytics.gg/slay-the-spire-2/encounters/monsters)
- StS2 Spectral Knight reception: [GamesRadar](https://www.gamesradar.com/games/roguelike/slay-the-spire-2-players-cant-decide-if-they-love-or-hate-the-spectral-knight-who-can-break-your-deck-but-whose-debuff-will-be-more-of-a-buff-once-you-understand-the-fight/)
