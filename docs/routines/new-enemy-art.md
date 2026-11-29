# Routine: put finished enemy art in the game

Jared does this himself; Claude only if asked. Full detail in `docs/art/enemy-pipeline.md`.

1. Photoshop: transparent PNG, 1024 high, feet 82px from the bottom, one outer stroke, no ground shadow. Save `art/final/NN-name.png`.
2. Close GameMaker.
3. From the project root: `powershell -ExecutionPolicy Bypass -File tools/art/import-enemy-frame.ps1 -Source art/final/NN-name.png -Frame N -Scale S` (N = next free frame; S = 0.225 regulars and creatures, 0.30 elites, bosses TBD).
4. Add the frame to the table in `docs/art/enemy-pipeline.md`.
5. Reopen GameMaker. In the enemy's `enemy_create`, set the second argument to N. In its `enemy_look`, set the colour to `c_white` and the size to `1`.
6. `node tools/check/check.js`, then test the enemy from the F1 debug fight list.
7. Commit the new `sprites/sEnemies` frame files, the script changes and the doc. Leave the IDE's re-encoded old frames out.
