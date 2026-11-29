# Traps and lessons

Each one cost a round of fixes. One line for what happened, one for the rule. Add a line whenever a bug costs a playtest; delete what stops being true. `node tools/check/check.js` catches the ones marked (checked).

- **A bare variable name in a script crashes at runtime** (Anchor Golem used a buff template name that was only defined inside `define_*_rules`). Reach shared templates as `oRunManager.<name>`.
- **Names are strings and nothing checks them** (the boss was "The Pirate King" in one place and "Pirate King" in another, so the lookup returned undefined). Enemy names in `enemy_find_by_name`, `summon:` and `chapter_boss_name` must match `enemy_create` exactly. (checked)
- **`ds_exists(undefined)` stops the web build.** Use `ds_safe_exists`. (checked)
- **A new sprite frame needs the frame count and the index to agree.** `enemy_create`'s second argument must be below the `sEnemies` frame count. (checked)
- **Real art drawn through `enemy_look` with a colour wash comes out stained.** Real art uses `c_white` and size 1. (checked)
- **Every script and object must be in `Tides of Fortune.yyp`** or GameMaker ignores it. (checked)
- **`pseudo_random` with one move loops forever.** Use `ordered`. The ordered pick skips `use_trigger` moves, or the first move replays.
- **A summoned enemy must set `turn_done = true`**, or it acts as an uncounted extra turn.
- **A debuff meant to repeat per turn goes on `on_enemy_turn_end`** (through `a2_move_landed`), not on the move, or repeated applications add nothing.
- **`on_enemy_take_damage` fires before HP is reduced**; the amount is health lost after block. Anything reading current HP there sees the old value.
- **Stun can leave state stale** (Conch kept a stale stun until it set `state.broken`). When a buff can be stunned or removed mid-effect, check what its state says afterwards.
- **A phase table must repeat the attack boost** (`enemy_apply_attack_boost`) or phase 2 hits 20% softer than phase 1.
- **Edit scripts through exact-anchor Node scripts when a file has CRLF.** Multi-line regex edits missed on line endings and indentation. Keep each file's line endings.
- **Never put backticks and quotes in a bash heredoc to write a doc.** It corrupts the text. Write the file with the Write tool.
- **The IDE rewrites sprite PNGs and the `.yy` while it is open.** Run the art import with GameMaker closed, and don't commit the IDE's re-encoded old frames.
- **A fix to one copy of a behaviour: look for the others** (map peek, junk dice, the ink rows all existed in more than one draw path).
