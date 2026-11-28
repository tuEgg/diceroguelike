# Tides of Fortune: style bible (v0.1, 2026-11-25)

The one page every piece of art is checked against, whoever or whatever made it. It extends `docs/art-style-tips.md`.

**The look in one line:** a captain's logbook drawn in a cartoon adventure style. Bold ink outlines, flat colour, one flat shadow, a sea-chart palette. References: Adventure Time and Flapjack (flat colour, chunky outline, silly-serious faces), Rinthine (flat shapes animated with simple motion).

## Palette (from `scUI.gml`; hex is what the game uses)

| Role | Hex |
|---|---|
| Ink (outlines, marks) | `#2A1D12` |
| Soft ink | `#5B4632` |
| Paper / paper light / paper shade | `#E7D6B0` / `#F1E4C4` / `#C9B48A` |
| Brass | `#C9A060` |
| Slate (dark cards) | `#1A1E28` |
| Attack red | `#B33A22` |
| Block blue | `#6FA8E8` |
| Heal green | `#3C9A68` |
| Gold (accent only) | `#F2D24A` |
| Ink pot navy | `#2A2E4C` |
| Derived: wood `#9A6A3E`, leather `#6E4B30`, steel `#8C939B`, rope `#D2B47C` | |

Characters and creatures may add **skin and fur tones, plus up to two accent colours each**, kept to the saturation of the pigments above. No neon, no pure white or pure black fills (paper-light and ink instead).

## Drawing rules

1. **One outline.** Ink, one weight per asset class: icons 11 units on a 256 canvas (about 2 px at 48 px; 14 ate small shapes); characters about 3% of their height. Rounded joins and caps.
2. **Flat colour plus one shadow tone** (the fill mixed 28% toward ink), on the bottom right. At most one highlight, in paper light, top left. No gradients, no glow, no airbrushing.
3. **Light from the top left.**
4. **Sits on the table.** Icons get a flat contact shadow (ink at 28%) under them. Creatures stand on a flat ellipse shadow.
5. **Silhouette first.** Solid black at 48 px, each icon must be told apart from the others. Medallions and coins fail this by design, so their outline shape must differ (notched, square, scalloped) if they sit next to each other.
6. **Rarity lives in the frame**, never in the object's colours: grey, green, purple rings (`rarity_colour`).
7. **Shape language:** chunky, a little lopsided, big heads on small bodies, eyes with heavy lids. Objects are things a pirate would own, slightly worn. Faces are expressive, never realistic.
8. **Texture:** none in the art. The game adds one paper-grain layer at runtime so every asset shares it.

## Sizes

| Asset | Source canvas | Shown at |
|---|---|---|
| Keepsake, item, potion, core icons | 256 x 256 | 48-96 px |
| Keyword, intent, buff icons | 128 x 128 | 24-40 px |
| Tools (workbench) | 512 high | about 220 px |
| Enemies (regular) | 1024 high | 190-260 px |
| Elites and bosses | 1536 high | 300-420 px |

## Checks every batch must pass

- Palette: nothing outside the table (the build script snaps and reports stray colours).
- Silhouette sheet reads at 48 px.
- On a parchment card and on the dark slate card, both.
- Line weight matches the golden set (below).
- Next to the screenshots in `docs/art/golden/` it looks like the same game.

## Golden set (to fill)

The approved pieces new work is compared with. Currently: the ten icons from the first test batch (`tools/art/out/icons/`) once approved, plus the enemy pieces you pick from the first Midjourney round. Keep them in `docs/art/golden/`.

## Getting art into the game

`node tools/art/build.js` redraws the contact sheets (tools/art/out). `node tools/art/export.js` renders the icons into the GameMaker sprites (sKeepsake 65 px, sCores 81 px, sConsumables 76 px, sToolSilhouettes, the big tools sHammer/sDrill/sScissors with the origin at the grip, sWorkbenchBin) and rewrites each keepsake's `sub_image` in scKeepsakes.gml (frame order = definition order). Run it with GameMaker closed, then reopen the project. Edit the drawing code (icons.js, cores.js, sets/), never the PNGs.

## Cores

Each core is a faceted geometric block with its own outline (hexagon, octagon, diamond, bell, dome, triangle, square, pentagon, tall slab, heptagon, star), lit from the top left, with brass weights set on the side the dice favour, like lead drilled into a die. A weight always sits on a corner of the block (or the middle, where the facet lines meet), never loose on a face. Blue-grey for neutral cores, teal for alignment ones. Source: `tools/art/cores.js`.

## Glyph icons

Keyword, intent and buff/debuff icons (`sets/glyphs.js`, `node tools/art/export_glyphs.js`) are WHITE with an ink outline because the game tints them in code: sDebuffIcon 16 frames (one per buff template, `icon_index` in scDebuffs), sIntentIcons 7 (6 is attack+block), sKeywordIcons 11. `node tools/art/glyphs_tinted.js` shows them tinted.
