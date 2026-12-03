# Encounter guide

`docs/design/encounter-guide.html` is generated from the code, so it stays true. Run, from the repo root:

```
node tools/guide/extract.js && node tools/guide/enrich.js && node tools/guide/build.js
```

- `extract.js` reads the enemy definitions (scEnemies, scActTwo, scActThree*) and the encounter lists (scMap) into `out/data.json`.
- `enrich.js` works out the effective numbers (the +20% attack boost, expected damage per turn) into `out/guide-data.json`.
- `notes.js` is the hand-written analysis (roles, archetype reads, handling tips): edit it when a fight changes.
- `template.html` is the page; `build.js` fills it in and writes the guide. The "Read this first" flags are in `build.js`.
