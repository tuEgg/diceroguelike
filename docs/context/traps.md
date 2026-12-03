# Traps and lessons

Each one cost a round of fixes. One line for what happened, one for the rule. Add a line whenever a bug costs a playtest; delete what stops being true. `node tools/check/check.js` catches the ones marked (checked).

- **A bare variable name in a script crashes at runtime** (Anchor Golem used a buff template name that was only defined inside `define_*_rules`). Reach shared templates as `oRunManager.<name>`.
- **Names are strings and nothing checks them** (the boss was "The Pirate King" in one place and "Pirate King" in another, so the lookup returned undefined). Enemy names in `enemy_find_by_name`, `summon:` and `chapter_boss_name` must match `enemy_create` exactly. (checked)
- **`ds_exists(undefined)` stops the web build.** Use `ds_safe_exists`. (checked)
- **An enemy's sEnemies frame is its number in `docs/art/enemy-prompts.md`** (0 to 66, no gaps, no repeats, checked), so a frame past the end of the sprite is an enemy whose art is not imported yet: it wraps onto the real frames (it shows another enemy's art until its own is imported). No enemy carries a colour wash or a size change: `enemy_look` is `c_white`, size 1 (it only sets the act), and `enemy_create`'s scale argument is 1, so imported art shows as drawn (the Parrot 0.5 and the Pirate Captain 1.2 are the only exceptions, for now). New enemies take the next number at the end; never renumber. `define_enemies` sorts the list by frame at its end. (checked)
- **Every script and object must be in `Tides of Fortune.yyp`** or GameMaker ignores it. (checked)
- **`pseudo_random` with one move loops forever.** Use `ordered`. The ordered pick skips `use_trigger` moves, or the first move replays.
- **A summoned enemy must set `turn_done = true`**, or it acts as an uncounted extra turn.
- **A debuff meant to repeat per turn goes on `on_enemy_turn_end`** (through `a2_move_landed`), not on the move, or repeated applications add nothing.
- **`on_enemy_take_damage` fires before HP is reduced**; the amount is health lost after block. Anything reading current HP there sees the old value.
- **Stun can leave state stale** (Conch kept a stale stun until it set `state.broken`). When a buff can be stunned or removed mid-effect, check what its state says afterwards. Stun only through `enemy_stun`, never `apply_buff(debuff_stunned)` directly: it carries the stun into the next turn and never stuns an enemy that has already acted.
- **A phase table must repeat the attack boost** (`enemy_apply_attack_boost`) or phase 2 hits 20% softer than phase 1.
- **Edit scripts through exact-anchor Node scripts when a file has CRLF.** Multi-line regex edits missed on line endings and indentation. Keep each file's line endings.
- **Never put backticks and quotes in a bash heredoc to write a doc.** It corrupts the text. Write the file with the Write tool.
- **The IDE rewrites sprite PNGs and the `.yy` while it is open.** Run the art import with GameMaker closed, and don't commit the IDE's re-encoded old frames.
- **A fix to one copy of a behaviour: look for the others** (map peek, junk dice, the ink rows all existed in more than one draw path).
