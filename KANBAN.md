# Tides of Fortune: KANBAN

> Repo: `C:\Users\Jared\Projects\TidesOfFortune`, pushed to GitHub. **Branches:** `main` = live on itch.io (tag `v0.2.1`, 2026-11-22; hotfixes become v0.2.2...), `dev` = v0.3 in progress (see CLAUDE.md). `file:line` references on open cards come from the 2026-11-15 audit and may have drifted by a few lines.
> **Work order (agreed):** 1. bug-fix batches → 2. debug menu (done) → 3. finish the world-map rework → 4. revisit intel.
> **Workflow:** Claude batches fixes into commits with a test checklist. Jared play-tests, gives feedback and approves. Nothing is merged or pushed without approval.
> **Keeping this board current:** it is updated in the same commit as the work. A card stays in its bug or debt section while open, is listed in the IN TESTING table while its batch waits for a playtest, and moves to the DONE table once Jared approves the merge.
> Audit date: 2026-11-15. Tags: **[C]** = cause seen in code, **[L]** = likely, needs repro in-game.
> Size: S (< 1 session) · M (1–3 sessions) · L (a refactor arc).

**How to use:** move cards between the columns. IDs are stable, so commits can reference them (e.g. `fix B07`).

---

## 🔥 NOW: Housekeeping (before any code)

| ID | Task | Notes |
|---|---|---|
| H11 | **Reminder for Jared:** the shop's exit door is drawn twice (it's in the room background and is also the exit object's sprite). Remove it from the background. | Jared, art |
| H09 | **itch.io playtest build** live at https://tuegg.itch.io/tides-of-fortune (v0.2.0 tagged on main 2026-11-21; Jared exports and uploads the web build). Collecting feedback; fixes go out as hotfixes (v0.1.2...). | Jared, ongoing |

**Next for v0.3 (Jared, 2026-11-21)**, while itch testers play v0.2.1:
1. Sound pass (Jared): sound effects across the game, including the page burn (F184).
2. Art pass (Jared, his own art): keepsakes and cores (H13), unique dice (F42), sea stop icons, enemies (H12), the shop door (H11).
3. Content: more dice, keepsakes, events and enemies (F20 to F25), shaped by the feedback.
4. Feedback from the v0.2.0 playtest decides what else comes first.

---

## 🧪 IN TESTING: waiting for Jared's playtest

