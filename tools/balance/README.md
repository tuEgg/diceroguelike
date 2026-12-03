# Balance log

In a run started from GameMaker (`DEBUG_TOOLS`), every fight is logged turn by turn (F423, `scHelpers` BALANCE LOG): damage dealt, damage their block soaked, block gained, block that stopped hits, damage taken, healing, and luck (F444): dice rolled as dealt, their total and what those dice average (so 100% is even luck), and ink rerolls with what they added. Also the chapter, node (fight, elite, boss, or debug for F1 fights), enemies, HP, bag and keepsakes.

- The log is saved with the run and written after every fight to the save folder: `%LOCALAPPDATA%\Tides_of_Fortune\balance_<run>.json`.
- F1 > Balance shows per-chapter averages and recent fights, and copies the summary or full JSON to the clipboard.
- `node tools/balance/summarise.js` reads every log in the save folder (or the files or folders you name) and prints per-chapter averages (split by fight, elite, boss) and every fight. Debug fights are listed but not averaged.