| Batch | Cards | Branch / commit | Status |
|---|---|---|---|
| 57: Giant Conch update (still v0.3.0) | F320 | `dev` | **Not yet play-tested.** The Conch shows the damage left on this layer; layers break at 8 / 10 / 12; hits lose 2 (1 on the last layer). |
| 59: playtest feedback 6 (2026-11-28) | F325-F333 | `dev` | **Not yet play-tested.** Crow's Nest gives ink at once, Sticky stays a turn when it claims a slot, Lodestone steeper, take-back clack, the quartermaster at chapters 2 and 3 (heals to full), attack+block icons in the queue, debuff boxes beside the intent tooltip, grown dice drawn at their new size, one workbench note. Glyph icons: F334. |
| 61: Jared's feedback 7 (2026-11-28): shell, permanent Might and Balance, alignment dice, no chapter scaling, drill grip | F337-F341 | `dev` | **Not yet play-tested.** Turtle Shell is a white 20 that breaks; Might and Balance always last the fight (provisional rebalance, to discuss); the alignment dice only move it on their extreme face; chapter scaling is gone and Act 2 numbers are hard-coded; the drill is held at its handle. |
| 62: v0.4 enemy pass: new mechanics, Act 1 Bosun, Act 2 and Act 3 casts, Pirate King, Mist/Tide/Bargain, boss preview, debug tools | F342-F350 | `dev` | **Not yet play-tested; nothing has been compiled.** Conch shell reworked (one layer), the Bosun and Brawler, 8 new Act 2 enemies and retrofits, 18 Act 3 regulars, 3 Act 3 elites and a three-bar Pirate King. Chapter 3 is Act 3 only. Use F1 > Fight and F1 > Chapter to test everything. |
| 77: Ink view quill and outlines, boss page higher, roomier intent tags, courses while drafting (2026-12-03) | F404-F407 | `dev` | **Not yet compiled or play-tested.** |
| 76: The inkwell (2026-12-03) | F403 | `dev` | **Not yet compiled or play-tested.** The ink tray and pips are gone: the inkwell is back just before the queue, bigger, in clear glass with the liquid ink and "6/12" under it; the bags are smaller, bottom left. |
| 78: Intent pulse, treasure on the draft, die tip above, early exit, small fixes (2026-12-03) | F410-F417 | `dev` | **Not yet compiled or play-tested.** |
| 77: Ink pot outline, ink sounds, smaller block shield (2026-12-03) | F406-F409, T06 | `dev` | **Not yet compiled or play-tested.** |
| 76: Health bar lengths, hit wording, bolder buff icons (2026-12-03) | F403-F405 | `dev` | **Not yet compiled or play-tested; GameMaker needs reopening (sDebuffIcon re-exported).** |
| 75: Quartermaster hover, tutorial page box, small health bars (2026-12-03) | F400-F402 | `dev` | **Not yet compiled or play-tested.** |
| 74: Die tip rework, hotkeys into the new slot, flat buttons (2026-12-03) | F395-F398 | `dev` | **Not yet compiled or play-tested.** |
| 73: Pip spacing, Warrior die pips, parchment ink tray, no side wobble (2026-12-03) | F370, F394 | `dev` | **Not yet compiled or play-tested.** |
| 72: Ink pips as a liquid shader, option A (2026-12-03) | F394 | `dev` | **Not yet compiled or play-tested; a new shader asset, GameMaker needs reopening.** |
| 71: Playtest feedback 15 (2026-12-02): pip punctuation bug, intents 25% smaller, longer sword icon, enemy multi-hit attacks, ink liquid mockups | F391-F394, F384 | `dev` | **Not yet compiled or play-tested; GameMaker needs reopening (icons re-exported).** |
| 70: Playtest feedback 14 (2026-12-02): Alt shows face chances, right-hand intents in front, hit lists as 1,1 / 6x4,3 | F388-F390 | `dev` | **Not yet compiled or play-tested.** |
| 69: Playtest feedback 13 (2026-12-02): slanted liquid shimmer, ink goes straight into the pips (no queued-ink buff) | F373, F387 | `dev` | **Not yet compiled or play-tested.** |
| 68: Playtest feedback 12 (2026-12-02): ink tray per the mockup, steady pips, clickable tray, bigger pip faces | F373 (rework), F370 | `dev` | **Not yet compiled or play-tested.** |
| 67: Playtest feedback 11 (2026-12-02): compile fixes, small buff rows, labels above the intent, Might/Balance potions | F385, F386 | `dev` | **Not yet compiled or play-tested.** Fixes two compile errors from batch 66 (the ink bar's `_y` local clashed with its argument). |
| 66: Playtest feedback 10 (2026-12-02): pips in text, the ink bar, Twofold dice, Conch, Favourite, enemy numbers | F370, F373-F384 | `dev` | **Not yet play-tested; nothing has been compiled.** Test list below. |
| 65: Playtest feedback 9 (2026-12-01): bigger workbench actions, no reward delay, page pips, buff time badges, Peg-leg health, bench banner, new-slot pips | F364-F369 | `dev` | **Not yet play-tested; nothing has been compiled.** Test list below. |
| 65: enemy order = sprite frame, outline shader, one prompt list | H12, F363 | `dev` | **Not yet play-tested; nothing has been compiled; GameMaker needs reopening.** `scEnemies` is in art order and every enemy's frame is its number (0 to 66; the checker enforces it); enemies without art wrap onto the 6 real frames (no colour wash, size 1, scale 1 on all of them, so art shows as drawn; only the Parrot 0.5 and Captain 1.2 keep a scale). New `shOutline`: a 2 px black stroke on every enemy, the player and the map boss preview (check it compiles, the hit flash still flashes white, and the stroke is 2 px at every enemy size). Frame 0 is also the player, so the player is the Ruffian art for now. One prompt list: `docs/art/enemy-prompts.md`. |
| 64: enemy art, Brine Hag and Phantom Quartermaster (H12) | H12 | `dev` | **Not yet play-tested; GameMaker needs reopening.** Frames 15 and 16 on the two Act 2 elites (Midjourney art, no colour wash). Also new: prompt rules, 20-image permutation prompts, contact-sheet, finish and batch-import scripts (`docs/routines/new-enemy-art.md`). |
| 63: Playtest feedback 8 (2026-11-28): map peek everywhere, junk dice, Aloft, reward burn, slot names, chapter start | F353-F362, B-chapter-start | `dev` | **Not yet play-tested.** The chapter-1 to chapter-2 soft-lock (empty spread, invisible quartermaster offer) is NOT solved: the cause could not be found by reading. Press O on the map to see the book's state, and send me the numbers when it happens. |
| 60: v0.4 Act 2 enemies + workbench drill grip | F335, F336 | `dev` | **Not yet play-tested.** The Smugglers' Reach: 10 regulars, 3 elites and a boss for chapter 2 (Act 1 art as placeholders); chapter 2 draws only from them. The drill is held by its handle with its note beside it. |
| 58: art pass wired in (2026-11-25) | F321-F324 | `dev` | **Not yet play-tested; GameMaker needs reopening.** New code-drawn icons for every keepsake, core, potion and tool; big workbench tools with a closed-cutters frame; the Bin as a sprite. |
| 56: keepsake changes (Jared, 2026-11-24) | F316-F327 | `dev` | **Not yet play-tested.** Twelve keepsakes reworked (see docs/keepsakes.md). |
| 55: map glitch, Topographic Map, event font | F313-F315 | `dev` | **Not yet play-tested.** Nothing should shift when you embark; Topographic Map is "when a die rolls its max, it gains +1"; event options in ftTipBold. |
| 54: playtest feedback 5 and v0.3 (version 0.3.0) | F306-F312 | `dev` | **Not yet play-tested.** Workbench Bin area and 2-action Hammer/Bin, Kraken 28 HP, Bind/Rot on slot 1-2, debuff moves last, Lodestone, Eye patch, Bilge-Purge, one Drop Anchor before the boss, boss item rewards a level up. |
| 53: buffs and debuffs (T02) | T02, F304, F305 | `dev` | **Not yet play-tested.** The agreed model (docs/design/buffs-plan.md): amount buffs vs effects, numbers on every icon for you and enemies, totals in tooltips and glossary boxes. |
| 52: playtest feedback 4 (pre-0.3) | F293-F303 | `dev` | **Not yet play-tested.** The total on a die's face with roll+bonus in the corner, the Dutchman's ghosts, items by chapter, a Drop Anchor in every draft, and small fixes. |
| 51: playtest feedback 3 (pre-0.3) | F287-F292 | `dev` | **Not yet play-tested.** Simpler alignment cores, Bind and Rot shown on the place itself, a stone sound for gaining a core, tidier shop tools, link badge at the top, the drill's notes stacked. |
| 50: playtest feedback 2 (Mac, 2026-11-24) | B175-B178, F279-F286 | `dev` | **Not yet play-tested.** Overwhelm drains 6 ink as a move, digits above 6 on dice, Conch shell fixed, steadier queue, workbench look and tool hints, map icon toggles, ship rocking fixed, Lucky Coin reverted, touch and controller plan. |
| 49: seeded fights, cheaper ink | F277, F278 | `dev` | **Not yet play-tested.** A fight is seeded from its node, so quitting and continuing replays the same hand and the same rolls; moving a marker costs 3; Reveal always costs 1. |
| 48: playtest feedback (Mac, 2026-11-24) | B172-B174, F266-F276 | `dev` | **Not yet play-tested.** Dice and keepsake tweaks, the Rot hand bug, ink ring, Tab ink view, rewards Back and Next delay and pick pips, map button in fights, no duplicate cores, "leg" for spread, a voyage score and timer, the click sound bug. |
| 47: card polish | B171, F265 | `dev` | **Not yet play-tested.** The quartermaster's core text has proper line spacing; distribution numbers are Charter with more room; bars share one standard width (cored and plain) and get thinner on d10/d12. |
| 46: Aleo for small text, standard dice cards | F263, F264, B170 | `dev` | **Not yet play-tested.** Small text everywhere is Aleo (ftTip); card descriptions too; dice cards share a height, every die shows its distribution (faint with no core); the abandon-voyage text is bigger. |
| 45: place bonus in the corner | F262 | `dev` | **Not yet play-tested.** An empty slot, and the new-slot tile, show their place bonus as a small green +N at the bottom right; it clears once a die is in. |
| 44: stacked die tips, one length, sans font | F261 | `dev` | **Not yet play-tested.** Die tips stack their keyword/buff boxes like every tooltip; every box in a stack is as wide as the widest; tooltip descriptions use a new sans font (ftTip). |
| 43: one tooltip style | F260 | `dev` | **Not yet play-tested.** Keyword, buff and game-word boxes are the main tooltip's style, stacked in one column. |
| 42: tooltips everywhere | F259 | `dev` | **Not yet play-tested.** Quartermaster cards, bag-view cards and dice rewards explain their words; every tooltip explains keywords, buffs, debuffs and game words (core, ink, luck, alignment, upgrade, min roll, extra play...). |
| 41: Bind shown, coins, hand bonuses, buff tips | B167, B168, B169, F257, F258 | `dev` | **Not yet play-tested.** Bind and Rot pick their slot (mostly 1-3) as the turn starts and show it all turn; the Doubloon is a d2 and every coin loses Coin when upgraded; Calligrapher +1 per ink action; dice in hand show their bonus; every tooltip explains the buffs and debuffs it names. |
| 40: Balanced, paper sounds, text colours | B166, F254, F255, F256 | `dev` | **Not yet play-tested.** Balanced gives Balance as it rolls; paper UI rustles on hover; reward cards explain their keywords; numbers in a die's text take its action colour, keywords are violet. |
| 39: chapter events and F1 | F251, F252, F253 | `dev` | **Not yet play-tested.** Each chapter draws its own events (16 new for chapters 2 and 3, bigger effects and choices); four event options rebalanced; F1 can jump a chapter, re-show tips, add pool tokens and workbench actions. |
| 38: fixes after batch 37 | B164, B165, F250 | `dev` | **Not yet play-tested.** Anchor icon the right way up; slot number is the full total; Tattooist anchor +2 min roll. |
| 37: map and economy (design brief 2026-11-24) | F244, F245, F246, F247, F248, F249 | `dev` | **Not yet play-tested.** Sea stops are Drop Anchor, sea events, the wreck or Flotsam; island and sea events split; workbench actions and the Bin; tools in every shop; 2-of-4 drafting; a chapter pool for stops; bounty help. |
| 36: content pass | F242 | `dev` | **Not yet play-tested.** Free value repriced, rares lifted, healing on triggers, shop keepsakes, core-shape payoffs, 22 new dice and keepsakes for the seven archetypes (\`docs/design/content-pass.md\`). |

**Batch 77 test list (2026-12-03, merged into `dev`)**
- F404 In the ink view the cursor is always the quill. Hover a die you can afford to change: it grows and gets a thick dark ink outline; its tip says "Left-click to reroll. Right-click to redraw." Only one button sits over each die now, redraw (a Mist die also has reveal, to its left); its tip no longer mentions clicking the die. Hover an intent tag, an icon button, the Done button or the inkwell: each grows or gets the ink outline. Left-click a die rerolls, right-click redraws; doodling on empty page still works.
- F405 The boss page (a new chapter's first page): the boss, its name and line sit about 45 px higher, and Continue sits well clear of the page's bottom edge.
- F406 Enemy intent tags have a little more room after the number (10 px), and so do the markers on the timeline above the queue.
- F407 While drafting: take the first page and a dotted course runs in from the book's left edge and along its stops; take the second and the course carries on from the first page's sea stop to the second page, along it, and from its strait out to the book's right edge. After Embark the courses look as before (the strait's stops then branch).

**Batch 76 test list (the ink flask, 2026-12-03, merged into `dev`)**
- F403 (latest) No "Ink" explanation box under any tooltip any more (intents, dice, the inkwell). An enemy's move tip only shows when you hover its intent tag, not the enemy. The inkwell has a dark rim, not white. The discard bag is a bit bigger (70%) and both bags sit further out of the corner. You, the enemies and the dark hand tray are 30 px lower; the queue stayed where it was: check health bars sit above the tray's edge and the dice clear it.
- F403 Your ink is the inkwell just before the queue, where it was before the tray (Jared's fourth pass), 1.25x its old size, with no pips. The queue is now always centred, the inkwell off its left end, and the enemies squeezed to the right of it. The pot is clear glass with a dark rim, so the only blue is the ink; the quill stands behind it. The ink in it is the liquid: the level rises and falls, the surface tips and ripples while it moves. "6/12" sits over the bottom of the pot with a black stroke. You stand where you used to. Intent tags have no string and nail above them any more. Gain and spend ink (an Ink die, a reroll, F1 > I to fill) and watch it ease. Below 0 (Overwhelm) the spilt pot shows with a red number. Hover the inkwell: the quill rises out of the pot and stands up straighter, ready to pick up (no more swelling).
- F403 Clicking the inkwell opens the ink view (as before); in the view there is no blue glow and the quill is gone from the pot (it is your cursor). Hover a reroll or reveal: the ink it would spend flickers at the top of the ink. Clicking the inkwell again closes the view. The start-of-turn pulse still swells and glows it outside the view.
- F403 The draw bag is smaller (85%), bottom left; the discard bag smaller (60%), below and right of it. Both still open their lists, dealt dice come out of the draw bag, spent dice fly to the discard bag, and dragging a die over the discard bag still lights it. Outside fights the bag is where it was.
- F403 Hovering the inkwell shows one tip, "Use your ink", with no mouse "Use" hint and no second Ink box under it. Check the pot and quill clear the first slot and your sword as you build slots (you step left as the queue grows), that three enemies and their intent tags fit right of the queue with 4 and 5 places showing, and that the tutorial's ink step points at it. The shader is the same asset (shInkLiquid) rewritten, so no reopening is needed; a white or black box where the pot should be means it failed to compile (send me the message).

**Batch 78 test list (2026-12-03)**
- F419 Skipping a dice or keepsake reward (Next without picking) no longer locks the page: press Back and you can still take it (while there are later pages). Picking one still closes the others as before. The last page with nothing picked still exits.
- F418 (batch 78 follow-up) The die tip is measured with the faces as wide as they draw, so "Rolls of [1] become [4]." fits its box; the pot's rim is a little thinner than before (about 1.8x the original).
- F410 The inkwell's glass rim (shInkLiquid, the pot the other agent drew) is about 2.5x thicker, dark. (My earlier outline change was on the old pot.)
- F411 Hovering an enemy's intent banner pulses that enemy's marker on the timeline (a white halo, breathing) and the banner's tooltip no longer says "After your slot N" (the marker's own tooltip still does).
- F412 On spread 3 (the treasure spread) the treasure and its dotted course show as soon as the spread turns, before any page is taken, at the place treasure_stop_pos will put it (the left island's first stop is not known yet, so it uses 30% of the screen width until a left page is taken, then it may shift a little). After a left page is taken the course runs edge, treasure, first stop. After Embark the real treasure takes over. Check it doesn't jump.
- F413 A die's tip puts the paper distribution above the blue box (overlapping its top edge a little) with the pointer at the bottom as before. At the workbench there is no distribution on the tip (the dice show theirs).
- F414 You can leave to the map after taking the last reward (a die): Next/Exit works while the die is still flying (the reward die is persistent, so it keeps flying across the room change and drops into the bag when it lands: check the bag count on the map). The auto-exit no longer waits for the die either. Say if a die ever vanishes or the bag count is wrong.
- F415 The workbench Action bars' text is centred on the bar.
- F416 Numbers on buff and debuff icons are about 15% bigger.
- F417 A buff's grey line ("+1, Lasts all fight.") is on its own line.

**Batch 77 test list (2026-12-03)**
- F406 The inkwell's outline is about 2.5x thicker (the pot and its neck): check it in the fight, the ink view and anywhere the pot is drawn.
- F407 Spending ink plays an ink sound (soInk1 or soInk2) as well as the paper rustle. Say if you'd rather drop the rustle.
- F408 The Looking Glass (6 ink) and its 12-ink replacement play soInk2 as the ink arrives at the start of combat (only when it actually adds ink).
- F409 The block shield by the health bars is 10% smaller (yours and the enemies').
- T06 (later) Keepsakes, cores, potions and tools have a contact shadow and a shadow crescent baked into their sprites (tools/art/kit.js: the shadow under each object at y = 222, and the crescent on shapes). Jared wants it removed so the game can draw its own shadows or none: change `Kit` to skip the ground shadow (and re-run tools/art/build.js and the exports for each set with GameMaker closed). The white glyphs (buff icons, intents, keywords) have none.

**Batch 76 test list (2026-12-03)**
- F403 Enemy health bars: under 10 health 20% shorter, other normal enemies 10% shorter, elites and bosses full length (replaces the 30% from batch 75).
- F404 Hovering an intent reads "Attacks you for 11, then 3" or "Attacks you for 6 three times, then 4" once revealed. The banners are unchanged.
- F405 Buff and debuff icons: lines 40% thicker (outlines and inner marks, re-rendered with tools/art/export_glyphs.js --only=sDebuffIcon), drawn 15% bigger by the bars, and Might's rise arrow is further left. A buff's own tooltip no longer has a second box explaining Might, Balance and the other words in it (the glossary boxes on dice, rewards and events are unchanged). Reopen GameMaker first; say if the strokes should go further.

**Batch 75 test list (2026-12-03)**
- F400 While the opening cutscene plays, the quartermaster's cards don't react to the mouse: no lift, no paper sound, no tooltip. They work as soon as it ends.
- F401 The tutorial's yellow box round the offered pages (map_draft) uses the drafting cards' real size (500 x 330 plus 28 px of room); it used the old page sprite's, which is narrower.
- F402 An enemy whose most health is under 10 has a health bar 30% shorter (the shield and the buff row follow it). It goes by its most, so the bar doesn't change size as it takes damage. Suggestion if you like it: do the same in steps, 10 to 19 at 15% shorter.

**Batch 74 test list (2026-12-03)**
- F395 A die's tip (hover a die in hand, slot or card): the title row has no "rolled 4" and no yellow mini bars; a die with a core shows the core's icon and name (gold) at the right of the title. The "1: its min" and "4: its max" boxes under the tip are gone (hovering a face on a card still explains it). The core box under the tip has a bigger picture (50 px, was about 25), and so do keyword boxes that show a core.
- F396 Under a core die's tip stack there is the paper distribution chip (as on the cards), overlapping the bottom of the last box a little, with the pointer below it; hold Alt over it for the chances. Check a die low on the screen and a stack tall enough to split into a column.
- F397 Flat buttons: the workbench's Action bars lost their shine (they pulse to a lighter brass when a held tool would spend them). The HP bars still have their small shine: say if they should go too.
- F399 (batch 74 follow-up) The HP bars (yours and the enemies') lost their little shine. A core die's tip no longer has the core's box (its name and icon are in the title and its bars are on the paper chip under); other boxes still stack. The picture in core boxes has less space to its left (card and keyword boxes that show a core).
- F398 Number keys also work for the new slot: hover a die and press the number after your last built slot (with 1 slot made, 2 puts the die on the new-slot tile, as dropping it there does; Exclusive dice and the tutorial's rules still apply).

**Batch 73 test list (2026-12-03)**
- F370 The gap after a pip face is much smaller (the face then a normal word space). The Warrior die reads "Rolls of [1] become [4]." with faces (its min and max follow the die's size). Dice whose numbers are amounts ("gain {max} block", the Anchor-style ones) still print digits.
- F394 The ink: no left and right wobble (a straight fill edge, no sideways sway; it still flows inside), the tray is parchment with an ink-brown rim, the windows a darker parchment with dark ring, and the ink stands out as blue-black. The spend flicker now fades the ink toward the paper. Say if the ink should be darker or bluer on the paper.

**Batch 72 test list (ink liquid shader, 2026-12-03)**
- F394 The ink pips are drawn by a new shader, shInkLiquid (shaders/shInkLiquid): option A (warped ink, lit like a wet surface), kept to a narrow range of tones, the lightest only about 50% brighter than the darkest (`dark` and `light = dark * 1.5` in the .fsh). The pips stay solid windows, each full or empty; the fill transition and the tilt are exactly as they were (nothing about the easing changed). Check: it compiles and draws on desktop and the web build (a white or black row, or no ring, means the shader failed: send me the compile message); the spend preview still flickers the pips a hovered action would spend; the ink moves slowly and calmly, no scan lines; the frame rate. To change the look: the tone pair, the 70.0 divisor (fold size) and the drift speeds in the shader.

**Batch 71 test list (playtest feedback 15, 2026-12-02)**
- F391 A face token followed by punctuation ("If it rolls [face], gain...") showed raw as "{p1i},": the text drawer now splits the punctuation off, so it draws as the face then the comma. Check Offhand, Balanced, Mercy and Squall on every card.
- F392 Enemy intents are 25% smaller across the board (the tag, icon, number, and the name and Target labels above it), and the queue keeps 30 px more clear of the enemies. The attack icon's blade is longer, with a short hilt (re-exported by tools/art/export_glyphs.js into sIntentIcons; it re-exported sDebuffIcon and sKeywordIcons too, with new frame file names, same pictures). Reopen GameMaker first. Say if the intent tags still collide with the end of the queue.
- F384 (built) An enemy attack with several dice hits you one die at a time: the first at once, then a hit every 0.28 s at normal speed (`combat_enemy_hits_tick`), each with its own number and the enemy's Might per die; the bonus goes on the first. The round waits until the last has landed; a hit is dropped if its enemy has died, and all of them if you've gone down. A Quill-halved attack and enemy-on-enemy attacks still land as one. Check a 2d4 Thug, a block-then-attack move and Rapid Spin.
- F393 Ink liquid options: a WebGL mockup with four looks (warped ink, blobs, tendrils, marbling) in docs/mockups/ink-liquid.html: open it in a browser, use the buttons to gain and spend ink. Pick one (or mix) and say so before it is built in game; a real shader in GameMaker is possible (shaders are already used for the ink view), but the mockup runs far heavier noise than I would ship, so the in-game version would be a lighter cut.

**Batch 70 test list (playtest feedback 14, 2026-12-02)**
- F388 Hold Alt over a die that has a core (a card in the bag, rewards or quartermaster, a die on the workbench, a die's tip in hand): each bar's face number becomes its chance, "50%", "0%"... (they shrink on narrow bars). Release Alt and the numbers come back. Say if Alt does nothing in the web build (browsers can grab it).
- F389 With several enemies, the ones further right draw in front: their intent tags overlap the left ones, and their sprites and bars too (enemies draw left to right).
- F390 A revealed attack, block or heal with several dice shows its hits closely after commas, "1,1" (no more "1 + 1"), equal ones in a row grouped with a smaller repeat, "6x4,3" for four 6s and a 3. The timeline marker and the hover ("Attacks you for 6 x4, 3.") use it too. One die is still a plain number; unrevealed numbers are as before (dice or range).

**Batch 69 test list (playtest feedback 13, 2026-12-02)**
- F373 The shimmer in the ink: pale bands drift left to right at a slight lean (no more rows), two out-of-step waves, stronger while the ink moves. Say if it still reads as lines, or is too busy or too faint (amount `_amt`, band width and speed in `draw_ink_pips`). Watch the frame rate in the web build: it draws about 1,200 small rectangles for 12 pips.
- F387 The queued-ink and lasting-ink buffs are gone. An Ink die resolving in its slot adds its total straight into your pips (capped at your most), with its number floating as before; the Lookout die's Stowaway ("Gain 3 ink.") adds when it's left unused. Nothing shows in the buff row any more. Radar die, Eye patch and the rest were already immediate. Check an Ink die in the queue raises the pips as its slot resolves, and the next turn's ink is what you left plus nothing extra.

**Batch 68 test list (playtest feedback 12, 2026-12-02)**
- F373 The ink tray follows your mockup: a plate rising from the bottom edge, centred, the inkwell at its left and 12 pill windows (20 with the Logbook, narrower). Each window is full or empty; the fill eases in without overshooting and the pips never flicker at idle, even at the start of a fight. The slosh is a tilt in the pip that is filling and a faint shimmer in full ones, nothing that changes the count. Clicking anywhere on the tray (or the inkwell) opens and closes the ink view. The hand sits 35 px higher: check the dice clear the tray and still snap back from the edge of the hand area.
- F373 (tray look) The plate is the top half of a rectangle running to the bottom of the screen with true quarter-circle top corners (`draw_ink_tray`, drawn before the inkwell so the pot sits on it). The pips are rounded rectangles with an exact corner radius (`ink_rr_fill`); the static shine is gone, the moving shimmer stays.
- F370 The pip faces in dice text are 25% bigger with a gap after them (and less crowding before the next word).

**Batch 67 test list (playtest feedback 11, 2026-12-02)**
- Batch 66 compile fix: GameMaker reported "cannot use argument name for a variable" at scCombatScripts line 3808 (draw_ink_pips, a local named like its `_y` argument; now `_ly`) and a follow-on "Unknown token eArrayRef" at line 2798 (an old line, so it should have been a knock-on; if it persists, say). Reopen the project and compile.
- F385 Buff and debuff rows (yours and the enemies') are smaller (62%) and tucked straight under the health number, with less space between icons; the number and the hourglass or loop badge stay readable. The enemy's name on hover and the "Target" and "Target locked" labels now sit above the enemy's action tag, clear of its letter badge.
- F386 Might and Balance potions: Grog of Grit (+1 Might) and Captain's Brew (+1 Balance, was +3) last the rest of combat; new Fury Flask (+3 Might) and Bastion Flask (+3 Balance) last this turn only (they use the Grog's and Brew's bottle art for now, 30 gold). Drink Fury Flask with a permanent Might: two icons, the temporary one with the hourglass; the tooltip says "Total 4: 1 permanent, 3 this turn", and it ends at the end of the round. Check the shop and rewards offer them.

**Batch 66 test list (playtest feedback 10, 2026-12-02)**
- F370 Pips in dice text: "If it rolls [face] or higher" (the draw-a-die and block dice), Balanced, Might, Mercy, Cutthroat, Riptide and the Grapnel die draw the number as a small die face with that many pips (a digit past 9) on bag, reward and quartermaster cards and in the die's tip. Check the line still wraps and the face sits level with the words. Upgrade a die (d6 to d8): the Grapnel's face follows its max. Hover the face on a card: "One below its max / Here, 5.", "Its max", "Its min". In a die's tip the same is a box under it ("5: one below its max").
- F373 The ink bar: one row of pips (12, or 20 with the Captain's Logbook) along the bottom of the screen, left of End Turn, with the inkwell left of them. A single bar of ink shows through the round windows; gain or spend ink and it rocks like liquid (a springy overshoot) while the pips stay solid. A thin gap after every rewrite's worth of ink (6, or 4 with the Logbook). In the ink view, hovering an action flickers the ink it would spend; below 0 the plate shows the red number. Check it clears the hand, the discard pile and the "plays left" row at 1920x1080 and in a smaller window; say if the slosh is too much or too little (spring constants in oCombat Step).
- F374 Quartermaster offer: the "Your bag" strip is gone; click the bag (bottom left) and the real bag opens over the offer, and closes back to it.
- F375 Ballast die: "+2 in the first slot." (a d8 Block, unchanged otherwise). Test in slot 1 and slot 2.
- F376 Grapnel die: "If it rolls [5], +3." (one below its max, so 7 on a d8); the face follows the die's size.
- F377 The Twofold d4s: Riposte (Attack), Parry (Block), Poultice (Heal), Spyglass (Ink), uncommon, 60 gold; get them from F1 or the shop. A Twofold die fits any slot that has a type and does its own action as well as the slot's: a Riposte in a Block slot with a Block die blocks and also attacks for its roll. In an empty slot it just claims the slot. It never changes what the slot is (check a Block slot with a Riposte doesn't offer Attack). Its keyword icon is two rings (a code-drawn stand-in); say if you want a different one.
- F378 Giant Conch: when the shell breaks, it is stunned through the end of its next turn too (stunned at once if it hasn't acted, and again next turn; if it already acted, stunned next turn), so you always get one free turn. After that it has +1 Might and +1 Balance for the rest of the fight.
- F379 Favourite: "Is always dealt first from your bag." Every deal, not only turn 1 (so after a reshuffle too); with several, in the order you got them.
- F380 Rewards: Next works while a die is flying to the bag (no grey, no wait).
- F381 Workbench: the two actions are rounded bars again, raised so they overlap the table's bottom edge.
- F382 Shiny Scales (Driftnet Fish): at the end of its turn, if it was hit at all, it gains 1 Might for the rest of the fight (no more extra Coin on its attack).
- F383 Settings > Gameplay > Enemy numbers: Dice shows an unrevealed number as dice, "2d6+2"; Range shows "4-14". Revealed (ink spent), a move with several dice shows each hit with its buffs in, "7 + 4" (the bonus on the first), in both modes. The intent tag, the timeline marker and the hover all use it. Might and Balance already counted per die, so the totals are what they were.
- Not built: enemy dice resolving one hit at a time (F384).

**Batch 65 test list (playtest feedback 9, 2026-12-01)**
- F364 Workbench: the two actions are big brass circles at the bottom of the screen under the table, with "Actions" beside them; a spent one is dark, the ones a held tool would spend pulse. The "Shipwright's bench" sheet is top centre of the table (it was top right). Check nothing overlaps the Continue button or the table's shadow at 1920x1080 and a smaller window.
- F365 Build a slot with a die that has a bonus (a d6 rolled 3 with +1 from Might, Balance, a keepsake or its own effect): the new-slot tile counts it as 4, the same total the die shows in hand. Check a Kill coin and a Broadside die (a slot-dependent effect) still count at least what they did.
- F366 Buffs and debuffs: every amount buff (Might, Balance, queued ink, kept dice; yours and the enemies') has a small badge top right: a gold loop for all fight, a pale hourglass for this turn only. Might and Balance are always permanent now, so the badge mostly tells queued ink and kept dice (this turn) from Might and Balance. Say if the badge is too small or you'd rather have different icon art.
- F367 Rewards: Next works at once on every page (no grey wait); a late click can still skip a page, Back brings it back. One pip per page under "Rewards!" replaces the "2/3" (the page you're on is lit and bigger, earlier ones filled, later ones faint).
- F368 Peg-leg has 26 health (was 14). Throwing Leg is unchanged (2d4+14 on turn 3, then it escapes). Say which other Act 1 enemies feel soft (cards F369).

**Batch 53 test list (buffs and debuffs)**
- T02/F304 Amount buffs (Might, Balance, queued ink, kept dice): every icon shows its amount ("+3" green, "-2" red) and no turn count. Permanent ones (the Pirate Captain's Command) wear a brass ring and their amount grows each time; a temporary one is its own icon, one turn. Hover: "+3, Lasts all fight" or "+2, This turn only", and when you have both, "Total 5: 3 permanent, 2 this turn". Check the Captain buffing two enemies and himself over several turns, a Grit die and War Drum together, and Elizabeak's Might -2 on you.
- T02/F304 Effects (Bind, Rot, Mock, Barnacle Bind, Stunned, Overwhelm's old debuff, the shells): no amount; the icon shows the turns left (nothing on a permanent one; the Conch's shell shows its layers). Putting Bind on a Bind lasts the longer of the two (it used to add them). Stunned twice in one turn is one Stunned.
- F305 The glossary boxes (Might, Balance, Bind, Rot, Mock, Reserve, Stunned...) add what you have right now at the end ("You have 3 (1 permanent, 2 this turn)." / "You have it: 1 turn left.") whenever the word is hovered on a die, event choice or reward.
- Enemies' rows use the same icons and numbers, over their health bars.

**Batch 52 test list (playtest feedback 4)**
- F293 A die with a bonus, in hand or in a slot: its face shows the final total (pips up to 6, a digit above) and the bottom right says how it got there, "5+3" under an 8 (a negative one reads "5-2" under a 3). Resolved dice show what they did, no badge. **Sounds to add for the Dutchman (Jared): bells chiming, ghostly voices, waves**; the visual is `ghost_sweep_start` (scParticles).
- F294 The Flying Dutchman, "Let the Dutchman sail through you": a wave of pale green, see-through spirits crosses the whole screen left to right over about 2.5 s (it was a row at the bottom, laid out by room_width so it sat to the right, and made while drawing).
- F295 The map's sea stop that said "Open water" now says "Event".
- F296 The shop's tools are higher (their prices under the shadows no longer run off the bottom).
- F297 Item rewards by chapter (every fight, elites and bosses too): chapter 1 choose one of 2 (one pip), chapter 2 choose two of 3, chapter 3 choose two of 4. The "Choose..." line and its pips are higher, with one circle per pick and nothing crossed out; dice and keepsake pages moved up the same way. Check the first pick still burns another card, and that with one pick the rest close at once.
- F298 Right-click an item in the top bar during the rewards: the "Delete this item?" popup is above the dark rewards screen (it now draws in Draw GUI End). Check it still deletes after holding Delete, and closes on a click elsewhere, in a shop, the workbench and a fight.
- F299 Every draft of four pages offers at least one Drop Anchor. Event option text is darker (ink, not soft ink).
- F300 The draft: the title banner and the 2 x 2 pages sit higher, about 70 px of space under the top bar and about the same above the progress dots, the banner clear of the cards (cards at y 410 and 775, title at 192). Check the burn of the lost page, the chosen-page shrink and the Embark button still line up.
- F301 "Upgrade" is gone from player text: events, floating numbers and pickers say "+2 max roll" (the forge's three steps are "+6 max roll"; the Siren: "1 random ink die gets +2 max roll"). The glossary word is "Max roll".
- F302 The rewards close by themselves: once every pick on the last page is made (the items page too, after about half a second) the screen ends and the room finishes, as dice and keepsakes already did. Next/Exit still works if you skip picks.
- F306 Workbench: the Bin is a fixed area under the rack, above Continue. It only shows once the Bin is bought in a shop. Drag a die onto it (it lights up, tooltip says what it does and "Uses 1 action."); it spins down and is gone, then the Bin shows full for the rest of the visit. Refused with no actions, when full, or at 6 dice. Every tool, the Hammer too, uses 1 action. The two action bars fill the rack's width and the ones the thing in hand would spend pulse. Every tool tooltip and hold hint says how many actions it uses.
- F307 Baby Kraken has 28 HP. Bind and Rot pick slot 1 or 2 evenly. Bind, Mock, Flutter, Rot and Barnacle Bind act after all your slots.
- F308 Lodestone: mostly low rolls at neutral alignment, sliding to mostly high at 0 or 100 (check the distribution in the bag). Eye patch: +1 ink at once each time you play a die. Alignment-fight enemies have at least 30 HP.
- F309 Tooltips wrap at the box's width (check a long glossary stack, the die tip and a keepsake). A die's "+bonus" note draws in front of its keyword icons. A die whose max roll is raised by effects (Unholy etc.) shows the raised size in rewards and the bag.
- F310 Bilge-Purge Flask: "Switch off a slot this turn. Gain 2 plays." The slot shows as bound and doesn't act; it can't take an already-off slot.
- F311 The boss: one standard Drop Anchor before it (Rest or Workbench). A chapter's boss pays item rewards like the next chapter's fights: after chapter 1's boss, 3 options.
- F312 The map's bottom row of circles and diamonds: a spread's marker fills in only after its sea stop is done (until then it still pulses as the one you're on). War Drum now reads "Each turn, gain Might equal to 12 minus the dice you own."
- F313 Embark: the chosen pages' dotted courses and sea-stop badges stay where they are through the fade (the badge sat 4 px / 14 px off the real stop, and the courses were fainter and vanished for a moment). Check nothing jumps or flickers when the ship sails in, on a left and a right page.
- F314 Topographic Map: "When a die rolls its max, it gains +1." The face itself rises past the max as it's dealt (a d6 rolling 6 shows 7), "Peak! +1" over it. The slot bonus and the draw on a minimum are gone.
- F315 Event option descriptions use the bold tip font (ftTipBold). docs/keepsakes.md lists every keepsake's text for reading through.
- F316 Rum: Attack dice get -1, 0 or +1 at random as they're dealt (not below the minimum). Deckhand's Token: +2. Starver's Efficiency: a lone Block die in a Block slot counts double (its roll added once more; with two Block dice in the queue, nothing).
- F317 Shipwright's Draft: building the third slot gives 1 play (taking the slot apart gives it back). Repeater Rail: back to the first die of each slot getting +1 per same-type slot directly before it.
- F318 Navigation Chart: a die that rolls its minimum gets +2 (a d6 rolling 1 shows 3). Spirit Level: +2 on a middle face. Sounding Line: a die one below its max gives 1 ink and 1 block.
- F319 Lantern of Patience: plays left unused carry to the next turn (they stack if you keep leaving them; a new fight starts clean). Iron Grip: each potion drunk in a fight gives 3 Might this turn. War Drum: each slot with 4+ dice at the end of your turn gives 3 Might next turn. Weathervane: alignment below 30 or above 70 starts a combat with 3 Might and 3 Balance for turn 1.
- F320 Giant Conch: its shell icon shows the damage left before the current layer breaks (bottom left, gold) and the layers left (bottom right). Layers break at 8, 10 and 12 total damage; each hit loses 2 damage (1 on the last layer), where the first layer used to take 3. The tooltip says both numbers.
- F321 Open the project (reopen GameMaker first). Check the keepsake bar, shop, treasure chest, bounty rewards and tooltips show the right art for each keepsake (51 frames, indexes rewritten in scKeepsakes.gml); boss relics are purple.
- F322 Cores: the items, the core on a die's tooltip, the drill's chuck and the delete-item popup show the new faceted cores (12 frames; Compass is frame 10 and Lodestone 11 now, no longer sharing Odd and Even's). Potions in the top bar, shop and bounty show the new bottles (potion order unchanged).
- F323 Workbench: the tools are the big new art, grabbed by the grip. Check each is held where it looks right, the hammer swings onto the gap between dice, the drill's bit sits over the die (its crank flutes animate through 6 frames) and the core shows in its chuck, the cutters snip with the closed frame, and the rack layout and grab boxes don't overlap badly. Tweak wb_tool_vec / wb_tool_box in oWorkbenchManager Create if anything is off.
- F324 The Bin: its area on the workbench shows the sWorkbenchBin art (full after use); the toolbag and shop show the small tool icons in colour (hammer, cutters, drill, bin).
- F325 Crow's Nest Clarity: 12 ink at once, this turn (up to your most), with the number floating and a rise of particles.
- F326 Sticky: a Sticky die stays one extra turn even when it was the first die in its slot (claiming an empty slot used to make it an ordinary die). Check a Sticky die in an empty slot, and one added to a slot with dice in.
- F327 Lodestone core: at 0 or 100 alignment the top face about half the time, the rest halving down, the bottom face never (d6: 0 3 7 13 27 50). At neutral it's still mostly low. Check the distribution in the bag at different alignments.
- F328 Taking a die back out of a slot plays the same clack as playing one. Rubble stays for slots built and taken apart.
- F329 The quartermaster's offer comes again at the start of chapters 2 and 3: three dice with cores, and taking one heals you to full (the heading says so). The first one at the start of the run is unchanged.
- F330 An enemy move that attacks and blocks (Flap, Rapid Spin, Vengeance) shows both icons on its marker in the queue (the sword then the shield), with the number.
- F331 Hovering an enemy that will put a debuff on you reads "Puts Mock on you for 1 turn." and the debuff's own explanation is a separate box under it (Shiny Scales and Spines were added to the status boxes).
- F332 In a fight a die that effects have made bigger (Unholy die) is drawn as its new size in your hand and the queue (a d6 raised to a max of 8 draws as a d8).
- F333 The workbench shows one note while you hold a tool: what it would do where it is (or why it can't), otherwise how to use it. The cost line is only on the rack hover.
- F334 New white glyph icons (tinted in code): every buff and debuff has its own icon (16), Barnacle Bind is a die with a minus, intents are redrawn (attack, block, heal, other, ?, exit), keywords redrawn. Reopen GameMaker first. Check buff rows for you and enemies, the intent tags over enemies, and the keyword icons on dice. Only Might and Balance keyword frames show in-game today; the others are ready.
- F335 Chapter 2 fights are the Smugglers' Reach (docs/design/enemies-act2-3.md): Smuggler, Lookout, Cutpurse, Reef Crab, Moray Eel, Powder Monkey, Drowned Sailor, Jellyfish, Fog Wraith, Navigator; elites Smuggler Queen, Phantom Quartermaster, Brine Hag; boss The Drowned Admiral. F1 > Fight lists them all. Check each fight loads (including the Queen calling a Smuggler at half health and the Admiral summoning a Drowned Sailor), the bounty board in chapter 2 posts the Reach elites, and chapter 3 mixes both pools (boss still the Barnacle Titan). Numbers are a first guess: say which fights are too hard or too soft.
- F337 Turtle Shell (Turtle, Reef Crab): its icon shows a white 20. It blocks 2 damage from every hit and keeps the enemy's block between turns; once 20 damage has got past it and the block, the shell breaks (no layers). The tooltip says what it does and how much is left.
- F338 Might and Balance last the whole fight whatever gives them (no more "this turn only"). Provisional rebalance to check: Grog of Grit +1 (was +3 this turn), Iron Grip +1 per potion, War Drum +1 per full slot, Weathervane +1 Might and +1 Balance, the Seagull's Flutter -1 Might (was -2). Offhand, Grit and Blood Reef dice are unchanged: say if Might snowballs. The brass ring on all-fight buffs is gone.
- F339 Mercy die: "If it rolls {max}, +1 alignment." Cutthroat die: "If it rolls {min}, -1 alignment." Nothing on other faces.
- F340 Chapter scaling is removed. Act 1 enemies keep their numbers (the 20% attack boost stays); the Act 2 cast now has its old chapter 2 numbers written into scEnemies (+50% health, +3 attack and block). Chapter 3 is easier until Act 3 exists (Act 1 and 2 enemies unscaled, Barnacle Titan boss at its Act 1 numbers).
- F341 Workbench: the drill is held at its crank handle, under the knob and above the chuck; its note sits above and beside the handle.
- F342 Giant Conch: its icon shows a white 20. It blocks 2 damage from every hit and breaks after it has lost 20 health (damage that got past block), stunning it. It stays broken. The Turtle (and the Reef Crab's old shell) only keeps its block between turns.
- F343 Act 1: the Brawler (Encounter 8 and 9) gains 1 Might the first time you play a Block die each turn; The Bosun (Elite 3, in place of the duplicate Captain fight) opens with Bellow (+2 Might) and gains 1 Might for every Block die you play. Race him or take a hit. The new Chain Shot die hits every other enemy for half its roll.
- F344 Act 2 retrofits and new enemies (F1 > Fight, Act 2): Powder Monkey's Fuse (6 damage before it acts puts it out), Reef Crab's Clam (6 block on the first hit each turn), Fog Wraith's Ink Sac, Navigator's cycle with a next-move preview, Phantom Quartermaster's Impound (a Strongbox holds your biggest die until it breaks), Brine Hag's Kelp Snare (Seaweed), the Drowned Admiral's Barnacle Shot; new: Kelp Tangler, Albatross (half damage until hit three times), Ink Eater, Man o' War (splits), Sea Urchin (Barbs), Reef Warden, Moray Matriarch. Check Seaweed never outlasts the fight and an impounded die always comes back.
- F345 Act 3 regulars: Storm Petrel, Lava Crab, Magma Imp, Marine, Cannoneer and Powder Boy, Kraken Tentacle, Reaper's Crow, Anchor Golem, Shipwreck Ghoul, Grey Galleon (survive 5 turns), Mist Wight, Thing in the Net, Fire Ship, Brittle Idol, Sea's Judge, Siren, Tide Witch, Deep Angler. Chapter 3 draws only from these ("Edge 1-18").
- F346 Act 3 elites (bounties and the map): The Warden of the Volcano (Embers burn you for 3 if left in hand), The Drowned Knight (every other turn each die deals 1), Calypso (Bargain: a choice popup).
- F347 The Pirate King (chapter 3 boss): three separate health bars. Bar 1 impounds your biggest die and has Marines; bar 2 has Mist, Seaweed and a next-move preview; bar 3 caps the health he can lose each turn and gains Might. Check the phase changes, the Marines and that the die comes back.
- F348 Mist: dice in hand show "?" until placed (ink view: an eye reveals one for 1 ink). Tide preview: Navigator, Tide Witch and the King's second bar show their next two moves faded beside the intent. The Bargain popup blocks everything until you pick.
- F349 Boss preview: at the start of each chapter (after the quartermaster) a page shows the chapter's boss; Continue turns to the first spread.
- F350 Debug (F1): the Fight list is grouped by act and scrolls; a Chapter tab jumps to chapter 2 or 3 and fights the chapter's boss; in a fight M adds Might, V Balance, J Seaweed, K Embers, I fills ink, O toggles an enemy state overlay.
- F336 Workbench: the drill hangs from its handle under the cursor, so the chuck, core and bit stay in view; its one note sits beside the handle.
- F303 Hover a die that has a core (bag, hand, queue, workbench): the core is the first box under its tip, with its icon, name and what it does. Check an alignment core at neutral.

**Batch 51 test list (playtest feedback 3)**
- F287 The two alignment cores, the same in each direction (distance from neutral 50). **Compass Core**: "The further your alignment is from neutral, the more it rolls its lowest and highest." Even at neutral, full strength at 25 and 75. **Lodestone Core**: "Neutral alignment: only its lowest. Either extreme: only its highest. Even at 25 and 75." Test with the F1 alignment buttons: 50 (all 1s), 25 and 75 (even), 0 and 100 (all max), 38 in between. The bars on the card and the workbench follow live. (Cores you already hold keep their names; descriptions are new.)
- F288 Bind: the chain is on the place itself, a locked placeholder or the new-slot tile, not on the timeline (the number there stays red, hover for the note). Rot: the green ooze on the place the same way, its number green.
- F289 Gaining a core (a reward, a shop, an event) plays a handful of small stones (soSmallRocks 1 to 5; the slot-building rubble is unchanged). Say if you'd rather have rubble.
- F290 Shop tools stand on their shadows (their foot on the shadow, whatever each sprite's anchor), the price is under the shadow with the coin next to the number.
- F291 A linked stop on the draft has its chain badge on top of the ring, clear of the stop's name.
- F292 Holding a tool at the workbench: its two notes (what it would do here, how to use it) sit one under the other under the cursor, left edges together.

**Batch 50 test list (playtest feedback 2)**
- F279 Drafting: no dashed lines between linked stops (the ring and chain badge stay). The map icon in a fight now closes the map when clicked again.
- B175 The ship's rocking: go map, fight, map, a few times, through a chapter: its height and angle stay as they were (it used to drift a little more each visit).
- F280 Overwhelm (Driftnet Fish "Overwhelm", the Giant Conch's "Siren Hum"): a move that takes 6 ink as it is played (it can drop you below 0, Blotted). No debuff, no locked target. Its intent shows a red ink pot and a 6, and the hover says "Drains 6 of your ink."
- F281 A die shows pips for 1 to 6 and a digit above (a d8 rolling 7, a d12). A bonus that takes a die's roll past 6 shows the total as a digit with no badge: Riptide's 1 and +7 is an 8, in a slot and in hand.
- B176 The Conch's Echo and the timeline marker for it: the red sword, not grey. The Overwhelm marker is the red ink pot.
- B177 Giant Conch: each hit loses as many points as it has shell layers left (3, then 2, then 1); a layer breaks at 10, 15, then 20 total damage and stuns it; the last layer breaking removes the shell for good, so no more stuns and full damage after. (It was a permanent buff the usual countdown never removed, so it kept stunning; its layer count was also shared between fights.) Check a second Conch fight starts with all three.
- F282 Workbench dice with a core show the distribution like the bag cards: ink bars and Charter numbers on a paper chip, standard bar width, more room above the numbers. Holding any tool shows how to use it under the cursor (drill: release over a die to drill the core in; hammer; cutters; bin).
- F283 Ink view: a die's keyword icons are drawn over the die, not under it.
- F284 Build slots 2, 3 and 4: the queue stays exactly where it is; it only moves once a fifth place is needed.
- F285 Lucky Coin is back to "Coins roll 2s twice as often as 1s".
- F286 docs/design/touch-and-controller.md: the plan and estimate for touch and controller support (nothing built).

**Batch 49 test list (seeded fights, cheaper ink)**
- F277 Start a fight, note your first hand and the enemies' moves, Save and quit, Continue and go into the same stop: the same hand, the same enemy moves. Play the same dice into the same slots and end the turn: the next hand and the enemy results come out the same. (Cosmetic randomness no longer matters; each deal, reroll, rewrite, action and turn restarts the generator from the fight's seed.) A new fight on a different stop rolls differently; the F1 debug fights get a fresh seed.
- F278 Moving an enemy marker on the timeline costs 3 ink (was 4). Revealing an intent's exact value always costs 1 ink (was 2 against a lone enemy). The first-fight note shows the real costs.
- F272 (review fixes) The map button does nothing while the rewards are up, and the map closes itself if the fight is won or lost while it is open; Enter and the discard bag ignore clicks while it is open; leaving combat with it open can't leave the map locked.

**Batch 48 test list (playtest feedback)**
- B172 Rot: with Rot on you, your hand is dealt and visible at the start of the turn. (The Rot slot's green glow made a particle every frame from Draw GUI, which makes the web build skip a frame; now queued.) Also check Bind and Rot together.
- B173 Rarity ring on an ink die: swells and trails with the ink rim, no longer still behind it. Move one around; an uncommon or rare ink die is the test.
- F266 Radar die: "When played: gain ink equal to its roll." Ink arrives at once (capped at your max), a "+N ink" pops on the die. It can't be taken back once played.
- F267 Anchor die: "Stowaway: Gain block equal to half its roll." Rounded up (a 5 gives 3). Heavy Rigging: dice d8 or bigger get +2.
- F268 The Siren's Call: the ink and attack options say "Upgrade N ... dice at random."
- F269 Pirate Captain's Command is permanent and stacks (Might +1, +2... rest of the fight) and can land on an ally or on him. The intent tooltip says "Gives an ally, or itself, Might +1 for the rest of the fight."
- B174 Click sounds: hover a button that has no hover sound, then click empty space: no click sound. Buttons, cards and the bag still click.
- F270 Tab in a fight opens and closes the ink view (like the inkwell, on your turn, not while Blotted). Outside fights Tab still pauses; in a fight only Escape does (the cog's tooltip says so).
- F270 No "New slot" words under the pips on the new-slot tile. The kill/spare hover explanations show only until you've read the first-time note. Under each enemy's intent: Rewrite (quill) on the left, Reveal (eye) on the right.
- F271 Rewards: Next is greyed for a moment on each page (so a late click can't skip the keepsake page); a Back button on the left from page 2 on revisits earlier pages (your picks stay as they were, nothing moves on by itself there); under each "Choose..." line, pips show how many you may take (filled once taken) and grey crossed pips what you give up (the other dice or keepsakes, the one item burnt).
- F272 A map icon beside the cog in fights opens the book as it stands, view only (Close or Escape). Check it with a combat, an elite and the boss, and with the rewards screen up. Nothing on it should react to the mouse and the fight must be unchanged when you close it.
- F273 You can't be offered a core you already carry in your item bar (rewards, shops, events, treasure); a bounty contract's own reward core can still be one you hold. If you hold every core of a rarity the owned ones come back rather than the offer failing.
- F274 Players read "leg", not "spread": the draft note, the map's progress tooltips, the summary line, the sea tip ("Leg done...").
- F275 The voyage clock (paused time and hidden tabs don't count) and a score on the end screen: Voyage (100 a fight, 150 more per elite, 500 per boss, 1500 for finishing), Damage (a point per 2 dealt), Clean fighting (dealt against taken, up to 1000) and Speed (180 s a fight is par, a point per second under, up to 60 a fight). Time and Tools rows added; best score saved in progress.json ("New best score!").

**Batch 47 test list (card polish)**
- B171 Quartermaster card: the core's description has the same roomy line spacing as the die's words.
- F265 Distribution bars on every card (bag, rewards, quartermaster, core items): numbers under them in Charter with more air above and below, more space between the words and the chart; every bar the same standard width whether the die has a core or not (a coin's two, a d4's four, a d6's six...), a d10 or d12 simply thinner to fit.

**Batch 46 test list (Aleo for small text, standard dice cards)**
- F263 Small text is Aleo everywhere ftDescriptions was (tooltips, map labels, event options, bounty, workbench, ink and timeline labels...) and the descriptions on bag, reward, quartermaster, item and keepsake cards. Names, headings, numerals and the event story stay Charter. Look for text that no longer fits its box (Aleo is wider): intent tags, map stop names, the timeline.
- F264 Bag and reward dice cards: names stay on one line (a long one shrinks), the description area is at least three lines, and every die shows its bars: a core's in full ink, a plain die's flat bars faint (a coin's two, a d6's six...). Cards in a row should now all be the same height; one with a very long description is taller.
- B170 New voyage screen: "Abandon your current voyage?" is in the bigger Charter.

**Batch 45 test list (place bonus in the corner)**
- F262 Empty slot 2: a small green +1 bottom right of the ticket (slot 3 +2...). Play a die in: the corner clears and the die shows its +1 itself. The dashed new-slot tile shows the +N its slot will have in the same corner. Slot 1 shows nothing.

**Batch 44 test list (stacked die tips, one length, sans font)**
- F261 Hover a die in hand with a keyword (Sticky, Coin...): the tip is the die's box with each keyword in its own box under it, all the same width, the pointer at the bottom of the stack. Near the top of the screen the keyword boxes stand in a column beside the tip. Any other tooltip with keywords: the boxes are all the same width too.
- F261 Tooltip descriptions read in a plain sans serif (names stay as they were). **New font asset `ftTip` (Lato Regular):** GameMaker didn't rebuild its glyph sheet when the project opened (the .png was still Charter's), so open Fonts > ftTip, change Size from 14 to 15 and press Apply; that forces a rebuild and the sample text should show Lato. Then commit fonts/ftTip. `font_tip()` names the asset directly.

**Batch 43 test list (one tooltip style)**
- F260 Hover anything with a keyword, buff or game word (a Sticky die in the bag, an event choice, a potion): the extra boxes look like the main one (same background, font and name colour) and stack straight under it at the same left edge. Near the right edge the whole stack moves to the left of the thing; near the bottom it slides up; a stack taller than the screen puts the extras in a column beside the main box. Die tips (the compact one above a die in hand) are unchanged.

**Batch 42 test list (tooltips everywhere)**
- F259 Hover a quartermaster card (start of a run): its keywords, buffs and the core are explained beside it (the die itself still shows its own tip). Same for cards in the bag view and fight dice rewards. Any tooltip naming a game word gets a box for it: Core, Ink, Luck, Alignment, Max health, Shop keepsake, Upgrade, Min roll, Extra play (event choices, shop, treasure, keepsakes and items in the top bar...).

**Batch 41 test list (Bind shown, coins, hand bonuses, buff tips)**
- B167 Get hit by Bind (Pirate Ruffian's move): from the start of your turn the bound slot's number on the timeline is red with a chain (hover: "Slot N doesn't act this turn."); if that slot isn't built yet the new-slot tile shows the chain when it's the one you'd build; once built the slot is chained and darkened. Mostly slots 1-3, slot 4 about one time in ten. Taking the slot apart doesn't free it.
- B169 Rot works the same way: picked as the turn starts (mostly slots 1-3), its notch on the timeline is green and oozing (hover: "Slot N comes to half its total this turn."), the new-slot tile oozes when it builds that place, and the built slot shows its halved total while you plan.
- B168 The Doubloon is a d2 coin (+1 for each other coin in its slot). Upgrade any coin (Hammer, events) and it loses Coin. A save with the old d4 Doubloon loads it without Coin.
- F257 Calligrapher's die: "+1 for each ink action this turn" (a reroll costing 2 ink counts once). Dice in hand show a green +N / red -N on their corner for what they'd get wherever played: Calligrapher, Might on attack dice, Balance on block dice, keepsake bonuses. Slot bonuses still only show in the queue.
- F258 Hover any reward (fight dice, item and keepsake cards, shop, treasure): buffs and debuffs it names (Might, Balance, Bind, Mock...) get their own box under the tooltip, as keywords do.

**Batch 40 test list (Balanced, paper sounds, text colours)**
- B166 Balanced die: roll its max and "Balance" pops over it straight away; block that turn gets +1. Its text reads "If it rolls 6, gain 1 Balance."
- F254 Hovering paper things rustles (the slots' paper sound): fight reward cards (keepsake, dice, items), the slot you're about to build, paper buttons and the commit button bottom right, event choices, bounty contracts. Ink buttons, the end-turn seal and map stops keep their old sound.
- F255 Hover an item or keepsake reward card: its keywords, buffs and debuffs are explained beside it, as event choices already do.
- F256 One colour scheme everywhere text is colour-coded (bag and reward cards, tooltips, events, shop): every keyword (Sticky, Coin, Exclusive, Might, Overboard...) is violet; in a die's text every number takes its action colour (a block die's "rolls 5" has a blue 5); "3 gold", "5 health", "2 block" keep their own colours.

**Batch 39 test list (chapter events and F1)**
- F251 Events come from the chapter's own pool (island or sea as before); an earlier chapter's only once it runs dry. F1 > Events lists them as "Ch 1/2/3", this chapter's highlighted, so each can be played straight away. Chapter 2: The smugglers' cove, The master shipwright, The governor's ball, The old fortress; at sea A ghost ship, The whirlpool, A merchant convoy, The lighthouse keeper. Chapter 3: The Pirate King's hoard, The volcano forge, A duel at dawn, The cartographers' guild; at sea The kraken, Calypso's bargain, The edge of the map, Davy Jones' locker. Check each option does what it says, and that refusals (not enough gold, full item slots, bag at 6 dice) leave the choice open.
- F252 Pirate Prisoner "Drop him off": a random item and 30 gold. Clear skies "Sharpen your blades": upgrade a die of your choice (coins and d12s refused). Tattooist swallow: 5 alignment and 3 luck. Broken sails "Continue with the tear": lose 5 max health.
- F253 F1 > Run: "Jump to the next chapter" (on the map) and "Show the one-time tips again". F1 > Rooms: click a combat/event/shop/elite token to add one; "Workbench: +2 actions" while at the bench.

**Batch 38 test list (fixes)**
- B164 The Drop Anchor icon: ring at the top, curve and flukes at the bottom.
- B165 Play a 4 into slot 2 (+1 place bonus): the die shows +1 and the slot's big number reads 5. Empty slots still show the green "+1" beside the number.
- F250 The tattooist: "An anchor (40 gold)" gives a die +2 min roll (a d4 already at +2 only gains 1).

**Batch 37 test list (map and economy)**
- F244 Sea stops (each page's) are now Drop Anchor (an anchor), Open water (a sea event, "?"), the wreck or Flotsam; no more Calm water, Squall, Whetstone reef or Shipwright's buoy. Drop Anchor: sail there and two buttons appear over it: Rest (+N HP) or Workbench (greyed if no tool has work). Open water opens an event from the sea pool. The harbour before the boss reads "Drop Anchor: rest / workbench". Old saves with the old stops still work.
- F246 Workbench: two brass action pips over the rack ("Actions"). Each successful use of any tool spends one: drill twice, or drill and hammer, and so on (misses are free; loading a core is free). With none left the tools grey out and say "No actions left." The "Used" tag is gone. New tool, the Bin (drawn in code for now, a bucket): drag it onto a die and the die shrinks into it, "Gone": removed from your bag for good (not when your bag is down to 6 dice; with the Bin the workbench is worth a visit even without a core).
- F247 Shops show every tool you don't own (Hammer, Cutters, Bin) side by side, all at the same price: 100 for your first, 150 for the second, 200 for the third. Saved with the run.
- F245 Events: sea events (A Great Storm, Clear skies, Broken sails, A bird flies aboard, The Flying Dutchman, Rough tides, The constellation, The Siren's Call, A floating crate) only at sea; the other nine only on islands.
- F248 Drafting shows four pages in a 2 x 2 grid. Take one: one of the other three burns. Take another: the last one sinks too. The pages left after a burn always hold a fight (and an elite, once the elite pity is on). Heading: "Take a page. One of the others is lost." then "Take another. The last is lost."
- F249 Stops come from a chapter pool (F1 debug panel shows the tokens left): 9 combats, 3 events, 3 shops, 3 elites, plus crossroads by alignment (none at exactly neutral, up to 4 the further you lean) and a bounty board from chapter 2 once you've beaten any elite. No elite in spread 1; if you reach spread 3 with no elite fought, two pages offer one. At most one elite, crossroads, bounty or shop per page. The first stop of a run is a fight.
- F249 Bounty help: first visit to the board shows pop-ups on the contracts, the free potion and Re-roll; after taking one the map points at the top-bar contract (its hover now says it's the next elite you meet). In that elite fight a banner under the top bar shows the rule live ("Block 7 / 12", "Slots 3 / 4"...): it pulses amber at the limit and turns red "Broken" once broken. Hover it for what that means.

**Batch 36 test list (content pass)** F1 gives dice and keepsakes; every change is in \`docs/design/content-pass.md\`.
- Rarity: Invisible, Power penny, Guerrilla Coin, Anchor, Slipstream and Lookout are uncommon (not in common rewards). New plain coins (Cutlass, Buckler, Inkblot) are common.
- Protective Rigging 1 block a play; Lantern 1 block per unused die; Shipwright's Draft only your first build each turn.
- Rares: Defensive coin (a Block coin: your leftover Block carries into next turn), Tidepusher (a Block die, Overboard: heal 1 each time your Block fully stops a hit this turn), Assassin (d6, +1 min per 2 ink), Crescendo (+1 for each time it's been played this fight), Blood Reef (dealt: 1 Might, -3 health), Bulwark (deals your Block to all enemies).
- Bouncing: half its roll also hits another enemy (your target stays). Bolster: block equal to its size. Splash: -1, never below 1. Tidecaller: a Block die that heals 3 on 5+. Deflect: +2 at 6+ ink. Chainmaster's Anchor: every Followthrough bonus twice. Lucky Coin: 1 block per coin played. Small Sail: draw 1 more every turn. Medallion: below 30 or above 70.
- Shop: Lime Juice +10 max health; Salted Pork +15% rest; Pickled Cucumber +1 play and a draw on turn 1; Rum +1 max on Attack dice; Rations heal 3 and draw a die; Water Barrel 50%.
- Cores: Plumb Line die (+2 on a middle face), Spirit Level (middle faces +1), Grapnel die (one below max counts as max +2), Sounding Line (one below max draws a die). Compass and Lodestone lean fully at 30 / 70 alignment.
- Full ink: Inkpot die (+2 max ink this fight), Calligrapher's die (+1 per ink spent this turn), Sharpened Quill (shop: rerolls and redraws cost 2, the buttons show it), Captain's Logbook (boss: max ink 20, rewrite 4; the pips grow to 20).
- Infinite might: Grit die (max roll: 1 Might), Iron Grip (10 or fewer dice: Might carries turn to turn), War Drum (boss: 1 Might per die under 12 each turn).
- Valleys: Undertow die (+1 per die that rolled its minimum this turn), Riptide die (min counts as double its max).
- Coin swarm: Purser's die (+1 per coin played this turn), Doubloon (a d4 coin: +1 per other coin in its slot).
- Heavy hitters: Broadside die (+2 in slot 3+), Heavy Rigging (d8+ get +1), Carronade die (d12, uses 2 plays: "No plays left" with only 1).
- Fortress: Barnacle die (+2 after a Block slot), Spiked Hull (3 damage to an enemy whose hit your Block fully stops).
- Alignment: Mercy die (+1 alignment when played), Cutthroat die (-1), Weathervane (below 30 / above 70: every die +1). Holy and Unholy also turn up as rare rewards (and cost 70).
- New keepsakes use other keepsakes' pictures for now (art pass).
- Text: no BLK / ATK / INK left in front of players. Tidebreaker says "Block"; anywhere a die is named by size and type it reads "1d6 Attack", and a multitype die "Attack or Ink".

## 🐞 BUGS: P0 crashes, softlocks, lost runs

| ID | Bug | Where | Size |
|---|---|---|---|

All known P0 bugs are fixed, see DONE.

## 🐞 BUGS: P1 rules behave wrongly

**Combat core**
| ID | Bug | Where | Size |
|---|---|---|---|

**Dice / keepsakes / items**
| ID | Bug | Where | Size |
|---|---|---|---|

**Map / events / bounty / workbench**
| ID | Bug | Where | Size |
|---|---|---|---|

**Save / load**
| ID | Bug | Size |
|---|---|---|

## 🐞 BUGS: P2 UI / polish

| ID | Bug | Where |
|---|---|---|
| B118 | **Parked (2026-11-17).** Web build: shapes drawn in code (button panels, pips, badges, icon outlines) have jagged edges. The browser canvas is smaller than the 1920x1080 layout, so the GUI is drawn shrunk, and a web build can't turn on anti-aliasing from inside the game (desktop is fixed, B117). Fixes, best first: real art for buttons and panels (sprites are smoothed when scaled; comes with F50), or drawing the UI to a 2x surface and shrinking it with smoothing (costly, and surfaces have misbehaved on web before). | `scDisplay`, `draw_wonky_rectangle`, UI kit |

---

## 🧱 TECH DEBT / REFACTORS (highest-payoff first)

| ID | Refactor | Fixes | Size |
|---|---|---|---|
| T02 | ~~**Buff system v2**~~ built 2026-11-24 (batch 53, in testing): instances keyed by (id, permanent); a buff scales *either* stacks *or* duration (the GDD already plans this); tick once per event, outside the effect loop; source-tagged slot modifiers instead of `bonus_amount` | B21, B22, B29, B30 | M |
| T03 | **One effect dispatcher**: dice, keepsakes, items and debuffs register `handlers[$ event]`; the dispatcher does the `owner_only` uid check; fresh uid on clone | B26, B27, B43, perf | M |
| T05 | **`run` struct**: one object owns gold, HP, bag, keepsakes, items, tools, alignment and pools; `new_run()`/`end_run()` create and free everything; the save serialises this one struct with a version + RNG state | B70–72, leaks, 130 globals | L |
| T06 | **Split input/state from Draw GUI** (update in Step, render in Draw). The code currently relies on draw order for clicks and on positions computed a frame late | B63, ordering bugs | L (incremental, room by room) |
| T07 | **UI kit**: one markup format + one colour table; cached outlined text; shared `draw_die`, panel, button, scrollbar and exit-button widgets on `global.gui`; fix the `draw_wonky_rectangle` surface leak (new surfaces every frame while hovering) | B80–83, perf | M |
| T09 | **Enums instead of strings** for action types, permanence and node types (`"BLK"` vs `"BLOCK"` bugs go away) | B64, B36 | M |
| T10 | **Data tables**: `register_die()`, a cores table, an encounters table, a bounty table, `spawn_die()`, `pick_from_pool()` with empty-pool guards, an `oTool` parent for Hammer/Cutters/Drill | B07, B40, duplication | M |
| T11 | Memory hygiene (enemy lists in combat done in batch 2): CleanUp for oShopManager, treasure, bounty, world (`room_enemies`, page node lists), combat (action queue + slot lists, enemy move_history/debuffs, feed lists), oRunManager lists, event option lists | leaks | S–M |
| T12 | Per-frame performance: map `path_add` every frame; `settings.json` parsed every frame while settings is open; `clone_die` per frame in hover/workbench; `get_slot_stats`/`get_action_name` per slot per frame; 1,300 particle *instances* (Dutchman) → part system | perf | S–M |
| T13 | Delete dead code: `parse_text`, `room_to_gui_*`, ~~`add_debug_entry`~~ (removed 2026-11-16), `draw_dice_history`, `roll_id`, `global.enemy_debuffs`, `tool_list`, the deprecated "All" slot type, and the redundant deep copy in `clone_die` | | S |

---

## ✨ FEATURES: proposed vertical slice (⚠️ NOT agreed yet, see Open Questions)

Pulled from the GDD's 0.1 goals plus the playtest notes. To be cut down in discussion.

**Open from the playtests (2026-11-19 and 2026-11-20)**

- F351 (later) Show the chapter's boss at the start of each chapter and name the chapter after the boss (a simple boss page is in batch 62; the naming and a fuller preview wait).
- F352 (later) Real art for the v0.4 cast (docs/art/enemy-pipeline.md). In: Ruffian, Parrot, Baby Kraken, Turtle, Pufferfish, Captain (frames 8-13, import-enemy-frame.ps1). Every other new enemy is a tinted, resized Act 1 frame for now, and the new buffs reuse icon frames.
- F369 Act 1 enemy health pass (Jared, 2026-12-01): "some Act 1 enemies need health rescaling"; only Peg-leg is named so far (done, F368). Candidates: Brawler 26, Deckhand 23, Thug 28, Corsair Gunner 28 sit at 20-28; Pufferfish 28; Parrot 8, Seagull 6, Barrel o' Fish 12, Driftnet Fish 14, Elizabeak 12, Bill 16 are the soft ones. Needs Jared's list from play.
- F370 (built, batch 66) Dice text shows pips, not numbers, for roll thresholds (Jared, 2026-12-01). A `{pip:max}`, `{pip:min}`, `{pip:max-1}` or `{pip:5}` token in a die's description; `die_description(_die, true)` leaves a `{p5x}` word that `draw_outline_text` draws as a small face (`draw_pip_face`), measured as a digit (`strip_color_tags`); the letter says what hovering it explains (`pip_code_tip`). Cards and the die's tip draw it; other text (events, keepsakes, potions) is unchanged.
- F384 Enemy dice resolve one hit at a time (Jared, 2026-12-02): an attack of 2d6+3 lands as d6+3, then d6, each its own number, so per-hit effects and Might and Balance read clearly. Not built: Might and Balance already apply per die (intent_hits_text shows it), so the totals match; one hit at a time needs a queue of hits in oCombat's resolve states (combat_enemy_act is one process_action call today, with the enemy's pre-rolled dice read from the start each call), with deaths, Rot, Stun and on-hit effects checked between hits. Do it as its own batch.
- F371 (idea, later) Shaders on special dice: the Echo die with a trail effect, others with their own (Jared, 2026-12-01). Fits F42 (a unique look per die); shaders must work in the web build.
- F372 (art, Jared) Redo the v0.4 enemy art less "mobile game", closer to his original style, a bit ugly on purpose (H12 and F352): the prompt rules in docs/art/midjourney-prompt-rules.md need that steer.
- F353 Map icon (top right): in every room except the map and the main menu it opens a view-only peek at the map; click again to close. It never leaves the room, so nothing can be skipped or rerolled.
- F354 Block shows one shield with its number (no shield inside a shield). Buff and debuff numbers are smaller and tucked closer; the + and - sit tight against the digit.
- F355 With the Captain's Logbook the ink pips under the inkwell are 5 rows of 4 (one row = one rewrite); without it, as before. The contract banner shows the rule on line 1 and the counter ("Most dice in a slot: 0/3") on line 2 in a lighter font.
- F356 Slot move names come from the total faces in the slot (2d6 = 3d4 = 1d12), and every slot has a name, however big (five d12 reads as the top tier).
- F357 Keepsakes in the event room draw above the event box (if they still don't, say so).
- F358 Alignment fight rewards: the Holy die is always first, the Unholy die second. After your second item pick (chapter 3), the card you didn't take burns away.
- F359 Aloft (Albatross): it needs 4 hits in one turn to knock it down, and resets every turn.
- F360 Seaweed and Embers are grey and dissolve when played (the play is spent, the die never sits in the slot). Check the hand count after playing one.
- F361 Chapter 2 and 3: the first stop of every page is a combat (elite pity can still override in about 1 draft in 10, and chapter 2 and 3 may now have too few shops and events: say if the mix feels off). The boss preview shows after the quartermaster's offer; a reload at the chapter break shows both again.
- F362 F1 > O on the map shows world_state, boss_preview, book_open_scale, pages_alpha, chapter_end_alpha, new_run_offering, ui_layer: for the chapter-start soft-lock.
- F363 (art) Midjourney prompts for every enemy are in docs/art/enemy-prompts.md (67, in art order; the heading number is the sEnemies frame), rules in docs/art/midjourney-prompt-rules.md.

- F139 Giant Conch (parked by Jared, 2026-11-19; the summon intent icon is done): its echo attack uses the normal attack icon, no separate normal attack, less damage reduction (discuss numbers).
- F151 (alignment cores done, batch 20) Cores beyond weighted/loaded: every core should be worth taking (no reason to take weighted or loaded otherwise). Alignment cores (chaotic rolls the lower your alignment, central rolls the higher).
- F152 Alignment in combat: e.g. start with a d4 shaped by alignment.
- H12 Reminder for Jared: more enemy art. (Pen and coin sounds added by Jared: soQuill, soCoins.)

**From the 2026-11-22 playtest**
- F203 Keepsake idea: rerolls can't roll the same value again.
- F225 Hotkeys (playtester): Space End Turn, Tab the ink view, B the bag, 1-9 pick a die in hand.
- F226 A run log (playtester): a page in the book listing fights, picks and events.
- F211 Keepsake ideas (Jared): keepsakes that change sea stops (pick a stop's type, see the next spread's stops, a stop counts twice...).
- Sounds still to make: `docs/sound-recommendations.md` (tiers and suggestions; Jared makes them, Claude wires them in).
- Q16 Sea stop odds: agreed 2026-11-22, built as F209 (batch 28).
- **Design review (Q17, 2026-11-23).** Rules and bug fixes built in batch 35 (IN TESTING). Principles and decisions: `docs/design/principles.md`; evidence: `docs/design/content-catalogue.md` and `analysis-*.md` (power curve, archetypes, Hammer simulation `docs/design/sim/sim.js`, conflicts).
- Q17 Design chat: held 2026-11-23 (see the design review cards above). Was: after the timeline queue, go through every keepsake, die and potion and the build archetypes emerging. Shipwright's Draft needs rebalancing. Merge "when played" and "when sacrificed" into one trigger, as they're barely different now.

**Core loop**
- F02 **Rethink what happens between pages (Jared, 2026-11-17).** (Superseded by F166's layout.) Workbench part done in batch 12 (At sea). Still open: the spread-end choices themselves. Built version (2026-11-17): the workbench becomes an "At sea" step between pages (after a page's island is done, before the next), replacing the map button. You choose which dice to take from your bag (not dealt at random), up to one per tool you own (plus a core for the Drill); each tool can be used once per visit and goes back in the toolbag after. "Sail on" skips it. Like FTL's ship upgrades between jumps, or the Slay the Spire campfire, but more often and smaller. Today a finished spread offers "heal 25% or gain a core" (the design doc says 20% heal), and the workbench can be visited after every node from a map button. Jared wants to improve the between-page choices and decide whether the always-available workbench should stay as it is. Design not started.
- F03 Elite/boss chest reward
- F05 Die roll-history stats page (death/win screens and the run summary were done in batch 10)
- F06 Chapters, what's left: real art for the chapter tab, a second boss (chapter 2 reuses Barnacle Titan), a story tie-in for the chapter break, and balancing the chapter difficulty growth (+50% health, +3 attack and block per chapter, macros in scMap).

**Combat clarity** (the most common playtest feedback)
- F14 Colour-blind-safe palette: **addressed for the UI (Jared, 2026-11-20).** Every action has a glyph (sword, shield, heart, eye) on dice, slots and intent tags, on by default (batch 20), and the batch 20 palette split the blues (block is light blue, insight gold). Reopen if a tester still mixes colours up.
- F15 Summon intent icon, buff animation, clearer "Nav Chart fired" feedback

**Content**
- F20 Enemies: 31 now (Act 2 built in batch 60, Act 3 proposed in docs/design/enemies-act2-3.md) → about 50, with art (docs/art/enemy-pipeline.md)
- F21 Dice: 37 now → target? (GDD says 100 for 0.1; the playtest list says +30)
- F22 Keepsakes: 42 now (25 rollable) → finish the stubs (Deep Lens, Bandage, Lucky Coin, Crossword)
- F23 Events: 16 now → 25; "craft your own die" event
- F24 Consumables: 10 now; make them stronger (Molly didn't use any)
- F25 New debuffs from the notes: Salt Spray, Undertow, Encumbered, Rust, Frozen, Chained

**Systems**
- F30 Shop reroll + die-removal service
- F31 Workbench: choose which dice to draw; Dye tool; multiple crafts per visit?
- F32 Alignment/compass effects that actually matter mid-run
- F33 Rarity on every item + rolled offers
- F65 **Room transitions (idea, 2026-11-17).** Today rooms cut straight over. Common choices: a quick fade through black (0.2 to 0.4 s; Slay the Spire-style, cheap and clear), a themed wipe (an ink wash or blot spreading across the page, or a page turn, fits the logbook), or a short slide. Suggestion: an ink-wash wipe into map/rooms and a fast page flip for chapter changes, both under half a second so play stays quick.
- F60 **Outguess as a class idea (parked 2026-11-17).** Jared still likes Outguess (insight rolled this turn that beats your target's number halves its move, cut from batch 8 as too complex for everyone). Keep it for a future class built around reading enemies. Classes are cut for now (2026-11-15), so don't start.

**Juice**
- F40 Individual Balatro-style trigger animations per die
- F41 Room transitions, death animation, enemy sprites, particles for coins/potions/sacrifice
- F188-F192 Ink view: labelled buttons, ink pips, inky black, what changed, one name (Jared, 2026-11-22). (Built, batch 24.)
- F193 **The queue as a timeline** (Jared, 2026-11-22): enemy moves happen at a point in your queue ("after slot 2"), mixed into the left-to-right resolve; the queue fully resets each turn; new slots cost pips only (2, 4, 6...). Look: **option C** of docs/mockups/queue-timeline.html. Decisions below (DECISIONS, 2026-11-22). (Built, batch 25.)
- F42 **Unique sprite per die** (Jared, 2026-11-19): every die gets its own sprite, keeping roughly the same silhouette per size with different textures and details. Part of the art pass (F50). **Until then (Jared, 2026-11-20: Invisible and Generic look the same in hand):** dice are drawn in code by `draw_die` (scDice) in hand, slots, cards and the bag, so a per-die `look` field read there could give each die a cheap tell: opacity (Invisible at 50%), a dashed or double edge, a texture tint, numerals instead of pips, or a small corner glyph. Worth doing for the handful that get confused first (Invisible, Surge, Deepdiver), not all 37. Options mocked up in `docs/mockups/dice-tells.html` (2026-11-20); Jared picked B+D: a rarity ring on every non-starter die, and signature looks for Invisible, Echo, Deepdiver and Surge (`die_look` in scDice; add more there). Built and approved, batch 21. Jared is drawing visuals for some dice himself.

**Art direction (parked, Jared wants to discuss later)**
- F50 Decide an art style for the game. Jared isn't an artist and wants to explore AI-assisted art workflows (he's been following r/aigamedev). Covers dice, enemies, map/book, UI and backgrounds. Don't start until he raises it. Includes real sprites for the insight states (placeholders drawn by `draw_insight_icon` in scHelpers, F51).

---

## ❓ OPEN QUESTIONS (design decisions blocking work)

- Q10 UI rework direction (branch `feature/ui-rework`): `docs/design-ui-rework.md` and the mockup `docs/mockups/ui-style-tile.html` (combat before/after, palette, type, components). Waiting for Jared's approval before any screen changes.
- Q1 What is "done" for the friends-and-family build? Leaning towards 1 act + boss, but deck evolution over 3 acts (like Slay the Spire) matters to the feel. Scope may grow now that Claude is helping. *Open.*
- Q7 Resolution targets: settled by B83 (batch 12): the game is laid out at 1920x1080 and scaled to any 16:9 window, so new resolutions only need adding to the list.
- Q16, Q17: see FEATURES, "From the 2026-11-22 playtest".
- Q8 Between pages: answered by the strait and buoy (F112, F125, F126): the spread ends in sea stops on the map.
- Q18 Alignment through the chapters (2026-11-28 playtest): the alignment fight (Elizabeak and Bill) is the same in every chapter, and the Act 2/3 casts were built without it. Does each act get its own alignment fight (a Reach pair, an Edge pair)? Should the alignment dice and alignment-reading enemies (Sea's Judge, Weathervane) scale with the chapter? How fast should alignment move per chapter, and what does a chapter 3 player at an extreme alignment get?
- Q19 Solving within a turn (2026-11-28 playtest): the game reads as 'combine small dice into a big number'; Slay the Spire asks you to find the best line through effects and possibilities in the hand. Dice show only their number when dealt. Would richer dice art and a line of info on each die (type, keyword, effect) create real choices? Discuss before building. Related idea parked: moves that change when dice combine in a slot (2 Block dice and an Attack die make a different move), replacing the +1 slot bonus.
- Q20 Inverse cores (2026-11-28 idea, fits the stowaway dice): cores that make a die roll its low faces more but give a second effect (a 'broken' core: rolls 1 more often, +2 coins whenever the die is drawn). Pick a family and effects.
- Q21 Dead Weight (2026-11-28 idea): a junk die that stays in its slot instead of dissolving, forces you to play it, and gives -3. Decide whether an enemy move should add one.

## 📌 DECISIONS

**Rejected or settled: don't re-propose** (read this before suggesting anything new)
- Chapter scaling of enemy numbers: no. Values are hard-coded per enemy (2026-11-28); only the 20% attack boost stays.
- Temporary Might or Balance: gone, they are always permanent (2026-11-28).
- Four Act III regions and three classes: cut (2026-11-15). Outguess: cut, parked as a class idea (F60). Next-turn intents: cut (F17).
- Removing the map lock: no, it is a pillar. Two bounties on the board: on purpose.
- Calling Insight "Ink": tried, unclear (2026-11-16).
- Save compatibility across dev versions: doesn't matter, don't spend effort on it.
- Placeholder looks: a colour wash on an enemy is a stand-in only; real art is `c_white`, size 1 (2026-11-29). Regular and creature art draws at scale 0.225, elites 0.30. Humanoid elites and bosses have adult proportions, regulars stay chibi.
- Subagents: only when Jared asks (2026-11-29).
- Game text: as short as it can be, nothing explaining where a thing is.

- 2026-12-01 **Playtest read (Jared):** the pacing of a run feels good, so don't retune run length. Builds and mechanics are only scratched; many more playtests are needed to see where the fun is (Q19 is the open design thread).
- 2026-11-28 **Roadmap:** v0.4 = the art pass and more content; then look at meta progression for v0.5 or v0.6. Marketing and Steam page timing are in docs/marketing/plan.md (a Steam page after v0.4, no heavy devlog).

- 2026-11-22 **The free workbench (F224):** no slots; tools work where they land; each tool once per visit (a "Used" tag); misses cost nothing; hovering a tool over dice says what it will do instead of a faded preview; dice from the bag any time, no limit; Continue sends the table's dice back.
- 2026-11-22 **The queue shows four places (F205):** your slots, the one to build, locked ones up to four; a move is moved by dragging its handle along the track for 4 ink (F206), not by arrows.
- 2026-11-22 **Sea stop odds (Q16, F209):** Calm water 1 to 5 by missing health; Shipwright 3, +2 per core held up to +4; a core held two spreads without a Shipwright guarantees one; at full health the safe stop is the Shipwright when a tool has work.
- 2026-11-22 **Enemy block (F196):** an enemy's block lasts until it acts again; a new Block replaces it rather than stacking (enemies built to keep block still do).
- 2026-11-22 **The queue as a timeline (F193):** every enemy move happens after one of your slots, shown on a track over the queue (option C). A move after a slot you haven't built happens at the end. Block counts from the moment its slot resolves, so a hit before your Block slot gets through. An enemy killed or stunned before its point loses that move (its marker stays, greyed). Ink can move an enemy's move one slot earlier or later for 4. Where a move lands is rolled each turn, except moves that always come first (after slot 1) or last. The queue fully resets every turn: you start with one slot, new slots cost 2, 4, 6... pips (no dice minimum), and the dice that build a slot act in it that turn, then are discarded. Dice keep owning their action and number; colour still gates the action.
- 2026-11-22 **Ink view:** keep the mode, label every action, ink as pips, ink is inky black, show what changed, call it ink everywhere.
- 2026-11-21 **Map layout B+:** every page you draft brings a sea stop after its island; the buoy and the four-way strait go; one of the three offered pages always carries Calm water or the Shipwright; a harbour (rest or refit) before each boss. Sea pages (option D) stay an idea for later.
- 2026-11-19 **Balance (Q11-Q14, after Molly's playtest):** start on 60 HP; every enemy attack hits about 20% harder from chapter 1 (`ENEMY_ATTACK_BOOST`). Sparing pays a third of the bounty, killing all of it. A chapter is 3 drafted spreads, then the boss. The strait no longer heals for free: Calm water (heal 30%) is always one of its stops. The intent reroll cost stays as it is for now.
- 2026-11-15 **Action queue:** settled as "permanent dice eject on their second turn". Other ideas stay in the notes.
- 2026-11-15 **Map lock stays.** It's a design pillar: "pick 1, lose 1, gain the last" choices like the rewards. Look for more places to use it.
- 2026-11-15 **Scope cuts:** no four Act III regions, no 3 classes (F04 classes removed). **Alignment stays** in this build (F32).
- 2026-11-15 **Platform:** a web build on itch.io for early playtests (keep exe as the dev/reference build); Steam is the long-term goal. See H07.
- 2026-11-16 **Bounty board:** two bounties are offered, on purpose (Jared likes the choice). The potion on the bounty board is free.
- 2026-11-16 **Intel rework:** enemy intents are always shown. On screen intel is called **Insight** (Ink was tried and felt unclear); the code keeps INTEL. Three states, named like reading an old logbook: **Faded** (0+, see ranges), **Legible** (5+, exact numbers), **Quill** (10+, rewrite one intent per turn; you choose to change it, the enemy picks the move). Below 0 (Overwhelm) the page is **Blotted** and intents are hidden. Insight dice roll in the queue and count next turn (a this-turn-only version was tried and reverted: dice could never reach Legible or Quill in time). Outguess (a this-turn effect: beat your target's number to halve its move) was built and cut: too complex. Rolling on play was tried and reverted. You can always change target, except while Overwhelmed.

---

## ✅ DONE

**Play-tested and approved by Jared (2026-11-23), on `dev`**

| Batch | Cards | Branch / commit | Status |
|---|---|---|---|
| 35: design review rules and fixes | F236, F237, F238, F239, F240, F241, B163 | `dev` (pushed) | **Approved (2026-11-23).** Hammer merges lose 2 sides, the Drill works any number of times, builders count as played, elites and bounties each chapter, a treasure stop opens spread 3, Overboard on heal dice, 17 content bug fixes. |
| 34: sounds, neow speed, intents in place, item rewards | F234, B161, F235, B162 | `dev` (pushed) | **Approved (2026-11-23).** Clacks, rubble on a build, paper on a type change, small rocks, a quill on errors; writing "neow" no longer freezes. |

**Batch 35 test list (design review rules and fixes)** F1: Give all tools, add cores, jump rooms.
- F236 Workbench: hammering two dice makes a die 2 sides smaller than their total (d4 + d4 = d6, d6 + d6 = d10); the hover says the size. d12 at most.
- F237 The Drill isn't used up: load a core, drill, load another, drill again in the same visit. The Hammer and Cutters still get the "Used" tag.
- F238 Building a slot counts as playing its dice: Protective Rigging's block, Eye patch's ink, Topographic Map, Harvest's gold, Invisible and Echo fire for builders too. A builder whose own "when played" effect fired can't be taken back (the slot stays). Lead Line fires that effect once more, in the new slot.
- F239 Chapters 2 and 3 have their own elites (up to 3), bounty board and crossroads fight.
- F240 Spread 3 of every chapter (drafting after the second spread): no treasure on the pages; a breathing "Treasure" stop sits in the sea before the left island. The islands say "Open the treasure first." until you click it; the ship sails there and the treasure room opens with a keepsake. Back on the map it's ticked and the islands are open. Quit inside the treasure room and Continue: the treasure is still waiting, with the same keepsake.
- F241 Heal dice (Tidecaller, Tidepusher, Defensive coin, a heal coin from the Cutters) show the Overboard keyword (a curling wave). When their slot acts at End Turn they sink off the bottom of the screen with bubbles and aren't dealt again this fight (not in the discard pile). After the fight they're back in your bag. Taking one back before End Turn still works.
- B163 Black Purse pays 3 gold per slot you had (most slots at a turn's end). Crescendo's minimum grows once per play (not twice) and doesn't wipe Whetstone bonuses. Chainmaster's Anchor reads "The first Followthrough bonus each turn counts twice." Artisan's Ember: the grown die re-rolls at its new size straight away. Rusty Rudder and Navigation Chart don't fire every roll on a die that can only roll one number; Rudder never hits for 0. Lodestone's text: "The lower your alignment, the more it rolls its lowest or highest. At high alignment, never them." Bell and Dome keep their shape on a die with a raised minimum. Rum, Weapon Polish, Shield Plating and Book of Secrets go by the die's own type; Rum never makes a die roll 0. Tidepusher: "If it rolls its max, heal 1 more." Polished Sextant goes by the die's size. Barrel's potion with full item slots says "Item slots full" (it can't be kept in a fight). A shop never offers the same die twice. Lantern of Patience pops once at End Turn, not all through the round. Assassin's minimum stays below its max. "Rigger's Tonic". Holy and Unholy cost 70.
- Note: the type keepsakes now go by the die's own type, so a multitype die (the Defensive coin) only gets the bonus for its first type. Say if that feels wrong.
- Not fixed yet: the Bouncing Die still changes your target for later dice (the fix needs checking in play).

**Batch 34 test list**
- F234 A die dropped in a slot or on the new-slot tile: a wooden clack (soClack1-4). An ink die still sounds wet.
- F234 A slot being built: rubble. Taking a die back: unchanged.
- F234 Right-click a slot to change its type: a paper rustle (instead of the slot-place sound).
- F234 The discard pile shuffled back into the bag: small rocks (soSmallRocks1-5). Also at the workbench: with the hammer's chips, and as grit while the drill turns.
- F234 Hovering a built slot (or a quartermaster's card): soPaper5, 30% quieter, with more pitch and volume spread, and not again within 70 ms when you flick across them. The new-slot tile has the old click (soSlotHover).
- F234 The quartermaster's offer (start of a run): hovering a card plays the slots' paper sound (soPaper5).
- F234 After a reshuffle, the dice dropping into the bag rattle softly (soDiceRolling, quiet).
- F234 An ink die played (slot or tile): a quieter clack under its wet squelch.
- F234 Any error message ("Not enough ink", "No plays left"...): a quiet quill scratch (soQuill), once per new error. Say if it's confusing with the ink view.
- F235 The track: with four places always in view, every enemy marker sits at its own gap, even over slots you haven't built (a move after slot 3 shows after place 3). A move that comes last (big hits, Mimic, Rest...) sits at the very end of the track instead of after your last built slot, so it doesn't jump when you build. When things happen is unchanged: past your built slots, they act at the end in track order.
- B162 Normal fights offer items again: the chance starts at 30%, each fight without an item reward adds 20% (more with luck over 50, less under), and an item reward takes 30% off (never below 10%). It used to add nothing at normal luck, so after the first item reward none came again.
- B161 Writing "neow" in the ink view: no freeze. (The recognizer now gives up on a template as soon as it can't win, and only reads the letters when the whole already looks like the word.)
- F231 Lowercase "neow" reads more easily: an "n" written in one stroke is known, and a big "w" is allowed for (on simulated writing, 18-20 in 20 for plain writing, most of the time for a big w; "now", "new", "meow", "neon" still never).

**Approved by Jared (2026-11-23), merged to `dev`**

| Batch | Cards | Branch / commit | Status |
|---|---|---|---|
| 33: workbench feel, Neow | F232, F233, B160 | `fix/playtest-11-22`, merged into `dev` | **Approved (2026-11-23).** Dice dealt onto the bench as in a fight, tools held by their handles, a real hammer swing, a wider reach, cores kept when hammering, fading hammer marks, "Neow". |
| 32: slot number, ink sound, more ink eggs | F227, F228, F229, F230, F231 | `fix/playtest-11-22`, merged into `dev` | **Approved (2026-11-23).** A slot's big number is its dice, the place bonus only on the die; ink dice resolving sound wet; the drawn die takes big-circle pips; "+1" and "neow" eggs. |
| 31: the free workbench | F224 | `fix/playtest-11-22`, merged into `dev` | **Approved (2026-11-23).** No slots: dice anywhere on a plank table, tools on a rack that work where they land, dice from the bag any time. |
| 30: playtester notes (itch, 2026-11-22) | B156, B157, B158, B159, F215, F216, F217, F218, F219, F220, F221, F222, F223 | `fix/playtest-11-22`, merged into `dev` | **Approved (2026-11-23).** Only what you can afford is in colour in the ink view, alignment named as alignment, a slot's bonus under its total, Kill coin counts on the tile, a fight on every draft, green extra plays, rewards close themselves, event words explained, take-back fixes. |
| 29: ink cursor, room for three enemies, burning rewards | B155, F183, F184, F212, F213, F214 | `fix/playtest-11-22`, merged into `dev` | **Approved (2026-11-23).** Quill cursor by default in the ink view, no mouse hint, enemies clear of the four-place queue, drag the marker itself (grip at its end), ink take-back sound, ship's bell, torch on burns, the locked item reward burns. |
| 28: queue and ink view | B152, B153, B154, F205, F206, F207, F208, F209, F210 | `fix/playtest-11-22`, merged into `dev` | **Approved (2026-11-23).** Four slots always in view, drag a move along the track, click intents in the ink view, dice dealt in an arc, sea stop odds, the settings not inked, d4 text centred, the track lifts over a hovered slot, an ink easter egg. |
| 27: sounds | F204 | `fix/playtest-11-22`, merged into `dev` | **Approved (2026-11-23).** Jared's new sounds wired in. |
| 26: playtest notes 2026-11-22 | B147, B148, B149, B150, B151, F196, F197, F198, F199, F200, F201, F202 | `fix/playtest-11-22`, merged into `dev` | **Approved (2026-11-23).** Two crashes, the island flash on the page turn, a wrong padlock in slot 1, enemy block lasts until it acts again, ink buttons stand out, d6 ink slosh, linked stop badge, keepsake reward cards, min roll cap, the wreck with full slots. |

**Batch 33 test list**
- F232 Workbench: dice from the bag are dealt as in a fight: one every 0.1 s with the roll sound, tumbling, slowing in and landing on their spot with a small pop (no face). Landings and crafts bounce less.
- F232 The drill is held just above its chuck (where the core sits; its tip works below the cursor), the hammer low on its handle (its head works above it), the cutters in the middle. Aim with the rings.
- F232 The hammer, like the old one: its head tips back to the right, then it thwacks down to the left, turning anticlockwise; the hit lands on the way down with the head on the gap (harder shake, more chips), a small bounce, then back to the rack. Misses swing the same way.
- F232 Every tool finds a die from further away (about a die's width either side); the hammer finds a pair whose gap is near the head, up to 240 px apart.
- F233 Hammering a die with a core and one without: the new die keeps the core (the hover says "It keeps the core."). Both with cores: one of them at random ("It keeps one of their cores.").
- B160 The dark marks left after hammering were the hammer's dents in the table, not dice shadows. They're lighter now and fade away in 3 s.
- F231 "Neow" with a capital N pays out too (simulated writing: about 3 in 4 tries; "Meow", "Now", "New", "Neon" never).

**Batch 32 test list**
- F227 (replaces F217) A slot with dice: the big number is what its dice come to (a 3 in slot 2 reads 3, not 4); the place bonus is the small green badge on its first die. An empty slot still shows its green "+1" / "+2" in the middle.
- F228 An ink die's slot resolving at End Turn plays soInk2 (the wet sound it makes when you move it).
- F229 Ink easter egg (the drawn die): the four pips can be small circles as well as dots (up to about a third of the triangle's size, roughly round and closed).
- F230 Ink view, once a run: write "+1" (a plus from two crossing strokes, then a 1 to its right, at least as tall as the plus). It lifts off as "+1 play" and you have one more play this turn.
- F231 Ink view, once a run: write "neow" (print or joined up, on one line). It lifts off as "+100 gold". Tested on simulated writing only: plain letters pass almost always, a very narrow "n" about half the time; "now", "new", "wow", "neon" and scribbles don't. If yours doesn't take, tell me how you wrote it.

**Batch 31 test list (the free workbench, `fix/playtest-11-22`)** F1: "Give all tools" (new, under "Complete this spread"), a core from the items list, then rooms > Workbench.
- The room: a plank table with a pinned "Shipwright's bench" sheet, a pegboard rack on the right with your tools hanging on brass pegs, Continue bottom right. The toolbag no longer drops open here.
- Dice: a note on the bench opens the bag; take as many as you like (Confirm with any number). They fly out one after another onto free spots, land with a pop. The bag icon works any time for more. Drag dice anywhere; they push gently apart; hover one for its tip. Drop one on the bag icon to put it back.
- Drill: drag a core from your items onto the drill: it sits glowing in the chuck (while you carry a core, the empty chuck has a pulsing brass ring). Pick up the drill, its tip under the mouse; over a die: "Add the ... to this die." with a brass ring. Let go: it plunges, spins with sparks, the die shakes, the core sinks in (flash, ring, its name floats up); the die has a small gem on its corner. Over a coin or with no core loaded it says why and goes back.
- Hammer: two dice side by side (under 200 px apart). Hold the hammer over the gap: both get rings and a cross marks where the head lands, "Combine these dice into a dN." Let go: wind-up, slam, shake, wood chips, a scuff on the table, and the new die springs up under the head. Different types or over 12 sides: the text says so in red; swing anyway and they jump apart, nothing used. A swing at bare table thuds (a scuff); at one die it hops: "Needs two dice side by side." Misses never use the hammer.
- Cutters: over a die bigger than a coin: "Cut it down to a dN and get a coin." Let go: a snip, paper bits, the die shrinks a size and a coin of its type hops out to the side. A d4 with a core warns that its core is lost.
- Each tool works once: back on the rack it's greyed with a paper "Used" tag; hovering says so, clicking says "Each tool works once per visit." Right click puts a tool in hand back.
- Continue: every die on the table flies back to the bag, a loaded but unused core goes back to your items, then the map.

**Batch 30 test list (an itch playtester's notes)**
- F215 Ink view with little ink (say 2): dice you can't reroll or redraw, intents you can't reveal or rewrite and track markers you can't move are drawn in ink like the rest of the page; only what you can afford stays in colour. Buttons you can't afford are parchment with an ink outline instead of grey. Hovering an inked marker still says what it is (and pressing it says "Not enough ink").
- F216 Alignment says alignment: Lodestone and Compass Core ("The lower your alignment..."), Medallion of the Sea ("while alignment is below 20 or above 80"), Kill / Spare ("Lose 5 alignment" / "Gain 5 alignment"), the crossroads tips and map node, the Siren's Call options, the compass tooltip, and the popup under the compass ("+5 alignment").
- F217 A slot's place bonus sits small and centred under its total ("4" with "+1" beneath), not beside it. An empty slot still shows its bonus in the middle.
- F218 Kill coin on the new-slot tile: its +2 counts toward the pips (rolled 2 shows 4 of the pips), because the tile becomes the last slot. In the last slot it's +2 as before.
- F219 Drafting: at least one of the three pages always has a fight. After 4 stops in a row without a fight, every page offered has one (its first stop that isn't a treasure becomes a fight). Saved with the run.
- F220 Plays above End Turn: extra plays (a stowaway, Shipwright's Draft, the event's extra play next fight...) are green tokens at the end of the row and get used first. Hover: "Green ones are extra."
- F221 Fight rewards: take a die (or a keepsake) and the page moves on by itself once it has flown to the bag; on the last page it closes.
- F222 Events: hovering a choice that mentions alignment, luck, a shop keepsake or max health explains those words.
- F223 Dice text says Block / Attack / Heal / Ink, not BLK / ATK / HEAL / INK (Deflect Die and others).
- B156 A die that built a slot alongside one whose "when sacrificed" effect fired (a coin) now says "It built this slot with <that die>, whose effect can't be undone." (it used to claim its own effect had fired). Every die on the tile when the slot builds counts as building it.
- B157 Dice on the new-slot tile only say "Click to take it back." when they can come back. (A playtester's tile dice wouldn't come back; I couldn't find why in the code. If you can make it happen, tell me what was on the tile and how it got there.)
- B158 Guided fight: take the Block die back out of slot 2 after building it, and you can drop it on the tile again to rebuild the slot.
- B159 Settings > Display: "Action icons on dice" no longer runs into its checkbox (the controls sit clear of the longest name).

**Batch 29 test list**
- F212 Ink view: the cursor is the quill everywhere, and the normal pointer over anything you can click or drag (dice, intents, buttons, handles, the inkwell, Done). Drawing keeps the quill. The little mouse hint is gone.
- B155 A fight with three enemies: the queue (four places) and the enemies no longer overlap; the enemies stand to its right (closer together if needed).
- F213 Ink view: no separate move handle. Each track marker is wider, with a small grip (two arrows) at its right end and the 4-ink pip on its corner, and its edge sloshes when you can afford it. Grab the marker anywhere and drag it: it follows the mouse and a line shows the gap it will land in; let go there to move it for 4 ink. Stacks are no taller than outside the ink view.
- F214 Taking an ink die back out of a slot (or taking apart a slot it built): soInk2, not the rubble.
- End Turn rings soShipBell.
- F184 The draft page burning plays soTorch.
- F183 Item rewards: the card your first pick locks away burns up (like the draft page, with soTorch) and is gone, instead of chains.

**Batch 28 test list (queue and ink view)**
- F205 The queue always shows four places: your slots, the new-slot tile, then faint locked ones with the pips each will need (4+, 6+). Build past four and the tile appears after them as before. The track's notches run over all four. Enemies whose move is past your last slot now act in their order on the track (an earlier point first), not in list order.
- F206 Ink view: the Earlier/Later arrows are gone. Each marker on the track has one small handle (two arrows) hanging under it. Drag it along the track: a line shows the slot it will land after; let go there and it moves for 4 ink. Letting go where it started costs nothing. Can't afford it: "Not enough ink" when you press it.
- F207 Ink view: the eye and quill overlap the bottom of the intent tag. Left-click the intent itself to Reveal, right-click to Rewrite (like a die's reroll and redraw). The little mouse now sits just below-left of the cursor instead of between the buttons, for dice and intents; a button that does nothing there is faint.
- F208 Dice are dealt in a slight arc: the two ends level, the middle ones highest (up to 32 px with a full hand).
- F209 Sea stop odds: Calm water is rarer at full health (weight 1) and commoner when hurt (up to 5). The Shipwright is commoner with cores in your item slots (+2 each, up to +4). Hold a core through two spreads with no Shipwright offered and the next spread has one. At full health, the spread's safe stop is the Shipwright when a tool has work.
- F210 Easter egg, once a run: in the ink view draw a triangle in one stroke, then tap four dots inside it. The drawing lifts off as a generic d4, "Drawn die", that always rolls 4, and flies to your bag. (Big enough: at least 60 px across.)
- B152 Open the settings (or the bag) while the ink view is open: the menu is drawn normally, not inked over.
- B153 A die with no number showing (an ejected die, the reward fly-in): its "d4" sits in the middle of the shape, even while it turns.
- B154 Hover a slot (it grows): the track line and its notches lift with it instead of being covered.

**Batch 27 test list (sounds, F204)**
- Dice rattle as they're dealt; a slot resolving no longer plays the dice roll.
- Alignment: each mote chimes as it lands on the compass, rising through a gain; a loss falls in pitch instead (GameMaker can't play a sound backwards: export a reversed soAlignment and I'll swap it in).
- An enemy's Bind (and the barnacle bind): rope. An enemy's Spines: thorns.
- Ink view: opening it plays soQuillStart; drawing loops soWriting while the pen moves and stops when it rests or lifts; spending ink plays one of soPaper1 to 4.
- Any potion: one of the three bubbles.
- A stowaway going off at End Turn (Anchor, Slipstream, Lookout; or played, with Windbound Charm): the barrel.
- An ink die onto the new-slot tile: soInk1 (other dice keep the old sound). An ink die picked up, or placed in a slot: soInk2.
- Hovering a slot or the new-slot tile: soPaper5.

**Batch 26 test list (`fix/playtest-11-22`, off `dev`)**
- B147 Map: no crash from the chapter tabs (tab_pull read before it was set).
- B148 An enemy's Overwhelm when that enemy has died or fled: no crash at the start of your turn; the target just isn't locked.
- B149 End a spread: as the page turns, both pages' islands and stops fade out and stay gone (the left island used to vanish, then pop back).
- B150 A die that built a slot last turn, played into slot 1 this turn: no padlock, and you can take it back.
- F196 Enemy block lasts until that enemy acts again, then goes. A new Block replaces the old amount, it doesn't add (enemies that keep their block, like Harden Shell, still do). An enemy that blocks after your last slot still has that block through your next turn, until it acts.
- F197 Ink view: Reveal, Rewrite, Reroll and Redraw are solid ink discs with pale icons, a black rim and a shadow; one you can't afford is grey. They should stand out under the intents now.
- B151 The inkwell doesn't grow or show its tooltip while the rewards are up.
- F198 Ink d6s: the sloshing rim reaches about twice as far out as before (other sizes unchanged).
- F199 Linked stops (drafting): the brass ring is twice as thick, with a small brass chain-link badge on its bottom edge.
- F200 Keepsake rewards (elites, bosses) are paper cards like the dice and item rewards: dealt face down, flipped in turn, the keepsake on the card's top edge, its name and what it does; hover lifts one, click takes it. No rarity gem (keepsakes have none). The treasure chest is unchanged.
- F201 +1 min roll (Chainshot, the tattooist's anchor, Whetstone reef): picking a die whose lowest roll already equals its highest says "Can't go higher" and doesn't take it.
- F202 The wreck with full item slots: it stays the wreck (no longer Calm water). Reach it: its core waits mid-screen with "Item slots full", "Right-click an item to delete it." and Sail past. Delete an item and the core goes into the free slot; or Sail past to skip it. The ship sails on once it's settled.


**Hotfix approved by Jared (2026-11-22), released as v0.2.1 on `main`**

| Batch | Cards | Branch / commit | Status |
|---|---|---|---|
| v0.2.1 hotfix | F185, F186, F187, B145 | `hotfix/v0.2.1`, merged into `main` | **Approved, released as v0.2.1.** Linked treasure and elites when drafting, 4 spreads a chapter, Cursed Heart -2 pips, the workbench picker's phantom pick. Version 0.2.1 in the menus. |

**v0.2.1 test list (`hotfix/v0.2.1`)** Open this branch in GameMaker (it shows 0.2.1 in the menus) to test and export.
- F185 Drafting: when two or more pages offer a treasure (or an elite), those stops get a breathing brass ring and a dashed brass line runs between them across the cards; hover one: "Only one page can keep this." Pick a page with the treasure: the page that burns goes, and on the page you're given, its treasure shows until the burn ends, then shrinks, puffs and pops into an Event (an elite into a Combat); you're given the page right after. With no treasure picked, nothing changes.
- F186 A chapter is 4 spreads, then the boss: check the progress markers under the book, the chapter tabs' "N more spreads" and the pause menu's "spread N of 4". A save from before loads with a fresh book.
- F187 Cursed Heart: "New slots cost 2 fewer pips." Slot 2 needs 1+, slot 3 4+ from 2 dice, slot 4 7+ (the tile shows it).
- B145 Workbench: clicking "Open the bag" (or the tutorial's note) no longer picks the die under the mouse when the bag opens; nothing is picked until you click a die.

**Play-tested and approved by Jared (2026-11-22), merged to `dev`**

| Batch | Cards | Branch / commit | Status |
|---|---|---|---|
| 25: queue timeline | F193 | `feature/queue-timeline`, merged into `dev` | **Approved.** Enemy moves act between your slots, shown on a track; the queue resets each turn; slots cost 2, 4, 6 pips; ink moves a move a slot for 4. |
| 24: map click jump, ink view | B146, F188, F189, F190, F191, F192, F194, F195 | `feature/ink-view` and `fix/map-click-jump`, merged into `dev` | **Approved.** The map click jump; the ink view labelled, ink pips, inky black, what changed, one name: ink. |

**Batch 25 test list (`feature/queue-timeline`, off `feature/ink-view`)**
- F193 A track sits over the queue: numbers over your slots and the new-slot tile, nothing further. A move set past the tile shows at the tile, whose number reads "2+" (no long lines over the enemy). Each enemy has a letter in a coloured circle on its intent tag, and a marker with the same letter, icon and number riding the track at the gap after the slot where it acts. Two in one gap stack. Hover a marker: its move and "After your slot 2." / "After your last slot."
- F193 End Turn: your slots act left to right and each enemy acts at its gap, between your slots. A marker past your last slot acts at the end. Block made before a hit stops it; a hit before your Block slot gets through.
- F193 Kill or stun an enemy before its gap: it doesn't act and its marker greys. One you kill after it acted doesn't break the turn (watch for the next turn starting normally).
- F193 Fixed timings: Mock, Peck, Coil, buffs and most debuffs come after slot 1; Mimic, big hits (Heavy Swing, Crushing Slam, Volley Fire...) and Rest come last; Peg-leg's Escaping after slot 2. Everything else is rolled 1-4 each turn.
- F193 The queue resets every turn: next turn you're back to one slot (a slot a Sticky die is in stays). Slot 2 costs 2 pips, slot 3 4, slot 4 6; one die can build a slot if it's enough. Enemy block is gone at the end of each round.
- F193 Ink view: an arrow either side of each marker on the track (4 ink each) moves it a slot earlier or later; "After your slot N." floats up. Hovering one flickers the 4 pips it costs. Earlier stops at slot 1, Later at "last" moves. Nothing extra under the intents any more.
- Intent tags over enemies are their normal size again (the letter badge was shrinking the number).
- d4s and d6s side by side sit level everywhere dice are drawn (hand, slots, bag, rewards): the triangle used to sit high. Check d4 pips are still centred in the triangle, and d10s too if any show.
- Wet ink edge v3 (docs/mockups/wet-ink-edge.html): in the ink view the ink edge of everything you can afford sloshes, each on its own: Reroll and Redraw each have their own edge (no shared container round both), and so do Reveal, Rewrite, the track arrows and the ink edge round each die. The swell is about a third bigger than v2. Check it doesn't slow the game down.
- Doodles: in the ink view, left-drag anywhere that isn't a button, a die, the inkwell or Done to draw in ink (thinner when you move fast). Each stroke fades out 6 s after you finish it; closing the log wipes them.
- Dealing is quicker (a die every 0.1 s, a shorter tumble), and each die flies straight to its own spot in the row and lands on it: nothing shuffles along as the rest arrive. Same for dice taken back from a slot.
- Ink view buttons are all round icons: over each die, Reroll (a die in a turning arrow) left and Redraw (a die between two arrows) right; under each intent, Reveal (an eye) and Rewrite (a quill). Point at a die or its buttons: a small mouse appears between the two, its left button lit for Reroll, right for Redraw; the tooltips say "Or left-click the die" / "Or right-click the die".
- Ink costs are pips with the number in (like the pips under the inkwell), about 20% bigger, on every ink button and on the track's arrows, and always on top of the sloshing edge. The tooltip's cost tag uses a pip too, not the old eye/drop.
- The ink buff under you (ink coming next turn) shows as a small inkwell, like the ink view's button.
- Stacked markers on the track: the lower marker is drawn over the line coming down from the one above it.
- No extra pause after your last slot: enemies left to act go straight away, as they do mid-queue. (Keepsakes on "your turn ends" fire once, not once per enemy left.)
- Slowdown while drafting (quartermaster pick and the two pages) should be gone: the island mask on each draft card now only runs over the card, not the whole screen.
- The discard bag sits a little further left.
- Ink dice (pure ink, like the starter Ink die): an ink-blue rim over the black outline that swells and ripples all the time, out of the ink view too. When one moves the rim bulges out behind it; a fast move throws a couple of drops. No lighter dot running round the edge any more.
- F193 Bind and Rot pick their slot when you end your turn, from the slots with dice (Rot's slot flashes green). During your turn no slot shows as chained or rotten, and you can play into any of them.

**Batch 24 test list (`feature/ink-view`)**
- B146 Click a stop on the map: the stop and its dotted courses stay put (they jumped down for a moment); the ship still sails to it and lands just below it.
- F188 The ink view keeps its mode but every action is a labelled button: over each die in hand, "Reroll" and "Redraw" stacked, each with its cost (an ink drop and a number); under each enemy's intent, "Reveal" (if its number isn't shown) and "Rewrite" (if it can change its move). Click a button to do it; left/right-clicking a die still works too. A button you can't afford is faded and says "Not enough ink". End Turn reads "Done" while the log is open.
- F189 Ink shows as pips under the inkwell, in and out of the log: two rows of 6, filled in ink; hover an ink button and the pips it would spend flicker. Below 0 (Blotted) it shows the red number.
- F190 Ink is an inky black everywhere: ink dice (they were yellow), ink slots, the inkwell's ink, the ink view's edges and buttons. Ink numbers and words on dark backgrounds are a pale ink blue so they read; on paper they're near black. Things that only used the old yellow as a highlight (keepsake names when they fire, "Valley!", the armed keepsake ring, potion targets) stay gold. Check ink dice read on the felt (white pips on the dark die).
- F191 What changed: a reroll floats "2 to 5" over the die, a redraw "Redrawn", a reveal "Exact: 7" over the intent, a rewrite "Old move to New move".
- F194 Action glyphs on dice are off by default (Settings > Display > Action icons turns them on). Your saved setting is reset to off once.
- F195 The hand is always one even row across the tray: dealt dice fly to its right end and the rest shift to make room; a die you drag and drop back slides into place. The ink view uses the same row.
- F192 One name: insight is now ink in all the game's text (tooltips, dice, keepsakes, the bag filter "Ink", slot type "INK", the run summary). The starter die is called "Ink"; old saves still load it.

**Play-tested and approved by Jared (2026-11-21), merged to `dev` (released as v0.2.0, 2026-11-21)**

| Batch | Cards | Branch / commit | Status |
|---|---|---|---|
| 23: map layout B+, new-slot tile, quartermaster, map and reward polish | F166, B36 (change), F167, F168, F169, F170, F171, F172, F173, F174, F175, B143, F176, F177, F178, F179, F180, F181, F182 | `feature/map-passages`, merged into `dev` | **Approved.** Every page brings its own sea stop; the buoy and the four-way strait are gone; a harbour before the boss. Generic dice help build a slot once a coloured die is on the tile; the tile shows how many dice it needs; the quartermaster's offer is a dark window. Map polish (icons, labels, waves, smaller ship) and reward cards (die over the edge, items as cards). |
| 22: guided first fight, generic dice | F153, B36 | `feature/tutorial-rewrite`, merged into `dev` | **Approved.** The guided first fight is back, rewritten for rolled dice and ink; generic dice can't build slots. |

**Batch 23 test list (`feature/map-passages`)** Layout B+ of docs/mockups/map-layouts.html. Start a new run (a save from before still loads: its current spread has no sea stops and ends at calm water).
- Drafting: each of the 3 page cards shows its sea stop on its bottom right corner, with its name; hover for what it does. The three are always different, and at least one is Calm water or the Shipwright (the Shipwright only while a tool has work). A locked page's stop fades with it. Once you've picked a page, its stop shows on the book where it will be, past the island.
- Sailing: after the left island, its stop (between the pages) breathes; clicking the right island says to sail through the stop first. Click the stop: the ship sails there and it happens (Calm water heals if you're hurt, the Shipwright opens the workbench, the wreck gives a core, the reef or squall open the dice picker, flotsam gives gold), with an ink stamp; then the right island. After the right island, its stop past the page works the same, then the ship sails off and the page turns. A stop you can't use when you get there (no tool has work, item slots full, 6 dice or fewer for the squall) becomes Calm water.
- Courses on the chart: in from the book's edge, through each island, through each stop; no more sail-past route or fork.
- The boss spread: a harbour on the left page with two moorings, "Harbour: rest" (Calm water) and "Harbour: refit" (the Shipwright, greyed if no tool has work). The boss can't be clicked until you've moored at one. Refit opens the workbench; coming back, the boss is next.
- Continue: quit after sailing through a left stop, or from the workbench, and Continue: the stop stays used (ticked), you aren't offered it again.
- Tips: the first-voyage drafting note and the at-sea and spread-end tips describe the new layout; the toolbag's tip mentions the Shipwright and the harbour.
- B36 (change, Jared 2026-11-21) A generic die can go on the new-slot tile once a coloured die is there (before that it's refused with the reason, and the tile says so while you drag one over it). Take the coloured die back and the slot won't build from generic dice alone: it waits for a coloured one.
- F167 The new-slot tile says how many dice it needs: "6+ pips" inside as before, and above it a faded d6 outline for each die it needs (one for slot 2, two for slot 3, three for slot 4), gently pulsing (dimmer while a slot is still empty). Dropped dice take the outlines' places; hover the outlines for a reminder. Check the outlines and the waiting dice line up, and that more dice than it needs still all show.
- F176 Chapter tabs on the book's right edge stick out much less (close to the pages' edge) and carry no label; hovering one pulls it well out and its title ("Chapter 2") fades in down it, with the tooltip naming the chapter and how far away it is.
- F182 Small fixes (Jared, 2026-11-21): the ship is hidden while drafting (it sails in from the left after Embark), so it never floats over the cards; the compass % sits a little further left, clear of the compass; the dice picker's Confirm is the same button in the same spot as the room's Continue under it (check the workbench); in fights you, the enemies and the action queue sit about 25 px higher, so health bars clear the hand tray's edge (check intents, the inkwell and the new-slot tile still line up).
- F181 Drafting says how it works: "Take a page. One is lost, the other is yours." (then "One page is lost. The other is yours."). After your pick, the lost page burns away instead of getting chains: it catches with a puff of embers, scorches brown ahead of a glowing orange flame front that eats through it in a ragged pattern (new shader shBurn), a few embers and wisps of smoke rise off it, and in about a second it's gone. Then the last page is taken for you (no second click). Check the burn in the desktop and web builds (it's a new shader), that the second page lands on the book as before, and that quitting mid-draft and Continuing still works.
- F180 All game text cut to the rule (tutorial notes, tips, tooltips, errors, dice/keepsake/item descriptions, keywords, map nodes, event choices; event story text left as it was). Read through as you play: anything unclear, or wrong for what it does, tell me. A few were reworded to match the code (Bouncing, Gunpowder, Cannon Splitter, Artisan's Ember). "Spend N insight" lines rely on the cost tag in the tooltip's corner.
- F179 Sea stop and map tooltips cut to what they do: Squall "Remove a die from your bag.", Flotsam "Gain 50 gold.", the wreck "Gain a core.", the reef "Give a die +1 minimum roll.", Calm water "Heal N HP.", the Shipwright "Use your tools on your dice." No more "This page's sea stop..." or "Click to sail here..." lines; an unusable stop adds one short line. New rule in CLAUDE.md: all game text as short and clear as possible.
- F178 Drafting cards are landscape sheets of sea chart (option A of docs/mockups/draft-cards.html), drawn in code (500 x 330, 70 px apart): sea blue all over with a torn ink edge, the island (with its stops and course) in the left part, the sea stop in the right part with the course out to it, with room round both (no box behind the stop). They grow a little on hover; the picked one has the green outline, a locked one the chains. The chart behind is darker while drafting. Check the three cards don't touch (also while one grows), names and labels fit, and islands sit inside the paper.
- F177 Drafting with one page picked: the picked page's sea stop and its course are drawn as part of the map, under the cards still to choose from (they were drawn over them).
- B143 Hover sounds no longer repeat: moving between a drafting page and the stops on it replayed the page's paper sound every time (silent icons took over "what's hovered"), and Embark's hover sound looped while it breathed (its hover was keyed to its size). Check hovering pages, their stops, Embark, and buttons that grow on hover elsewhere: one sound per thing hovered.
- F175 Drafting previews look like the page will: the cards are a little bigger (island and stops too), set a little left, with the sea stop beside each page level with its middle, as on the chart, and a dotted course from the page's last stop out to it. The pages you've already picked show theirs the same way.
- F169 Fight reward cards: no dividing line; the paper starts where it was, so the die sits over the card's top edge, with its keyword icons a little bigger on the same line, and the gem inside the paper's top right. Face-down cards cover just the paper part. The same look is used on every dice card: the bag view, the dice picker and the quartermaster's offer (its green tick sits bottom right). Check the bag view's rows don't overlap (the die pokes above each card's paper) and its cropping at the panel edge still looks right.
- F170 Item rewards (potions, cores, coins) are cards in the same design: face down, flipped in turn with the rarity flash; the icon on a paper disc over the card's top edge, name, what it does (centred), a core's distribution across the bottom, "x2" for a stack. Take two as before: after the first, one of the others is locked (darkened, chained, "Locked" on hover). Taken cards fade. (Keepsake rewards keep their old look for now.)
- F171 Map stops: sea stops lose their three rings, just a soft blue disc behind the icon so the dotted courses stop short of it. Island stops have their name underneath like the sea stops. Every stop grows under the mouse (sea stops too, even when not yet reachable). Icons are Jared's sprites as drawn (a white fill was tried and taken out). Done stops are circled in ink with a tick on the ring, not faded and not green (Jared, 2026-11-21). The page turning over shows its icons white too.
- F172 The ship is a fifth smaller on the map, and moors beside a sea stop (down and left of it) rather than on it, so the tick shows.
- F173 Now and then a small white wave rises, drifts and fades on the water pages, under the islands (a few at a time, rare).
- F174 Flotsam's 50 gold flies from the stop itself; healing (Calm water, the harbour, a healing potion) sparkles at your health in the top bar. Drafting: each page card shows its dotted course between its stops (fainter on a locked page).
- F168 The quartermaster's offer (start of a run) is a dark slate window like the bag view, with the paper cards on it; heading and words in light ink, the bag strip's dice outlined light. The first-voyage note (paper) should now stand out against it.

**Batch 22 test list (`feature/tutorial-rewrite`)** To see the guided fight: Settings > Gameplay > Tutorial next run, then start a run (the map notes come back too).
- F153 Turn 1, a lone Pirate Ruffian and a set hand that rolls the same every time: Attack 3, Attack 2, generic 2, Block 4, insight 2, Block 1. The notes, one at a time: read the intent (points at its tag), your dice have rolled (circles your hand), drag an Attack die into the slot, add the other Attack die, add the generic die, take a die back by clicking it (then you can put it back), build slot 2 by dropping the Block 4 on the new-slot tile (the insight 2 or Block 1 should be refused as too low), its +1 place bonus, end turn. Moves the step isn't asking for are refused with "Follow the logbook".
- F153 Turn 2: click the inkwell (you'll have at least 6 ink), then reroll (left-click) or redraw (right-click) a die; the note should stay readable on top of the ink view. Then the enemy side of ink, Confirm to close, and "The rest is yours". Skip tutorial works at every step, the ink view included.
- F153 After the guided fight, the next fights don't repeat its tips (rolled dice, new slot, insight); a tip it didn't reach (if the fight ends early) still shows later. Kill the Ruffian on turn 1 with the debug menu to check.
- B36 Generic (bone-white) dice: dragging one over an empty slot says it can't start a slot; over the new-slot tile, "Can't build a slot" with the reason; dropping it there is refused. Into a slot with an action it adds as before.

**Play-tested and approved by Jared (2026-11-20), merged to `dev` (released as v0.2.0, 2026-11-21)**

| Batch | Cards | Branch / commit | Status |
|---|---|---|---|
| 21: playtest notes 2026-11-20 | F154, F155, F156, B142, F157, F158, F159, B82, F42 (part), F161, F162, F163, F164, F165 | `feature/playtest-11-20`, merged into `dev` | **Approved.** Balancing Compass reworked for rolled dice; Deepdiver lit up in the ink view; dice cards in layout C (quartermaster too); intent tags fitted; bag rows cut off at the edge, a new scrollbar, a range tag on changed dice; B82 fixed, card descriptions centred; rarity rings and signature looks on dice; lasting insight kept apart, Rot halves a slot, Grog of Grit one turn, workbench preview, boss pays rare. |
| 20: UI rework (combat, cards, map, rooms, menus) | F130, F131, F132, F133, F134, F135, F136, B138, B141, F142, F143, F144, F147, B134, B136, B137, B139, F140, F141, F137, F148, B135, B140, F150, B133, F138, F139, F146, F149, F145, Q15, B132, F151, F40, F41, H13, fonts | `dev` (merged 2026-11-19) | **Approved.** The logbook look everywhere (docs/design-ui-rework.md), plus the 2026-11-19 playtest fixes, balance, juice and fonts. |

**Batch 21 test list (`feature/playtest-11-20`)**
- F154 Balancing Compass now reads "When a die rolls its minimum, the next die you're dealt rolls its maximum." Get it from the F1 debug menu. In a fight, when a die lands on its lowest face, "Compass: next die max" pops over it, the keepsake bounces, and its icon gets a pulsing gold ring while it waits. The next die dealt (or rerolled with ink) shows its top face, with "Balanced: max!" over it, and the ring goes out. Check: a die whose lowest and highest faces are the same never triggers it; a min on the last die of a turn carries into next turn's hand; a new fight starts with it unarmed. Navigation Chart gets the same gold ring while it's waiting.
- F156 Dice cards in layout C (bag view, dice picker, fight rewards): the die centred at the top on a thin rule across the card in its colour (two colours for a multitype die), keyword icons on the rule beside it (hover each), the rarity gem top right, the name centred under the die, the description under that, and a fitted core's distribution across the whole width. Check a d4 (its point and action icon clear the name), a d12 with a core (12 readable bars), a die with 3+ keywords, a long name (wraps to two lines and the row grows), and that hovering the die still shows "d6 Block, 1-6". The quartermaster's offer cards (start a new run) use the same layout: die on the rule, name, description, then the core (icon, name, what it does) and its distribution across the card; the green tick for the chosen card is now bottom right.
- F157 Bag view with more dice than fit: rows at the panel's top and bottom edge are cut off partway, not faded, so you can see there's more. Only the visible part of a cut card can be hovered or clicked. Check scrolling with the wheel, a big window (1440p) and a small one (text should stay sharp), the dice picker, and the discard pile view.
- F158 The scrollbar is a dark slate groove with an ink edge and a brass thumb with grip lines; it widens and brightens under the mouse and while dragging. Clicking the groove jumps the thumb there and keeps dragging.
- B82 Coloured text (the coloured words in descriptions) now lays out whole lines and follows alignment: dice card descriptions (bag, picker, rewards, quartermaster) are centred under the name. Check they wrap at the same places as before and nothing overlaps; check tooltips, event text and event choices still read normally (left-aligned, nothing jumps), and that a single-line coloured label that used to be centred vertically still sits right. Hovering things that show tooltips no longer changes the font of whatever is drawn after.
- F42 (part) Telling dice apart (B+D of docs/mockups/dice-tells.html): every die that isn't a starter has a ring in its rarity colour (grey common, teal uncommon, purple rare) everywhere it's drawn: hand, slots, the new-slot tile, cards, shop, bounty board, dice flying to the bag. Starters have none. Five dice have their own look: Invisible is see-through with a dashed pale edge, Echo has a faint copy behind it, Deepdiver an ink blot, Surge white waves across it. Check they read in hand and at slot size (small), while a die tumbles in (the looks turn with it), that pips stay readable over the blot and waves, and that the ink view's gold edge and Deepdiver's halo sit outside the ring.
- F161 Radar die's insight (3 next turn and the turn after) is its own buff, "Lasting insight", beside "Queued insight": it no longer merges with insight from other dice. Check: build a slot with a Radar die and another insight die the same turn; next turn you get both, the turn after only the Radar's 3; two Radars the same turn give 6 for each of the two turns.
- F162 Rot halves one slot's total this turn (rounded down; it no longer makes that slot's dice leave). The rotten slot still has green particles; its ticket shows the halved total, and the damage/block it deals matches. Check a slot with an odd total (7 deals 3) and one with several dice.
- F163 Grog of Grit gives +3 Might this turn only (it was +3 for the whole fight). The Might icon should go at the end of the round.
- F164 Workbench preview: with a tool in hand (or, with no tool picked up, a core on the bench means the Drill and two dice the Hammer if you own it), the result is drawn faded in the output slot, labelled "Preview: Drill" (Hammer, Cutters), with its distribution above it; the Cutters also show the coin in the middle slot. Hover it for the die's tip ("after the Drill: 1-6"). It goes as soon as you craft. Check each tool, swapping the dice or core (the preview follows), and a coin with the Cutters (no preview).
- F165 Beating the boss: the dice reward is three rare dice, and the item reward three rare cores (instead of any items).
- F155 (tweak) Deepdiver's ink blot is a light wash now, not a dark hole.
- F159 (in hand) Hovering a rolled die whose range isn't 1 to its size says so: "rolled 4 (2-6)".
- F159 A die whose range isn't 1 to its size (a raised minimum from a whetstone or keepsake, say) shows it on a small paper tag at the bottom right of its die on every card: "2-6". Hover it for what it means. A normal die shows no tag.
- B142 Enemy intent tags fit what's on them: about 10 px either side and 8 above and below the icon (they were wide and short). Check a range ("5-8"), an exact number, a debuff or buff icon on its own, the summon icon, and a smaller tag in a fight with several enemies. In the ink view the two halves of each intent should line up with the tag.
- F155 Open the ink view with a Deepdiver Die in hand: it has a wide white halo that pulses faster than the others' gold edge, and an ink drop on its top-right corner. Its reroll/redraw tooltip ends with what Deepdiver does. Other dice look as before.

**Batch 20 test list (`feature/ui-rework`)**
- Top bar sized down (Jared: too big next to Slay the Spire at the same resolution): health and gold numbers smaller (26 px, the max 18), the heart and coin smaller, gold and the item wells moved left to match; the alignment % much smaller (18 px) beside the compass. Reward cards play soCard as each turns over (a rare one also jingles).
- Fonts (Jared made them in the IDE): numbers everywhere (slot totals, HP, gold, bonuses, intents) now come from the Lato Black SDF fonts at 20, 32 and 48, so they're crisp at every size and window; descriptions are 14 px; the Charter fonts are SDF. Check totals, HP and the "5 +1" pairs line up, and that a small window still looks sharp.
- F40/F41 juice: the screen shakes when you're hit (more the bigger the hit), on a big hit of yours (8+), when an enemy dies, a little when a new slot thuds into place, and hard when you sink; Settings > Gameplay > Screen shake turns it off. Windows, tooltips and the cursor don't shake. Whatever's hit flashes white for a moment. A dying enemy flashes, tilts back and sinks as it fades, with a splash of ink and red embers; when you lose, your ship keels over and goes down. A die whose effect fires ("Squall!", "Valley!", a die's name over its slot) punches up and wobbles, in hand or in its slot. A potion used bursts into glass and a green puff; dice given up to build a slot burst in their colour with embers. (Room transitions were already in: the ink wash, batch 17.) H13 art tips are in docs/art-style-tips.md.
- B132 the die Message in a Bottle gives at the start of a fight now rolls (and tumbles in) like any dealt die; it sat on the table as a plain "d4" (Molly's Surge die). F151 (part) the alignment cores replace Odd and Even (parity barely changed a die): Compass Core (uncommon) leans with your compass, ruthless to its lowest and highest faces, merciful to its middle, even at 50; Lodestone Core (rare) leans all the way (fully ruthless it rolls only its lowest or highest, fully merciful only its middle). The distribution chart under a cored die changes as your alignment does. A save with an Odd or Even Core in the item bar loads it as Compass or Lodestone; dice already drilled with Odd or Even keep them. They reuse Odd and Even's art for now.
- Slot tickets (Jared, 2026-11-19): a long name ("Flurry of Blades") stays on one line, dropping to the smaller font to fit (B137, again: the name had a line break in it). The total and its green bonus are centred together ("5 +1"); an empty slot shows its bonus alone in the middle. Coins: gold coming in is a trickle of quiet clinks, one every few frames, each a little higher, so a big haul sounds like a pile filling up; spending is one jingle.
- Q15 keepsakes reworked: Topographic Map "Peaks and valleys": a die played that rolled its max still gives its slot +2; now a die that rolls its lowest face (dealt or rerolled) also draws you a die, at most twice a turn, with "Valley!" over it (not for a die whose min equals its max). Repeater Rail "Rapid fire": in a slot, the 2nd die gets +1, the 3rd +2 and so on; check the ticket total, the actual hit and the hover breakdown agree.
- F145 fight dice rewards are dealt face down (slate cards in a brass frame with a compass star, bobbing), then flip one after another; each lands with a glow in its rarity colour (grey, green, purple; bigger and longer the rarer, a rare one throws rays and jingles) and its rarity named under it. A card can't be taken until it has turned. F149 in an event, click a die (or coin die) you were given to send it flying into your bag; its tip says so. While the plank waits for a die, dragging still works. F150 the gold counter also jumps when you spend.
- B133 Mocked: while you have Mock, every die in hand that can attack wears a small red "Mock" tag on its top edge (hover: what it means); it shows in the ink view too, and the reroll hover warns that rerolling it will still roll 1. F138 hovering an enemy that will buff or debuff says what and to whom: "Puts Mock on you for 1 turn. Mock: Attacks cannot roll higher than 1." / "Gives itself Might +1 for the rest of the fight..." / "Gives its allies...". F139 a summon intent (the Barrel o' Fish) shows its own icon, two figures and a "+", with no number; its hover names who joins. (Giant Conch left for later.) F146 hovering a die in a slot lists what it comes to: "Rolled 4", its own effect, each keepsake, each buff (Might...), the slot's bonuses (its place bonus on the first die only), then "= total"; check the sum matches the ticket.
- Balance (decisions of 2026-11-19): a new run starts on 60 HP. Enemy attack intents are about 20% higher from the first fight (a 1d4 now shows +1). Spare pays a third of the bounty (kill pays it all; the Spare tooltip and the tutorial note say so). Three spreads then the boss: check the chapter's progress in the book and pause menu ("spread 2 of 4"). At the strait there are four stops: the buoy, two rolled, and Calm water, the only one that heals (30%; Salted Pork adds to it); no other stop heals.
- F150 sounds (part of the juice pass): spending ink (rerolls, redraws, rewrites) plays the quill, opening and closing the log a softer stroke; gold jingles as it lands (once at a time, not per coin) and when you spend it (shop, bounty board, events). Loading a game doesn't jingle.
- Playtest fixes, part 3: F148 places you have been on the chart get a faded ink tick (island stops, the Shipwright's buoy once visited, the strait stop you took). B135 the Drill whirrs through its frames as you pick it up (the grab still never drills). B140 floating words and numbers ("X replaced with Y", damage) draw above the bag view and the dice picker; check combat damage numbers still look right.
- F137 Keywords explained where you meet them: hovering any die (in hand, in a slot, on a card, reward or shelf) shows its tip with a line per keyword it has and per buff or debuff its effect names (Sticky, Coin, Might, Mock...), each with its icon or a bullet. Dice cards (bag, picker, fight rewards) show their keyword icons under the die; hover one for its tooltip. Hovering an event choice that names a keyword, buff or debuff ("Sticky", "Mock", "Barnacle Bind") explains it in a tooltip beside it (a choice that shows a die still shows the die). Check a choice naming none shows nothing, and that a plain "coin" in a choice reads sensibly.
- Playtest fixes, part 2: F141 the bag view shows five cards a row, with descriptions a size smaller (more words a line), and fight reward cards are a little narrower. B139 cards only fade where they cross the panel's top or bottom edge (whole rows no longer dim); with few dice there's no scrollbar and no scrolling, with many the thumb is the share you can see and dragging it moves the rows with it. F140 the dice picker: when you've already picked as many as it wants, clicking another die swaps it for your oldest pick (picking 1: any click replaces it); clicking a picked die still unpicks it. B134 at the workbench, until your first craft a "Change dice" button left of the bench puts your hand back in the bag and opens the picker again (it goes once a tool has crafted). B136 the treasure room: Continue with the chest closed or the keepsake untaken turns into a red "Leave it?" with a line saying what you'd leave; click again within 3 s to go. B137 check a long slot name ("Flurry of Blades"): since the rework the ticket shrinks it to fit.
- Playtest fixes, part 1: B141/F142 the ink number sits under the inkwell (once, in the ink view too), and the inkwell keeps pulsing until you use ink, play a die or end the turn. F143 HP numbers are smaller and sit on the bar (buffs and debuffs come up closer). F144 alignment shows a % left of the compass. F147 the new-slot tile reads "3+ pips" (and "2 / 3+" as dice wait on it). B138 an empty ticket shows its place bonus.
- F136 UI rework, round 2 (Jared's first look): the fight sits higher (you, the enemies and the queue), leaving the bottom right to End Turn; with a crowd of enemies the queue slides left to stay clear of them (never into you); the inkwell sits just before the queue, at its middle, so it reads as something you use. Slot tickets are 12% bigger, their names one size up, and the totals drawn at the number font's own size so they're crisp; dice cards' names and effects are one size up (fight reward cards are wider); pips on dice are chunkier. The toolbag's tip no longer shows while its tools are out. The Shipwright's buoy stays dark once it couldn't be used or you sailed past. Fogcaller reads "if the slot before it holds a coin, +1 and draw a die". When the discard pile is shuffled back into the bag, you see dice fly out of the pile and into the bag with a puff at each end. The ship's voyages are a third quicker and get going sooner.
- F135 Buttons everywhere are paper and ink: the main menu, pause, settings, the voyage summary, the bag view's filters and sort, the quartermaster, Kill/Spare, tutorial notes and Skip tutorial. Plain choices are paper with an ink edge; the main action of a screen is bright paper in a brass frame; risky ones (Start anew, Kill) are dark red with paper words; skippable ones are slate. Hover lifts them, pressing sinks them, and a faded one says why on hover. The dice picker's Confirm sits bottom right like every other commit. Windows (settings, pause, the bag view, the voyage summary) stay dark slate like the tooltips.
- F134 Rooms: a random event is a logbook entry: a paper page with its name as a heading in ink over a ruled line, what happens in ink (coloured words in dark inks), and the choices as slips of shaded paper with an ink rule down the left (brightening with a brass rule on hover; faded once one is picked). Leaving a room is the big paper button bottom right everywhere, reading "Continue" (events, treasure, workbench, bounty board; "Confirm" on the bounty board once you've taken a bounty), faded with its reason until you can go. The bounty board's "Take it" is a small paper button too. (The shop's shelves keep their dice on the shelf art.)
- F133 The map in the same ink and paper: "Choose a page to draft" sits on a paper label; Embark is the big paper button bottom right (like End Turn), breathing once both pages are chosen, faded with its reason until then; the sea stops' names are inked like the chart; the chapter-end screen is a paper page with the title in ink and "Turn the page" / "Finish the voyage" at its bottom right.
- F132 One paper card for dice: the bag view, the dice picker, the quartermaster's offer and a fight's dice reward all use it. Parchment with a torn edge and an ink border; a band in the die's colour (split for multitype) with its name and rarity gem; the die with its action glyph; what it does in ink, with coloured words in darker inks that read on paper; a fitted core's faces inked underneath (no dark plate). Hover lifts it with a brass edge; picked (dice picker) or chosen (quartermaster) is green with a stamped tick. Fight dice rewards are now three cards side by side instead of small framed dice.
- F131 The top bar is a dark logbook strip with a cream rule (no more purple): a red heart and your health in big numbers, a brass coin and your gold, then your item slots as dark wells, then the toolbag, compass, bounty and menu as before. The "Voyage I" label and the pages-explored counter are gone from it. Gold now flies to the new coin. In fights the inkwell sits on the ground just right of you (not floating over your head), with its number beside it; the ink view and its tips follow it.
- F130 Combat in the logbook look. The backdrop is dimmed toward dusk and your hand sits on a dark felt tray; you, the enemies, dice and paper keep full colour. Slots are paper tickets: a band in the action's colour with its glyph and name, the total huge in ink, the slot's place bonus inked beside it, a brass glow on the one acting. The new-slot tile is a dashed outline with "0 / 6" in big numbers and "New slot" (a padlock while a slot is empty). Intents hang on paper tags. HP bars are thicker with the number under them. End Turn is now the big paper button bottom right (it reads Confirm in the ink view, framed in gold), with the plays row above it; the discard pile moved bottom left beside the draw bag. New colours: attack is a deep red, block a lighter blue, heal green, insight gold, neutral dice bone; every action also has a glyph (sword, shield, heart, eye) on dice, slots and tags (Settings > Display > Action icons, now on by default). Check: nothing overlaps, everything still clicks (slots, take-backs, End Turn, Confirm, the discard pile opens), the ink view's lit areas line up, and text is readable at your window size.

---

**Play-tested and approved by Jared (2026-11-19), merged to `dev` (released as v0.2.0, 2026-11-21)**

| Batch | Cards | Branch / commit | Status |
|---|---|---|---|
| 19: rolled dice prototype (phase 1) | F79, F80, F81, F82, F83, F84, F85, F86, F87, F88, F89, F90, F91, F92, F93, F94, F95, F96, F97, F98, F99, F100, F101, F102, F103, F104, F105, F106, F107, F108, F109, F110, F111, F112, F113, F114, F115, F116, F117, F118, F119, F120, F121, F122, F123, F124, F125, F126, F127, F128, F129, B125, B126, B127, B128, B129, B130, B131 | `feature/rolled-dice` (off `fix/v02-feedback`) | **Approved.** Dice roll when dealt and show their numbers; slots show live totals; take dice back; a free reroll and redraw each turn; End Turn discards everything; two empty starting slots; new slots from dice adding up to a number; the crew flees when an elite or boss falls. Rules in `docs/design-rolled-dice.md`. |
| 18: v0.2 feedback | B123, B124, F75, F76, F77, F78 | `fix/v02-feedback` (off dev) | **Approved.** Chainmaster's Anchor fix, a safety net for invisible dealt dice, debug runs start with 50 gold, normal enemies about 20% less health, used tools linger then grey out, bag view sort and filter. |
| 17: v0.2 depth and feel | H10, T03 (dice), F20, F21, F23, F24, F02, F65, F15, F40 | `dev` | **Approved.** Version number in the menus; one effect dispatcher for dice; Giant Conch moves; 3 new dice, 2 new events; stronger potions with how-to-use tooltips; spread end offers Heal plus two rolled choices; ink-wash room transitions; keepsakes and dice show when they fire. |

**Batch 19 test list (`feature/rolled-dice`, the prototype)** The guided first fight is off on this branch (it teaches the old rules); a one-time tip explains the new ones in your first fight. Dice and keepsakes haven't been reworked for the new rules yet (that's phase 2), so judge the feel of the loop more than any one die.
- F79 Dice in hand show the number they rolled (big, in the middle; keyword icons move small to the bottom edge). Hover: the title says "rolled N" with its range. Accurate dice have already rolled twice and kept the higher.
- F77 (round 2) Workbench: after drilling, the Drill keeps spinning for as long as you hold the button, then returns greyed out when you let go (a quick click still shows its last pose for half a second). After any tool returns, the dice and bench answer the mouse again straight away.
- F119 Plainer words for the inkwell: hovering it says "Use your ink" ("Put your ink away" when it's out), Confirm's tooltip says "put it away and play your dice", and the first-time tip now appears when the inkwell first pulses (telling you to click it), not once it's already open.
- B131 In the ink view, a die's Reroll/Redraw mouse hints were drawn under the dice drawn after it. They're drawn last now, above every die.
- F129 The bounty board's free potion is a card now: "On the house", the potion bobbing on a plate with its name and what it does, and a Take it button (greyed with the reason when your item slots are full); a Taken stamp once you have it.
- F128 Dice and keepsakes ported to rolled dice (docs/design-port-dice-keepsakes.md, Jared's calls at its end). When rolled (as dealt or rerolled): Squall 5+ draws a die, Offhand min gives Might this turn, Balanced max gives Balance next turn, Warrior's min becomes its max on the face itself, Rusty Rudder hits as the die lands, Nav Chart (min: the next die dealt rolls twice), Starver's Efficiency (the first Block die dealt each turn rolls twice), Balancing Compass's max lands as it's dealt. Reworked: Fogcaller draws when played after a coin slot; Harvest pays when played or building a slot (not every End Turn); Deepdiver draws when rerolled or redrawn with ink; Topographic Map gives the slot +2 when you play a max-rolled die; Deckhand's Token is a +1 bonus; Guerrilla Coin hits a living enemy for half your insight. Sticky dice stay one extra turn. No more free discarding: only a redraw with ink discards. Reworded: when sacrificed → when it builds a slot (Bolster, Barrel, Radar, Lead Line), Echo, Muzzle, Cursed Heart (+3 to build), Coin, Exclusive, Sticky. Loose retired.
- F127 The ship sails like it's braving the sea: every voyage eases in and out (not a fast start that crawls at the end), and weaves side to side across its course, heeling and pitching, most in mid-voyage. In fights, "N plays left" and its tokens sit centred over the visible part of End Turn, a little lower.
- F126 Courses into and out of each spread: a dotted line in from the book's left edge to the first island, and out from each strait stop to the right edge (the boss spread gets the line in). The ship now sails: in from the left edge after you Embark, and out to the right edge after a strait stop (then off the book, fading, while the page turns).
- F125 The spread reads like a chart: the Shipwright's buoy (between the pages) and the strait's stops (past the right page) are on the map from the start of the spread, not only when you reach them; hover them to see what's ahead. Dotted S-curve courses join every stop on its valid routes: island to island, the left island's end to the buoy and straight on to the right island, and the right island's end to each strait stop. Courses you've sailed are inked strong, possible ones faint, ones you passed by fainter. Islands sit a little to the left of each page to make room. The buoy can only be sailed to between the islands when a tool has work, and the strait's stops once the islands are done. Also: the workbench's "Take up to 1 die" prompt sits below the toolbag's tools now.
- B130 Winning a core at a page's last fight didn't offer the workbench afterwards (with only the Drill): whether a tool had work was decided as you sailed in, before the reward. It's checked when the buoy or strait shows now.
- F124 A die that built a slot can be taken back this turn: the slot comes apart, the clicked die returns to your hand, the other dice that built it go back onto the new-slot tile, and anything played into it since returns to your hand (plays given back; Shipwright's Draft's extra play taken back). Only the newest slot, and not when a builder's "when sacrificed" effect has fired (or a "when played" one with Lead Line). The padlock now only shows on builder dice that really have to stay.
- F123 The compact die tip is used everywhere you hover a die: in slots and on the new-slot tile (with the take-back hint as a muted last line), fight rewards, the shop shelf (with the gold tag), bag and quartermaster's cards, and the bag strip under the offer. A die that built its slot this turn shows a small padlock on its corner (it stays in the slot this turn; its tip says why).
- F122 Hovering a die shows a compact tip instead of the big tooltip: always just above the die with a little pointer down to it (so it never covers your hand), with the name, what it rolled (or its range before rolling), a tiny bar chart of its core if it has one, and its effect. No keyword boxes underneath: hover the keyword icon on the die's edge to read what the keyword means.
- F121 Keyword icons on dice are bigger and sit centred on the die's bottom edge, half overlapping it (in hand; smaller on dice in slots).
- F120 Keyword icons redone and cut back. New icons drawn in code in the logbook style (a parchment roundel ringed in the keyword's colour, with an ink glyph): Stowaway a barrel, Followthrough a wake of chevrons, Exclusive a pennant, Sticky a drip of tar, Loose an open shackle, Favourite a star (Coin a coin, Multitype a split diamond, in tooltips). They now only show where they change a decision: above dice in your hand in a fight (Stowaway, Followthrough, Exclusive, Sticky) and on dice in a slot (Sticky only). Gone from the shop shelf, rewards, dice flying to the bag, the workbench and the bag cards' header, where the description already starts with the keyword. Keyword tooltip boxes use the new icons. In the log, the plays row is no longer lit.
- F118 The log in ink: while it's open, the whole fight is redrawn as wobbly ink lines and hatching on parchment (a shader, shInk), the lines re-scribbled a few times a second. What you can change stays in colour: the dice in your hand, the enemy intents, the action queue and Confirm. The top bar stays as it is. If the shader can't run, it falls back to the dark overlay.
- F117 In the log, the queue is no longer one big lit box: only the slots (each to its own outline, the dot under it included, with their dice), the new-slot tile, the Confirm button (cut to its own outline) and the plays row stay lit; the gaps between them stay dark. Next idea: the ink-sketch log (preview in docs/mockups/ink-log-preview.html).
- F116 The log doesn't open by itself any more: at the start of a turn the inkwell pulses (swells and glows) for about 2.5 seconds if your ink can do something; click it to open. While the log is open the action queue stays in full colour, and End Turn turns yellow and reads CONFIRM in its usual place, under the slots. The cursor is the quill only over something you can change (a die, an intent); over Confirm or anywhere else it's the normal cursor.
- B128 Taking a die back: the "take back later dice first" rule blocked dice in built slots (they keep their own type, so they never lose their action), and when it did block, the die's tooltip still said "Click to take it back" and the error was hidden behind it. Built slots never block now, and a blocked die's tooltip says why.
- B129 The padlock on the new-slot tile lost its shackle (the arc was drawn under the body). Fixed.
- F115 The log is a toggle again: it still opens by itself once your hand is dealt, but the inkwell now opens and closes it any time on your turn (hover it: "Open the log" / "Close the log" with a mouse hint). Confirm still closes it too. Everything else in the insight phase is the same.
- F114 Every die is drawn in code now, not the old sprite: in hand outside fights (workbench, events), flying into the bag, on shop shelves, on fight and bounty rewards, and in the debug dice list. So multitype dice are split there too. Unrolled dice show their size ("d6"), with keyword icons small above them.
- F113 Multitype dice are split diagonally in their colours instead of fading between them: the dice in your hand, in slots, waiting on the new slot, in the insight phase, on bag cards and the quartermaster's cards, and the card header bands (split past the name). Text and particles use the first type's colour, steady. Sprite-drawn dice (shop shelves, rewards, workbench) show the first colour for now.
- F112 The strait: the end of a spread is on the map now, not a panel. After the last island the route forks into two or three sea stops with dotted courses: the Shipwright's buoy (the workbench, only when a tool has work), and two of The wreck (a core), Squall (lose a die you pick), Whetstone reef (+1 min roll on a die) and Flotsam (50 gold); Calm water if none of those can be taken. Hover one for what it does; click and the ship sails there. You heal as you pass through whichever you take (same amount as the old rest; the tooltip says how much). An ink stamp shows what you got, then the page turns. Picking the buoy opens the workbench and the page turns when you come back. "The spread is done" panel and the "At sea" panel are gone: between a spread's two pages, a buoy floats on the way to the next island instead; sail to it for the workbench, or click the next island to sail past.
- B127 Tooltips for a cored die had a big empty column down the left (the core icon). The icon now sits at the foot, beside the distribution.
- F111 Dice cards show what matters: the effect is bigger (normal text size) and "d6 Insight, 1-6" is gone from the bag and quartermaster's cards; hover the die picture for it (tooltip title). End Turn during the insight phase now reads "Confirm" instead of "Seal the log".
- F110 The insight phase ends with End Turn: while the log is open, the End Turn button is lit in ink yellow and reads "Seal the log" (with a tooltip); clicking it (or Enter) closes the log, and then it's End Turn again. The "Close the log" button is gone, and neither right-click nor I closes the log any more (right-click on a die still redraws it). Also fixes a compile error in scHelpers from the last commit.
- F108 Number keys: hover a die in your hand and press 1-9 (top row or numpad) to put it in that slot, the same as dragging it there (same rules, same "Can't place here" reasons). Not during the insight phase.
- B126 The toolbag's tools (the tiles that drop down under the toolbag icon) drew under random-event and shop windows. They're drawn above every room window now.
- F109 Bag view cards redone like the quartermaster's cards: four a row, no rarity borders (a dark edge, white when hovered). Header: name, keyword icons right after the name, rarity gem on the right. Body: the die, "d6 Block, 1-6" in its type colour, what it does beside it, and a fitted core's distribution underneath (the core isn't described; no more distribution popping up on hover). Rows are as tall as the tallest card needs, so long descriptions don't overflow. The quartermaster's cards show a gem instead of the word "common".
- F107 Insight phase, round 2: the quill cursor is redrawn after Jared's reference (a parchment feather with a curved vane, notches, a shaft and a dark nib with a gold band; it dips as you click), and the inkwell's quill matches. Dice in hand: no circles or coins any more; each die is drawn lit on top of the dark with a pulsing yellow edge. Hover one for two mouse hints above it (left: Reroll, right: Redraw, greyed if you can't afford it) and a tooltip; left-click rerolls (3), right-click redraws (3). Right-click elsewhere still closes the log. Every ink action now has a proper tooltip with the -N tag: "Reroll intent" (6), "Reveal exact numbers: Spend 1 insight to reveal the exact value the Deckhand intends to attack with" (wording follows the move), "Reroll or redraw" on dice, and "Can't be rewritten" on forced moves.
- F106 The insight phase. Insight is ink now: an inkwell (golden ink filling with your insight, a quill standing in it) replaces the eye and its ring. At the start of each turn, once your hand is dealt, if you have ink to spend (2 for an exact value, 1 each with several enemies, or 3 for a die), the log opens: the screen darkens except the enemy intents and the dice in your hand, and the cursor becomes a quill. Over anything you can rewrite, the quill shows the cost beside its nib (greyed if you can't afford it): an intent's move (left, reroll for 6), its numbers (right, exact for 2 or 1), and two coins above each die (reroll for 3, redraw for 3: it's discarded and a new one rolls in). "Close the log" (beside the inkwell), I or right-click closes it, and it doesn't come back that turn. During the turn itself: no right-click reroll, discarding is free but draws nothing, no buying plays. Ink you don't spend carries over (up to 12). Insight gained during a turn (insight dice, Eye patch) arrives next turn. A tip explains it the first time the log opens.
- F103 Alignment motes redone (events, kill/spare; F1 alignment buttons don't use them): one glowing mote per point bursts out from where you clicked, each in the compass bar's colour where it will land (purple, red, orange, yellow, green, teal), curls up to the marker leaving a fading trail, flashes there and makes the marker swell; the compass moves a step per mote. "+5 merciful" / "-7 ruthless" appears under the compass for a moment. Alignment stays within 0-100.
- F104 The map only offers the workbench when a tool has something to do: the Hammer or Cutters always; the Drill only if you have a core.
- F105 The first slot you build (one die) takes just that die, and it must reach the number on its own: a die that rolled under 3 (6 with Cursed Heart) is refused with "Too low" and stays in your hand (no play used).
- F102 A die's tooltip shows its core's distribution inside the box, under the description (it floated above the box, over the die); the box widens to fit the bars. The new-slot tooltip is two short lines: "Fill every slot first." (only while locked), then "Drop 2+ dice adding up to 6 to build a slot. They act in it this turn."
- F101 Less explainer text on screen. Cut: "Click to target" when hovering another enemy ("Target locked" stays, only when it is); the "Reroll" / "Exact" labels under intents in insight view; die names under dice in your hand in fights (the tooltip has them; the workbench keeps them); "Between islands there's time to work on your dice." at sea; "What happened next?" when drafting ("Choose a page to draft" is now the one big heading, divider under it). Shortened: the bounty board blurb ("Pick a boss to hunt. Meet its condition for a bigger reward."); empty slots show nothing instead of "No action"; the new-slot tile shows just "0 / 3", with a padlock (and the number greyed) while a slot is still empty (the hover explains both). The workbench's mouse hints show until you've crafted once, then never again (saved in progress.json). The first-fight tip is split: rolling and slots on turn 1, then building slots once every slot has an action.
- F100 The discard warning over a dragged die wraps (220px wide, growing upwards) and stays on screen at the right edge; the yellow one is shorter ("Discard and draw -3"). Insight view has no heading or instruction text any more: just the lit intents, their coins and hovers.
- F96 Reroll hint: no more words in the die's description or icon over the die; with 3+ insight, a small right-mouse icon "Reroll -3" sits just above the die tooltip's top right corner (none at all if you can't afford it).
- F97 A new slot can only be built once every slot has an action: before that the tile says "Fill slots first" (its tooltip explains), and dropping a die on it says "Fill your slots first".
- F98 The eye's tooltip: "Enter insight view" / "Manipulate enemy intents" (Blotted still says Blotted).
- F99 Seeing exact values is per enemy now: 2 insight when it's the only enemy, 1 per enemy when there are several, and it shows just that enemy's numbers (each intent's right half has its own coin: 2 or 1). The eye pulses once you can afford one (1 in a multi-enemy fight).
- F94 Insight is paid where you use it. Dragging a die over the discard pile says "Discard and draw: -3 insight" (yellow), or greyed "Needs 3 insight to discard (you have N)"; dropping it without the insight is refused with an error and the die goes back to your hand. Hovering a die in hand shows a small right-mouse icon above it, "Reroll -3" (greyed if you can't afford it); right-click pays 3 or says why not. Plays: "N plays left" is back above the tokens; after them, a faded grey pip with a dashed yellow edge for each extra play your insight could buy (4 each), click one to buy it (it becomes a yellow token); out of plays with 4+ insight, a callout box above says "Out of plays: spend 4 insight to play another die" with a -4 tag. No reroll/redraw tokens any more.
- F95 Insight view is only about enemies now: no button or tokens. Each intent is split in two: its move on the left (under the icon) with a "6" coin, click to have the enemy pick a different move; its numbers on the right with a "2" coin, click to see every enemy's exact values this turn (that half disappears once revealed, or for a move with no numbers). Labels "Reroll" / "Exact" under each half; greyed when you can't afford it. Your insight shows by the eye. I opens and closes the view (as do the eye and right-click); the eye opens it whenever you're not Blotted.
- F93 Insight view. The eye pulses whenever you have 2+ insight; click it and everything dims (your dice in hand too) except what insight can buy: a heading "Insight: N to spend"; the eye with a yellow ring (click it, or right-click anywhere, to close); a "See exact values -2" button beside it; the token row with dashed "+4" (play), "+3" (reroll), "+3" (redraw) buy tokens; and each enemy intent cut out of the dark, outlined in pulsing yellow with a "6" coin on its corner (click: the enemy picks a different move; greyed with "Can't change this" if its move is forced). Nothing else can be clicked while it's open, and Enter doesn't end the turn. It closes itself when the turn ends. Outside the view, the + tokens are gone, and the reroll/redraw groups only show once you've bought some. Quill's Halve is gone, and intents no longer glow yellow.
- F89 No free rerolls or redraws any more: their groups above End Turn start as just the dashed buy token ("+3"), and each one bought adds a yellow token. Right-clicking a die with none says to buy one; a die's tooltip says how. The first-fight tip says so too.
- F90 Looking Glass: start each combat with 6 insight to spend (was 5). Deep Lens (its boss upgrade, replaces it): the first 2 turns start with 12 (was 10). Neither lowers insight you already had.
- F91 The insight eye is smaller (the plain sprite size). Hovering it now just says "Reveal exact enemy values: click to spend 2 insight..." (or "Exact values revealed", or "Blotted"); the price list panel is gone, since each thing you can buy says its own cost.
- F92 Tooltips for anything that costs show a small "-N" tag on their top right corner: yellow with an eye for insight (the eye, the + buy tokens, Quill's intent and its Reroll/Halve buttons), gold with a coin for gold (everything in the shop: dice, potions and cores, keepsakes, tools).
- F87 (round 2) The offer cards are as tall as the tallest needs (about 370 instead of 470): the core section sits right under the die or its words, whichever is lower, and the bars at the foot line up across the three cards. The page shrinks to fit. The small keyword icon under the die is gone (keywords are named in the effect).
- F87 The start of a run is now "The quartermaster's offer": a logbook page over the dimmed map, with three cards. Each shows the die drawn big (its size on it), its size, type and range, its effect, then its core (icon, name, what it does) and bars for how that core shapes that die's faces. Hover lifts a card, click chooses it (green edge and a tick, it rises a bit more); the button at the bottom right ("Take the Anchor die") takes it, greyed until you've chosen. Your bag is drawn along the bottom (one die every 40px, so they never touch), with the chosen die after a "+" that has clear space either side; hover any of them for its tooltip. The die flies into your bag with its core already fitted (no separate core item any more). Coins are never offered.
- F88 Core distributions are redrawn everywhere (tooltips, bag cards on hover, the workbench, the offer): yellow bars rising from one baseline, the most likely face full height, every face number under the line, on a dark plate; a face it can't roll is a grey stub with a dimmed number. Check the workbench: the core's name sits above the bars.
- F86 Insight is spent, not levelled (no more states). Hover the eye (the original eye sprite is back) for the price list: see exact enemy intents 2 (click the eye; it breathes while you can afford it, and opens wide once bought), one more reroll or redraw 3, one more play 4 (the dashed yellow "+3" / "+4" tokens at the end of each group above End Turn: lit when affordable, click to buy; bought tokens are yellow), Quill 6 (click an intent; reroll or halve, as often as you can pay, no once-a-turn limit). A "-N" floats off the eye when you spend; "Not enough insight" if you can't. Still one free reroll and redraw a turn. Blotted (below 0) can't spend. What you don't spend is gone at End Turn, as before. A tip explains it the first time you have 2+ insight; the guided tutorial's insight steps are rewritten for it (the tutorial is still off on this branch). Assassin Die: +1 minimum per 3 insight you have.
- F85 Fights start with 1 slot. Building the next one: slot 2 needs 1 die of 3 or more, slot 3 two dice adding to 6, slot 4 three dice adding to 9 (the tile says "1+ die" / "2+ dice" and "3 / 6"; Cursed Heart +3). Slots fill left to right: dragging a die over a slot whose earlier slot has no action says "Slots fill in order: slot 1 needs an action first" and won't take it (a slot chained by an enemy is skipped). Taking back the last coloured die from a slot while a later slot has dice says "Take back later dice first". The first-fight tip says all this.
- F84 Every slot resets each turn now, built slots too (empty and untyped after End Turn; the turn it's built it still has the types of the dice that built it). Instead, a slot's place is worth a bonus once to its total: slot 1 +0, slot 2 +1, slot 3 +2, slot 4 +3... Shown as a green "+N" in the slot's top-right corner, in the first die's corner badge with its other bonuses, in the slot's total, and in the hover breakdown ("Slot 3: +2 to its total").
- F83 The Siren's Call event (F1 > Events; set alignment in F1 to try each band): each option says how many dice your alignment gives it. Sing a song of your own upgrades insight dice, Fire the cannons (was Block your ears) attack dice. At neutral (26-74) 1 each. Toward merciful: 75-89 sing 2 / cannons 0, 90+ sing 3 / cannons 0. Toward ruthless the other way round (25-11 cannons 2, 10 or less cannons 3, singing 0). With 0 the option still works but upgrades nothing. Upgrades are +2 (d4 to d6), skip coins and d12s, pick at random, and fall back to any die if you have none of that type. Succumb is unchanged.
- B125 Crash (black screen) ending the turn while Mocked: Mock caps attacks at 1, and a die with the Weighted (or Dome) core then had no weight on its only face, so resolving its rolled face found nothing. Now a range with no weight counts every face the same, the forced face always has weight, and the preview bars cope. Test: get Mocked (the Thug's Mock) with a Weighted-core attack die in a slot and end the turn.
- F79 (round 8) End Turn resolves faster and without the spin: each die pops up with a glow as it acts, and the ones that have acted fade back (all of yours fade while the enemies act). About twice as quick: 0.4s per die (was 0.75), 0.5s between actions and enemy moves (was 0.75), at Normal combat speed; the Combat speed setting still scales it. The last die in each slot gets the same time as the others (it used to hand over to the next slot at once).
- F79 (round 7) Tooltips with a line break lay out properly ("Blocks damage", then "Right-click to reroll it." as its own paragraph); every tooltip can now use line breaks. While a die is dragged over the discard pile, no tooltips show, only its "Discard" label.
- F79 (round 6) Dragging a die over the discard pile: the discard bag gets a white outline that pulses (a black outline like the draw bag's when you just hover it or have it open), and the die swells, darkens and wobbles, with "Discard and draw" (yellow, a free redraw left) or "Discard" above it.
- F82 Bag view cards redesigned (the bag, the discard pile and the dice picker): a header band in the die's type colour with its full name and a rarity gem (none for starters); on the left the die drawn in code with its size on it ("d6"), its range, its types in words ("Attack / Insight") and its keyword icons; its description on the right; a core's icon in the bottom-right. Edged in rarity colour, lifts with a white edge on hover, green edge and a tick when picked.
- F79 (round 5) Above End Turn, one row of round brass tokens and no text: a plain token per play, a divider, a reroll token (circling arrow) per reroll, a divider, a redraw token (arrow up) per redraw. Spent tokens go dark; one given by insight is yellow. The play tokens pulse green when you play a die and red when you can't. Hover a group for what it is and how many are left. "N plays left" and the square pips are gone.
- F81 (replaced by F86) Insight in steps of 3 with Inked and Underlined states.
- F79 (round 3) In fights, dice are drawn in code with real pips, keeping a shape per size: coin a circle, d4 a triangle, d6 a square, d8 a diamond, d10 a pentagon, d12 a hexagon. 1-9 show as pips, 10 and up (and 0) as a numeral. Light pips on red, dark on yellow/green/blue/grey. Keyword icons sit small just above a die in hand. The bag view, shop, workbench and rewards still use the old sprites.
- F79 (round 3) As each die is dealt it tumbles while it flies out of the bag, faces flicking, then lands square on its roll with a pop. A reroll tumbles in place. A die taken back from a slot doesn't tumble (same roll). The row above the bag is gone.
- F79 (round 3) Dice in slots and on the new-slot tile are small pip dice too (a little further apart). The corner badge now includes keepsake bonuses as well as slot bonuses, so pips + badge = what it does. Once a die has resolved, its pips show what it did.
- F79 (round 2) No size rule: any die can join a slot of its type (a d4 after a d6). Coins have no special case any more (they're still free to play).
- F79 Fights start with two empty slots. The first coloured die played into one picks its type for the turn; after End Turn both are empty again.
- F79 A slot shows its exact total once its dice are in (with keepsake and slot bonuses), not a range. Each die icon above it shows its number with bonuses. At End Turn the dice do exactly those numbers (unless a keepsake makes a die roll twice, like Navigation Chart: it rolls once more and keeps the higher).
- F79 Click a die you played this turn (in a slot) to take it back: it flies to your hand with the same number and you get the play back. Taking the only coloured die out of a starting slot also returns any generic dice in it. Dice with their own "when played" effect (Invisible, Deepdiver, Echo, Harvest) can't be taken back (hover says why). Playing a die again after taking it back doesn't fire "when played" keepsakes twice (Protective Rigging, Eye patch).
- F79 Right-click a die in hand: it rerolls, once per turn ("Reroll used" if you try again). The first die you drop on the discard pile each turn draws a new one; later discards just discard. Both show above the discard pile and grey out when used.
- F79 End Turn: everything you played goes to the discard pile, except sticky dice.
- F79 The new-slot tile says "New slot", what its dice add up to and what they need ("5 / 6"), with "2+ dice" under it. Dropping a die there uses a play (coins free). Its dice sit above it with their numbers; click one to take it back. With 2 or more dice adding up to the number (slot 3: 6, slot 4: 9, slot 5: 12...; Cursed Heart +3), the slot is built: it keeps all their types (red + blue = an Attack/Block slot, right-click switches), and those dice move into it as its first dice and act this turn (the first coloured one picks its type). They're locked in until End Turn (hover: "It built this slot"), then discarded like the rest. "When sacrificed" dice effects fire then (Bolster, Barrel...). Dice left on the tile at End Turn are discarded.
- F80 Elite fights: kill the elite and the others flee (fade away, no gold), and you win. In a kill/spare elite fight only the elite gets the choice. Boss fight: the boss falling makes any others flee too.
- Things to tell me: does the turn feel like more decisions? Is 6 / 9 / 12 the right cost for new slots? Is a reroll plus a redraw each turn too generous? Do you miss dice staying in slots?

**Batch 18 test list (`fix/v02-feedback`)**
- B124 Chainmaster's Anchor with a Tidebreaker die: in the first slot (no block slot before it) the Anchor doesn't pop and nothing doubles. After a block slot, Tidebreaker's +2 becomes +4 (once per turn; the Anchor pops then). Other keepsake bonuses (Weapon Polish...) are no longer doubled with it.
- B123 Dealt dice always show. If a die ever ends up off screen, or hasn't settled 3 seconds after being dealt, it's put back in the hand area. (Tell me if a hand ever goes missing again: which turn, which enemies, and where the dice flew from when you ended the turn.)
- F75 A debug run (F6) starts with 50 gold like any other (F1 > Run still adds gold).
- F76 Normal enemies have about 20% less health (Ruffian 18, Deckhand 23, Thug 28, Kraken 20...). Elites and the boss are unchanged. Early fights should end a turn or two sooner.
- F77 Workbench: after a tool crafts, it stays in your hand for half a second in its last pose (drill down, hammer mid-smash, cutters closed), then slides back to its spot greyed out. It can't be picked up again (hover says "(used)"); the Craft button doesn't shake while you're still holding. A core still can't be picked back up mid-drill.
- F78 Bag view (the bag, the discard pile, and the dice picker): above the panel on the right, filters with counts (All, Attack, Block, Heal, Insight, Generic; multitype dice count in each of their types) and a "Sort:" button cycling Bag order, Type, Size (biggest first), Rarity (rarest first), Name. Clicking them doesn't close the bag; scrolling resets to the top. A long picker title on the left doesn't overlap them.

**Batch 17 test list (on `dev`, v0.2.0-dev)**
- H10 Main menu: "v0.2.0-dev" small and faint in the bottom-right corner (not overlapping anything; hidden under Settings). Pause menu: the same in the panel's top-right corner, clear of "Paused" and the buttons.
- T03 Dice effects behave exactly as before: Warrior, Reed snap, Bilge, Squall, Tidepusher, Harvest (gold when played or ejected), Deepdiver (only when it's the die played), Echo, Invisible, Lead Line (sacrifice twice). None of them fire for other dice.
- F20 Giant Conch (F1 > Fight builder, or Elite 2): turn 1 Siren Hum (Overwhelm, your insight drops and target locks), then Shell Slam, Echo (copies your last action type: hover says what), Retreat Inward (block), sometimes Siren Hum again. 55 HP, its layers still soak 2 per hit and break with stun. Quill can reroll or halve its moves (not the first).
- F21 New dice (F1 > Dice to grab them): Gunpowder (d4 attack): when it rolls in an attack slot, every other enemy takes 2 (with one enemy, nothing extra). Tidecaller (d6 heal): a 5+ also gives 3 block and pops "Tidecaller!". Ballast (d8 block): never rolls below 4 in a fight (hover a slot with it: range 4-8).
- F23 New events (F1 > Events): "A floating crate" (60 gold, or heal 20%); "The tattooist" (40 gold: a die gains +1 min roll, refused with a message when you're short; 3 alignment; or decline).
- F24 Potions: Rigger's Tonic +2 (was +1), Corsair's Gambit at least +2 plays, Grog of Grit and Captain's Brew +3, Navigator's Brew also gives a play in a fight, Healing Flask 40%. Hover a potion in the top bar: the tooltip ends "Click it to use it" or "Drag it onto a slot in a fight to use it".
- F02 End of a spread: three choices on one panel: Heal X HP (left, always), plus two of: Gain a core, Remove a die, +1 min roll, Gain 50 gold (different each spread end), and Continue below. Greyed ones say why on hover (full health, item slots full, bag of 6 or fewer). Remove a die / +1 min roll open the bag to choose, over the new pages; the pages can't be clicked until you choose.
- F65 Every room starts under dark ink that sweeps off to the right in under half a second (map, fights, shop, events, workbench, main menu). The cursor stays visible on top. It shouldn't slow anything down.
- F15 When a keepsake fires (Looking Glass at a fight's start, Rigger, Bandage...), its name floats up yellow under its icon and fades. A summon intent (Pirate Captain's Open Barrel) shows the plain icon in orange, not the attack icon.
- F40 Dice effects that fire after a roll pop the die's name over its slot ("Reed snap die!", "Bilge die!").



**Fixed, play-tested by Jared, merged to `main` and pushed**

| ID | Bug or task | Batch | Merged |
|---|---|---|---|
| B01 | **Pressing R restarts the game in release builds** | Batch 1: crashes and softlocks | 2026-11-15 |
| B02 | Dying outside combat crashes: events take HP with no floor, then the code reads `oCombat.state` when no oCombat exists | Batch 1: crashes and softlocks | 2026-11-15 |
| B03 | Deleting an item in the workbench crashes: `items[i] = undefined` is followed by a read of `items[i].type` | Batch 1: crashes and softlocks | 2026-11-15 |
| B04 | Flying Dutchman softlock: swapped shop nodes aren't in `all_nodes`, so the next node is unreachable | Batch 1: crashes and softlocks | 2026-11-15 |
| B05 | Barnacle Titan's Barnacle Bind move has no `duration`/`amount`, but the DEBUFF case reads them | Batch 1: crashes and softlocks | 2026-11-15 |
| B06 | Sirens: nested `fail_sirens` is probably not visible from the option methods | Batch 1: crashes and softlocks | 2026-11-15 |
| B07 | Reward generators can loop forever when a filtered pool is empty (core+rare, coin) | Batch 1: crashes and softlocks | 2026-11-15 |
| B08 | Encounter pools never refill, and a bounty shrinks `possible_elites` to 1, so you can get empty fights | Batch 1: crashes and softlocks | 2026-11-15 |
| B09 | Leaving the workbench with a core in slot 2 deletes the core | Batch 1: crashes and softlocks | 2026-11-15 |
| B10 | Persistent coin/alignment particles outlive the run → crash on `oRunManager.credits` | Batch 1: crashes and softlocks | 2026-11-15 |
| M01 | Islands are now saved with each page (Continue would have crashed). | World-map save fixes | 2026-11-15 |
| M02 | Saves carry a version number; older saves are ignored so Continue never loads an incompatible file. Pages/spreads cleared and the book's page art are saved, and the book shows already open when resuming. | World-map save fixes | 2026-11-15 |
| M03 | The book holds on its last spread instead of crashing past spread 8 (stop-gap until acts exist, see F06). | World-map save fixes | 2026-11-15 |
| M04 | Island surfaces are freed on cleanup and rebuilt when the resolution changes. | World-map save fixes | 2026-11-15 |
| T14 | **Seeded debug harness**: start any fight/event/shop with chosen dice and keepsakes from a debug menu. This is the main thing that makes Claude-driven fixes verifiable | Debug menu | 2026-11-16 |
| T01 | **Per-fight enemy instances**: deep-copy the enemy and its moves in `add_enemy_to_fight`, never write to templates | Batch 2: combat rules | 2026-11-16 |
| B20 | **Enemy templates are shared, not copied per fight.** Shiny Scales does `owner.data.moves[ | Batch 2: combat rules | 2026-11-16 |
| B21 | Debuff duration ticks and removal happen *inside* the per-effect loop: a debuff with 2 effects ticks twice, and can delete its neighbour | Batch 2: combat rules | 2026-11-16 |
| B22 | `apply_buff` merges by `_id` only, so temporary Might merged into permanent Might becomes permanent (and vice versa). Re-applying doesn't refresh `remove_next_turn` | Batch 2: combat rules | 2026-11-16 |
| B23 | Code writes `remove_next_turn` onto the shared move.debuff template | Batch 2: combat rules | 2026-11-16 |
| B24 | Enemy Might never applies (the `owner != target` gate fails for enemy rolls). Captain's "Command" (target other) buffs itself. Elizabeak's −2 Might on the player shows as a Might icon with no number ("player gains Might" report) | Batch 2: combat rules | 2026-11-16 |
| B25 | Block absorbs the raw `amount` instead of the post-modifier `final_damage` | Batch 2: combat rules | 2026-11-16 |
| B26 | Cloned dice keep the same `uid`, so duplicates (Echo, Mirage, a second purchase) double-fire Squall, Reed Snap, etc. | Batch 2: combat rules | 2026-11-16 |
| B27 | Warrior die's `after_roll_die` has no uid check: *any* die that rolls its minimum becomes its maximum | Batch 2: combat rules | 2026-11-16 |
| B28 | "Hit all enemies" loops index `room_enemies` by `enemies_left_this_combat`, so they hit corpses and skip living enemies | Batch 2: combat rules | 2026-11-16 |
| B31 | Enemy pseudo-random move picker: the `all_same` loop only compares the last item, and 1 move of history counts as "all same" | Batch 2: combat rules | 2026-11-16 |
| B32 | Target failsafe uses `>` instead of `>=`. An EXIT enemy doesn't shift `enemy_target_index` when target > e | Batch 2: combat rules | 2026-11-16 |
| B40 | **Accurate and Splash dice are never offered** (Echo and Last Stand are registered twice instead) | Batch 2: combat rules | 2026-11-16 |
| H06 | Sign in to GitHub on the first push | Housekeeping | 2026-11-15 |
| B30 | Reserve and Barnacle Bind *assign* `bonus_dice`, which wipes Pickled Cucumber, Kraken's Grasp and Medallion | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B43 | Lead Line re-fires the full dispatcher, so *all* keepsakes double-trigger | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B44 | Chainmaster's `first_die` is never reset | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B45 | Crossword Puzzle is dead (checks the slot type for "None"). Lucky Coin compares a number to `"2"` | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B46 | Cannon Splitter fires on enemy attacks and per die rather than per slot | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B47 | Consumables: Artisan's Ember picks no die with chance 1/(N+1); Mirage Brew is off by one; Navigator's Brew reads oCombat in the workbench; Bilge-Purge uses `=` not `+=` | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B48 | Dome core is named "Binary Core", which also restores the wrong core on load | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B49 | `oRunManager.turn_count` is stuck at 1, so Squall, Fogcaller and Invisible always draw Favourites first | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B50 | Room-start temp-die cleanup deletes while iterating forward and skips dice | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B52 | Assassin's description ("+1 min") doesn't match the code (flat bonus) | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B61 | Can't take the bounty potion: the price check is invisible, with no error and no full-slot message | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B62 | Duplicate keepsakes: the bounty reward stays in the pool, and owned keepsakes are never filtered out (shop, rewards, after Continue) | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B64 | Sirens "Block your ears" checks `"BLOCK"`, but dice use `"BLK"` | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B65 | Broken Sails "Repair" deletes `items[rand]` instead of `items[item_pool[rand]]` (free keepsake) | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B66 | Shipwright gives a duplicate tool (not removed from `master_tool_list`) | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| B68 | Wrong arguments: `clamp(0,x,100)`, `object_exists(oCombat)`, `room = rmMainMenu` | Batch 3: keepsakes, consumables, events, bounty | 2026-11-16 |
| F01 | Boss node and boss reward: boss on the 8th spread of each chapter, choice of boss keepsakes | Chapter ending | 2026-11-16 |
| M05 | Islands and node icons turn with the page: the right-hand page squashes in towards the spine as it lifts, and the left-hand page is covered as the turned page comes down. | Page-turn polish | 2026-11-17 |
| M07 | The boat's position is saved, so Continue puts it back where it was moored. | Page-turn polish | 2026-11-17 |
| B73 | Continue rerolled the node you were in: nodes now remember their fight or event, and the game saves as you enter a node | Continue fix | 2026-11-17 |
| B74 | Shops, treasure rooms and the bounty board rerolled on Continue: they now roll once and are saved | Continue fix (rooms) | 2026-11-17 |
| B70 | Run state that wasn't saved (luck, Dutchman, voyage, bonus dice, draft on offer, seen events, keepsake and tool pools) is now saved | Save gaps | 2026-11-17 |
| B71 | Continue carries on the random sequence (each save reseeds and stores the seed) | Save gaps | 2026-11-17 |
| B72 | Save file fixes: duplicate keys, load guards, Toolbelt item slots | Save gaps | 2026-11-17 |
| H05 | Old debug letter keys use `DEBUG_TOOLS`, so they work whenever run from GameMaker | Tabs, hotkeys, intro | 2026-11-17 |
| B29 | Slot bonuses overwrote each other: now separate bonuses tagged by source | Slot bonuses | 2026-11-17 |
| B75 | Slot bonus per die vs per slot: every die unless the description says otherwise; Repeater Rail first die only; labels show true totals | Slot bonuses | 2026-11-17 |
| F16 | Slot bonuses shown on the dice as a "+N" badge (simple version) | Slot bonuses | 2026-11-17 |
| B34 | Negative intel draws an almost-full ring. Intel above 12 overflows it | Batch 4: quick bug sweep | 2026-11-17 |
| B51 | Multitype dice don't show their colours in the bag, shop, particles or combat tiles (callers pass `action_type`) | Batch 4: quick bug sweep | 2026-11-17 |
| B60 | (Two bounties is intended, decided 2026-11-16.) Reroll doesn't clear `active_bounty`. "Elite 3" is labelled "Unfinished Elite" | Batch 4: quick bug sweep | 2026-11-17 |
| B63 | Workbench drop doesn't register: a die already in a slot is rejected, and the hover flags lag a frame (set in Draw, read in Step) | Batch 4: quick bug sweep | 2026-11-17 |
| B67 | Albatross text says −7 alignment, the code applies −4. 29 options still say "Result" | Batch 4: quick bug sweep | 2026-11-17 |
| B80 | Bag hover box uses `bag_h` for its width. Bag text offsets switch on the wrong `image_index`. The rarity colour is overwritten | Batch 4: quick bug sweep | 2026-11-17 |
| B81 | Scrollbar drag sticks (room vs GUI y, `m_grab_y` never reset) | Batch 4: quick bug sweep | 2026-11-17 |
| B84 | Rest heals with `round()`, potion uses `ceil()`, so they're inconsistent | Batch 4: quick bug sweep | 2026-11-17 |
| B41 | Hover descriptions are wrong after upgrades: static text, the hover preview uses slot −1 (type bonuses never show), duplicated oDice fields drift, and `get_dice_output(read_only=false)` runs every frame and fires keepsake side-effects | Batch 5: dice text from data | 2026-11-17 |
| B42 | `string_has_keyword` is fragile (colons, single sentences, the "Favourite." prefix). `get_keywords_in_string` doesn't trim at all, so Offhand/Balanced show the wrong icons | Batch 5: dice text from data | 2026-11-17 |
| T04 | **Keywords and descriptions as data**: a `keywords: []` field on dice; descriptions generated from templates (`"+{min} min"`) so upgrades update the text | Batch 5: dice text from data | 2026-11-17 |
| T08 | One placement rule, `slot_placement_check`, returning ok, action and a reason | Batch 6: placement rule | 2026-11-17 |
| B35 | Slot highlight and real placement disagreed: both now use the one rule | Batch 6: placement rule | 2026-11-17 |
| F12 | Placement feedback: a tooltip says why a die can't go in a slot, and the hint says what placing will do | Batch 6: placement rule | 2026-11-17 |
| F10 | Enemy intents always shown; insight sharpens the numbers (range when Faded, exact when Legible) | Batch 7: intel rework | 2026-11-16 |
| B33 | Intel timing settled: insight dice roll in the queue and count next turn (instant rolling and this-turn-only were tried and reverted) | Batch 7: intel rework | 2026-11-16 |
| F17 | Next-turn intents: built, then cut (removed the reason to play insight next turn) | Batch 7: intel rework | 2026-11-16 |
| F18 | Quill (10+ insight): rewrite one enemy intent per turn; rewritable intents pulse, glow and show a quill | Batch 7: intel rework | 2026-11-16 |
| F19 | ~~Outguess~~ (cut 2026-11-16 in batch 8: too complex, a minigame of its own): insight rolled this turn that beats your target's number halves its move; outguess bar under the target's intent | Batch 7: intel rework | 2026-11-16 |
| F52 | Intel is called Insight on screen; logbook states Blotted/Faded/Legible/Quill; placeholder page icons; compact panel | Batch 7: intel rework | 2026-11-16 |
| F53 | Overwhelm stays on you for your turn, lowers insight and locks your target | Batch 7: intel rework | 2026-11-16 |
| H07 | Web build: fits the browser at 16:9 on a dark page, no Exit/Resolution/double-Escape in the browser; `docs/web-build.md`, `docs/itch-launch.md` | Batch 8: web build | 2026-11-16 |
| H08 | Sounds compressed to Ogg (were ~20 MB of WAV) | Batch 8: web build | 2026-11-16 |
| F51 | Insight state icons, placeholders drawn in code without the paper (spill, outlined drop, filled drop, quill); real sprites wait for F50 | Batch 8: web build | 2026-11-16 |
| B85 | Web build went black starting a second fight: `ds_exists(undefined)` throws in HTML5; `ds_safe_exists` everywhere | Batch 8: web build | 2026-11-16 |
| B86 | Tooltips drawn in Draw GUI End, above the event window and every other window | Batch 8: web build | 2026-11-16 |
| F04 | New runs start by choosing a die + core pair again | Batch 8: web build | 2026-11-16 |
| F54 | Tutorial: progress.json, map notes, two-turn guided first fight with Skip, one-time tips, Settings > Gameplay > Tutorial next run | Batch 9: tutorial | 2026-11-16 |
| B69 | The intro plays once ever (progress.json), not every new voyage | Batch 9: tutorial | 2026-11-16 |
| B87 | Discard bag opens from the bag itself, not the top right corner | Batch 9: tutorial | 2026-11-16 |
| B88 | Tutorial End Turn outline sits round the button | Batch 9: tutorial | 2026-11-16 |
| B89 | Insight hover panel draws over tutorial notes and tips | Batch 9: tutorial | 2026-11-16 |
| B90 | Cores drop into the workbench's middle slot reliably and draw on top while carried | Batch 9: tutorial | 2026-11-16 |
| F55 | Runs start with only the Drill; the Hammer and Cutters are bought in shops | Batch 9: tutorial | 2026-11-16 |
| B91 | Deepdiver fires only when it is the die played, not for every die after it | Batch 9: tutorial | 2026-11-16 |
| F35 | Pause menu on Escape (Resume, Settings, Save and quit); freezes the fight; Settings returns to it and lost its Main Menu button | Batch 10: playtest-ready | 2026-11-16 |
| F05 | Death and victory show a voyage summary: cause, chapter and spread, run stats (saved with the run). Fixed a crash on death in the web build | Batch 10: playtest-ready | 2026-11-16 |
| F13 | Settings > Gameplay > Combat speed: Slow, Normal, Fast, Fastest | Batch 10: playtest-ready | 2026-11-16 |
| B92 | Main menu drew over Settings; it now hides while Settings is open | Batch 10: playtest-ready | 2026-11-16 |
| B93 | Navigation Chart crashed (web black screen) when the next slot was empty; Rusty Rudder could hit a dead enemy | Batch 11: keepsake crash | 2026-11-17 |
| F56 | Quill rerolls or halves an intent; intent hover says what the enemy does in words | Batch 12: playtest notes | 2026-11-17 |
| F57 | Targeting: red Target marker, click-to-target hint, first multi-enemy tip; alignment and kill/spare tips and tooltips | Batch 12: playtest notes | 2026-11-17 |
| F11 | Enemy targeting indicator (the Target marker, F57) | Batch 12: playtest notes | 2026-11-17 |
| F58 | Roll feedback: "Warrior!", roll-twice shows both rolls | Batch 12: playtest notes | 2026-11-17 |
| F59 | Workbench: Cutters layout (Dice = Basic coin + Remainder), core loss warning, tidy names and distributions, tool mouse hints, step-by-step first-visit tips | Batch 12: playtest notes | 2026-11-17 |
| F02 | At sea workbench: earned per page, choose your dice, each tool once per visit, several crafts per visit (spread-end choices still open) | Batch 12: playtest notes | 2026-11-17 |
| F61 | Spread end: page turn, then Heal X HP / Gain a random core / Continue, with reasons when unavailable | Batch 12: playtest notes | 2026-11-17 |
| F62 | Custom logbook cursor (Settings > Display) | Batch 12: playtest notes | 2026-11-17 |
| F63 | Top bar stays lit under dimming; Embark glows when ready; chosen draft pages outlined in green | Batch 12: playtest notes | 2026-11-17 |
| F64 | UI phase 1: button colours by role, main menu buttons, writing pass, logbook tooltips | Batch 12: playtest notes | 2026-11-17 |
| F66 | Tooltips sit beside the hovered thing (below the top bar for its items), keyword boxes stacked tight | Batch 12: playtest notes | 2026-11-17 |
| F67 | Shop explains failed purchases; End Turn green and breathing when your hand is empty | Batch 12: playtest notes | 2026-11-17 |
| F69 | UI kit: ui_panel, ui_divider, ui_button (shadow, press, disabled reason), Exits and Confirm on the kit, padding | Batch 12: playtest notes | 2026-11-17 |
| F70 | Plays left shown as a label and pips | Batch 12: playtest notes | 2026-11-17 |
| F14 | Action icons on dice (accessibility option); palette change still open | Batch 12: playtest notes | 2026-11-17 |
| F51 | Insight icons redrawn: dry brush, ink-loaded brush, feather quill | Batch 12: playtest notes | 2026-11-17 |
| B83 | Layout stays 1920x1080 at every resolution, so 1440p matches 1080p | Batch 12: playtest notes | 2026-11-17 |
| B94 | Enemies re-centre and glide after deaths | Batch 12: playtest notes | 2026-11-17 |
| B95 | Dealt dice never overlap | Batch 12: playtest notes | 2026-11-17 |
| B96 | A die's range shows in its tooltip title, not over its keyword icons | Batch 12: playtest notes | 2026-11-17 |
| B97 | Warrior check made sturdier (cause of a rolled 1 not found) | Batch 12: playtest notes | 2026-11-17 |
| B98 | Rigger's Tonic and Bilge-Purge drop onto slots reliably, slots pulse while carried | Batch 12: playtest notes | 2026-11-17 |
| B99 | Single Focus is first die only | Batch 12: playtest notes | 2026-11-17 |
| B100 | Bilge Die checks the total with bonuses | Batch 12: playtest notes | 2026-11-17 |
| B101 | Debug coordinates beside enemies turned off | Batch 12: playtest notes | 2026-11-17 |
| B102 | Button surfaces no longer churn (and drawn without surfaces since) | Batch 12: playtest notes | 2026-11-17 |
| B103 | Tooltip boxes measured exactly | Batch 12: playtest notes | 2026-11-17 |
| B104 | Rigger's Tonic crash after use | Batch 12: playtest notes | 2026-11-17 |
| B105 | Enemy hover keeps the intent icon; name replaces Target while hovered | Batch 12: playtest notes | 2026-11-17 |
| B106 | Die name hides on hover; compact keyword boxes | Batch 12: playtest notes | 2026-11-17 |
| B107 | Buff and debuff tooltips tidied | Batch 12: playtest notes | 2026-11-17 |
| B108 | Black flash when taking a reward die (particle created mid-draw) | Batch 12: playtest notes | 2026-11-17 |
| B109 | Workbench crash with too few dice in the bag | Batch 12: playtest notes | 2026-11-17 |
| B110 | Buttons and draft pages drawing black (panels drawn without surfaces) | Batch 12: playtest notes | 2026-11-17 |
| B111 | Splash Die never rolls below 0 | Batch 12: playtest notes | 2026-11-17 |
| B112 | Dimming lines up with the top bar; reward names wrap | Batch 12: playtest notes | 2026-11-17 |
| B113 | Bag view and dice picker draw above every window | Batch 12: playtest notes | 2026-11-17 |
| B114 | Chosen draft page outline follows the paper | Batch 12: playtest notes | 2026-11-17 |
| B115 | Exclusive dice eject whatever is in a slot | Batch 12: playtest notes | 2026-11-17 |
| B116 | Bag icon drawn above the map | Batch 12: playtest notes | 2026-11-17 |
| B117 | Smooth edges on desktop (anti-aliasing, rounder circles, minimum icon strokes) | Batch 12: playtest notes | 2026-11-17 |
| F71 | Settings, bag view, Kill/Spare and Embark on the logbook kit; buttons keep their shape while growing | Batch 13: UI polish | 2026-11-17 |
| F72 | Workbench asks you to open the bag to choose dice (prompt, bag icon, first-visit tip); top bar hoverable with the bag open; finished dice go to the bag | Batch 14: workbench bag | 2026-11-17 |
| F73 | New intro: four lines of text fading in on black (silent for now); Settings > Gameplay > Intro next run; never in a debug run | Batch 14: workbench bag | 2026-11-17 |
| B119 | Black screen drilling a Loaded core into a Harvest Die (gone after the workbench changes) | Batch 14: workbench bag | 2026-11-17 |
| B120 | Core distribution previews ignore keepsakes | Batch 14: workbench bag | 2026-11-17 |
| B121 | Cursor drawn last of all (above the bag and its darkening) | Batch 15: cursor and menu | 2026-11-17 |
| F74 | Menu cog at the top right and Tab open the pause menu (Escape stays the browser's in fullscreen) | Batch 15: cursor and menu | 2026-11-17 |
| B122 | Drilling a core crashed: the used-up Drill let the held mouse pick the core back up; cores now return only on a fresh click, crafts check their ingredients | Batch 16: drill crash | 2026-11-17 |

**Milestones**

- 2026-11-15 Full code audit; this board created.
- 2026-11-15 H01 leaked SSH key deleted on GitHub · H02/H03 repo moved off Google Drive to `C:\Users\Jared\Projects\TidesOfFortune` (Drive copy left as a backup) · H04 `.gitignore` covers keys and builds · world-map WIP saved to `wip/world-map`.
- (Healing potion rounding: already `ceil` in fddd600.)
- 2026-11-16 **Chapters (F06 core):** 7 drafted spreads then a boss spread, ribbon bookmark on the boss page, boss keepsake reward, "chapter complete" screen, chapter 2 with tougher enemies. Deep Lens replaces Looking Glass in place. Alt debug panels retired, map odds moved to the F1 Rooms tab.
- 2026-11-17 **Page-turn polish:** islands and icons turn with the page, boat position saved. A dotted route (M06) was tried and removed at Jared's request.
- 2026-11-17 **Chapter tab and debug additions:** the boss page carries a "Chapter 2" divider tab out of the side of the book (replacing the ribbon); F1 menu gains "Complete this spread" and closes with Escape.
- 2026-11-17 **Three-chapter voyage and testing tools:** a divider tab and a short page stack for every chapter still to come (Chapter 2 teal, Chapter 3 violet); the open spread stays still while turned pages build up on the left; a voyage progress track under the book (a marker per spread, a diamond per boss); beating chapter 3 ends the run with "Voyage complete"; testing hotkeys (Space kills all, H, D, N, Backspace) with an F1 Hotkeys tab; the intro is skipped when run from GameMaker, with a toggle.
- 2026-11-17 **Slot bonuses and testing tools:** tagged slot bonuses (each die or first die), hover breakdown and die badges; Rigger's Tonic is +1 per die; F2/F3/F4 game speed; F1 lists show tooltips on hover.
- 2026-11-17 **Context docs:** root `CLAUDE.md` (workflow, code map, gotchas) and `docs/context/*.md`, one per system, to orient future sessions quickly. Kept up to date in the same commit as code changes.
- 2026-11-17 **Dice as data:** every die has a keywords list that all keyword rules, icons and tooltips read; descriptions show the die's current numbers; the Coin keyword follows die size on every upgrade; hover previews show real ranges.
