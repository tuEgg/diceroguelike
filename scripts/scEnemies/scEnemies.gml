// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function enemy_create(_name, _index, _shadow_scale, _max_hp, _bounty, _starting_block, _moves_array, _move_order, _elite = false, _passive = undefined)
{
    var e = {
        name: _name,
        max_hp: _max_hp,
        current_hp: _max_hp,
        bounty: _bounty,
		starting_block: _starting_block,
        moves: ds_list_create(),
		move_order: _move_order,
		elite: _elite,
		passive: _passive,
		index: _index, // sEnemies index to draw in the room
		shadow_scale: _shadow_scale,
    	act: 1,            // which act it belongs to (the F1 fight list groups by it)
    	tint: c_white,     // placeholder art: a colour wash and a size (enemy_look, scEnemyRules)
    	size: 1
    };
    
    // Copy all moves into its list
    for (var i = 0; i < array_length(_moves_array); i++) {
		ds_list_add(e.moves, _moves_array[i]);
    }
    
    return e;
}

// v0.2 (2026-11-19): normal enemies' health cut by about 20% (Jared: early fights took too long); elites and bosses unchanged
function define_enemies() {
	// Create a global enemy list to hold all types
	global.enemy_list = ds_list_create();

	// -------------------------------
	// ENEMY ORDER = SPRITE FRAME (the list in docs/art/enemy-prompts.md)
	// The second argument of enemy_create is the sEnemies frame and the number in that doc. Frames 0 to 5 have art.
	// The rest are placeholders until their art is imported: the frame number wraps onto the real frames. No enemy has a colour wash or a size change (enemy_look is c_white, size 1, and the scale argument is 1) so art shows exactly as drawn; only the Parrot (0.5) and Pirate Captain (1.2) keep a scale.
	// Acts 2 and 3 have more enemies in scActTwo, scActThree, scActThreeB and scActThreeBoss. define_enemies sorts the list by frame at the end.
	// -------------------------------

	// -------------------------------
	// ACT 1
	// -------------------------------

	// Basic enemy that does attacks and defends
	var pirate_ruffian_moves = [
	    { dice_amount: 1, dice_value: 8, action_type: "ATK", bonus_amount: 1, move_name: "Pointed Cutlass" },
	    { dice_amount: 2, dice_value: 2, action_type: "BLK", bonus_amount: 3, move_name: "Block" },
	];
	var pirate_ruffian = enemy_create("Pirate Ruffian", 0, 1, 18, 7, 0, pirate_ruffian_moves, "pseudo_random");
	ds_list_add(global.enemy_list, pirate_ruffian);

	// Weak enemy that always copies the players last intent
	var parrot_moves = [
	    { dice_amount: 3, dice_value: 2, action_type: "MIMIC", bonus_amount: 1, move_name: "Mimic", timing: "last" },
	    { dice_amount: 3, dice_value: 2, action_type: "MIMIC", bonus_amount: 1, move_name: "Mimic", timing: "last" },
	];
	var parrot = enemy_create("Parrot", 1, 0.5, 8, 5, 0, parrot_moves, "pseudo_random");
	ds_list_add(global.enemy_list, parrot);

	// Basic enemy that has attack, defend and a disabling debuff
	var baby_kraken_moves = [
	    { dice_amount: 2, dice_value: 3, action_type: "ATK", bonus_amount: 3, move_name: "Tentacle Whip" }, // was 2d2+2: harmless at 35 health (2026-12-03)
	    { dice_amount: 3, dice_value: 2, action_type: "BLK", bonus_amount: 0, move_name: "Coil", timing: "first" },
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Bind", timing: "last", debuff: debuff_bind, amount: 1, duration: 1 },
	];
	var baby_kraken = enemy_create("Baby Kraken", 2, 1, 35, 16, 0, baby_kraken_moves, "pseudo_random");
	ds_list_add(global.enemy_list, baby_kraken);

	// Moderate enemy that builds up block over time, doesn't lose it between turns.
	var turtle_moves = [
	    { dice_amount: 2, dice_value: 2, action_type: "BLK", bonus_amount: 6, move_name: "Withdraw", timing: "first" }, // Aim
	    { dice_amount: 4, dice_value: 2, action_type: "ATK", bonus_amount: 4, move_name: "Claw" }, // Volley Fire
	    { dice_amount: 2, dice_value: 4, action_type: "BLK/ATK", bonus_amount: 1, move_name: "Rapid Spin" }, // Volley Fire
	];
	var turtle = enemy_create("Turtle", 3, 1, 16, 18, 32, turtle_moves, "pseudo_random", false, passive_turtle_shell);
	ds_list_add(global.enemy_list, turtle);

	// Grows a Spine with every hit that gets through (stung back for 1). Eject Spines (1d2 a Spine) once it has 3, always at 5
	// (Jared, 2026-12-03; passive_puffer_spines in scEnemyRules). It starts with 1.
	var pufferfish_moves = [
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 6, move_name: "Puff Charge", weight: 50 },
	    { dice_amount: 3, dice_value: 2, action_type: "ATK", bonus_amount: 0, move_name: "Eject Spines", timing: "last", weight: 50, stacks_id: "puffer_spines", stacks_min: 3, stacks_force: 5, dice_per_stack: 1 },
	    { dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 2, move_name: "Roll", weight: 50 }
	];
	var pufferfish = enemy_create("Pufferfish", 4, 1, 38, 17, 0, pufferfish_moves, "weighted", false, passive_puffer_spines);
	ds_list_add(global.enemy_list, pufferfish);

	// Elite that buffs others and summons minions to the fight.
	var pirate_captain_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "BUFF", bonus_amount: 0, move_name: "Command", timing: "first", debuff: buff_might, weight: 20, use_trigger: "FIRST", target: "other", include_self: true, amount: 1, duration: -1 }, // Command: stacks for the rest of the fight, on an ally or himself
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 6, move_name: "Pistol Shot", weight: 50 },
	    { dice_amount: 2, dice_value: 2, action_type: "BLK", bonus_amount: 4, move_name: "Take Cover", weight: 30 }, // was 3d2+8 at 40: it made the fight 10 turns (2026-12-03)
	    { dice_amount: 1, dice_value: 1, action_type: "SUMMON", bonus_amount: 0, move_name: "Open Barrel", timing: "last", weight: 0, summon: "Barrel o' Fish", use_trigger: "HEALTH 50" } // Pistol Shot
	];
	var pirate_captain = enemy_create("Pirate Captain", 5, 1.2, 60, 45, 0, pirate_captain_moves, "weighted", true);
	ds_list_add(global.enemy_list, pirate_captain);

	// Spends 2 turns charging, third turn dealing big damage, then runs away on the final turn
	var peg_leg_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "NONE", bonus_amount: 0, move_name: "Stretching" },
	    { dice_amount: 1, dice_value: 1, action_type: "NONE", bonus_amount: 0, move_name: "Removing Leg" },
	    { dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 14, move_name: "Throwing Leg", timing: "last" },
	    { dice_amount: 1, dice_value: 2, action_type: "EXIT", bonus_amount: 2, move_name: "Escaping", timing: 2 },
	];
	var peg_leg = enemy_create("Peg-leg", 6, 1, 26, 20, 0, peg_leg_moves, "ordered");
	ds_list_add(global.enemy_list, enemy_look(peg_leg, c_white, 1));

	// Pack enemy that does attacks and defends
	var seagull_moves = [
	    { dice_amount: 2, dice_value: 2, action_type: "ATK", bonus_amount: -1, move_name: "Peck", timing: "first" },
	    { dice_amount: 1, dice_value: 2, action_type: "BLK", bonus_amount: 2, move_name: "Evade" },
	];
	var seagull = enemy_create("Seagull", 7, 1, 9, 8, 0, seagull_moves, "pseudo_random");
	ds_list_add(global.enemy_list, enemy_look(seagull, c_white, 1));

	// Basic enemy that has attack and defend.
	var deckhand_moves = [
	    { dice_amount: 1, dice_value: 6, action_type: "ATK", bonus_amount: 3, move_name: "Slash" }, // Slash
	    { dice_amount: 1, dice_value: 4, action_type: "BLK", bonus_amount: 4, move_name: "Duck" }  // Duck
	];
	var deckhand = enemy_create("Deckhand", 8, 1, 23, 15, 0, deckhand_moves, "pseudo_random");
	ds_list_add(global.enemy_list, enemy_look(deckhand, c_white, 1));

	// Moderate enemy that has a debuff
	var thug_moves = [
	    { dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 5, move_name: "Heavy Swing", timing: "last" }, // Heavy Swing
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Mock", timing: "last", debuff: debuff_mock, amount: 1, duration: 1, no_repeat: true }, // never twice in a row (Jared, 2026-12-03)
	    { dice_amount: 1, dice_value: 4, action_type: "BLK", bonus_amount: 4, move_name: "Parry" }  // Duck
	];
	var thug = enemy_create("Thug", 9, 1, 28, 17, 0, thug_moves, "pseudo_random");
	ds_list_add(global.enemy_list, enemy_look(thug, c_white, 1));

	// Comes in a pair with Bill, has a debuff, and a passive.
	var elizabeak_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Flutter", timing: "last", debuff: debuff_flutter, amount: 1, duration: 1, weight: 30}, // your Might goes to Bill
	    { dice_amount: 2, dice_value: 2, action_type: "BLK/ATK", bonus_amount: 3, move_name: "Flap", weight: 70 },
	    { dice_amount: 2, dice_value: 2, action_type: "HEAL", bonus_amount: 3, move_name: "Rest", timing: "last", use_trigger: "HEALTH 50", weight: 0 },
	];
	var elizabeak = enemy_create("Elizabeak", 10, 1, 20, 8, 0, elizabeak_moves, "weighted", false, passive_heartache);
	ds_list_add(global.enemy_list, enemy_look(elizabeak, c_white, 1));

	// Comes in a pair with Elizabeak, has a buff, and a passive.
	var bill_moves = [
	    { dice_amount: 2, dice_value: 3, action_type: "ATK", bonus_amount: 2, move_name: "Heavy Swing", timing: "last" }, // Heavy Swing
	    { dice_amount: 1, dice_value: 1, action_type: "BUFF", bonus_amount: 0, move_name: "Shield Wing", timing: "first", debuff: buff_barrier, amount: 1, duration: -1 }, // a Barrier on him and Elizabeak
	    { dice_amount: 1, dice_value: 4, action_type: "BLK", bonus_amount: 4, move_name: "Parry" }  // Duck
	];
	var bill = enemy_create("Bill", 11, 1, 32, 17, 0, bill_moves, "pseudo_random", false, passive_heartache);
	ds_list_add(global.enemy_list, enemy_look(bill, c_white, 1));

	// Moderate enemy that aims, fires, reloads on a cycle.
	var gunner_moves = [
	    { dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 5, move_name: "Take Aim" }, // Aim
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 6, move_name: "Volley Fire", timing: "last" }, // Volley Fire
	    { dice_amount: 0, dice_value: 0, action_type: "NONE", bonus_amount: 0, move_name: "Reload" } // Reload
	];
	var gunner = enemy_create("Corsair Gunner", 12, 1, 28, 19, 0, gunner_moves, "ordered");
	ds_list_add(global.enemy_list, enemy_look(gunner, c_white, 1));

	// Support enemy that heals others and debuffs the player.
	var barrel_of_fish_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Rot", timing: "last", debuff: debuff_rot, weight: 25, amount: 1, duration: 1  },
	    { dice_amount: 2, dice_value: 2, action_type: "HEAL", bonus_amount: 4, move_name: "Feeding Frenzy", timing: "last", weight: 25, target: "other" },
	    { dice_amount: 2, dice_value: 2, action_type: "ATK", bonus_amount: 0, move_name: "Snap", weight: 50, timing: "first" }
	];
	var barrel_of_fish = enemy_create("Barrel o' Fish", 13, 1, 12, 10, 0, barrel_of_fish_moves, "weighted");
	ds_list_add(global.enemy_list, enemy_look(barrel_of_fish, c_white, 1));

	// Pack enemy that gets stronger when attacked, and messes with player focus.
	var driftnet_fish_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "BUFF", bonus_amount: 0, move_name: "Shiny Scales", timing: "first", debuff: buff_shiny_scales, amount: 1, duration: -1, weight: 0, use_trigger: "FIRST" },
	    { dice_amount: 1, dice_value: 2, action_type: "ATK", bonus_amount: 3, move_name: "Snap", weight: 75 },
	    { dice_amount: 0, dice_value: 6, action_type: "DRAIN", bonus_amount: 0, move_name: "Overwhelm", timing: "first", weight: 25 }
	];
	var driftnet_fish = enemy_create("Driftnet Fish", 14, 1, 14, 10, 0, driftnet_fish_moves, "weighted");
	ds_list_add(global.enemy_list, enemy_look(driftnet_fish, c_white, 1));

	// Teaches Grudge cheaply before the Bosun tests it (docs/design/sts-enemy-analysis.md).
	var brawler_moves = [
	    { dice_amount: 1, dice_value: 4, action_type: "ATK", bonus_amount: 10, move_name: "Haymaker", weight: 60 },
	    { dice_amount: 2, dice_value: 3, action_type: "BLK", bonus_amount: 2, move_name: "Guard", weight: 40 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Brawler", 15, 1, 26, 16, 0, brawler_moves, "weighted", false, passive_grudge), c_white, 1));

	// Elite that disrupts intel, echoes attacks, and has a shell: each hit loses 1 damage until it breaks after 15 health lost (passive_conch_layers).
	// (F20) its only move used to be Command, an ally buff, though it always fights alone: now it hums to blot your
	// insight, echoes your last action back at you, slams and shelters behind its layers
	var giant_conch_moves = [
	    { dice_amount: 0, dice_value: 6, action_type: "DRAIN", bonus_amount: 0, move_name: "Siren Hum", timing: "first", weight: 0, use_trigger: "FIRST" },
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 3, move_name: "Shell Slam", weight: 40 },
	    { dice_amount: 2, dice_value: 4, action_type: "MIMIC", bonus_amount: 2, move_name: "Echo", timing: "last", weight: 30 },
	    { dice_amount: 3, dice_value: 2, action_type: "BLK", bonus_amount: 5, move_name: "Retreat Inward", weight: 20 },
	    { dice_amount: 0, dice_value: 6, action_type: "DRAIN", bonus_amount: 0, move_name: "Siren Hum", timing: "first", weight: 10 },
	];
	var giant_conch = enemy_create("Giant Conch", 16, 1, 55, 50, 0, giant_conch_moves, "weighted", true, passive_conch_layers);
	ds_list_add(global.enemy_list, enemy_look(giant_conch, c_white, 1));

	// The scaling elite for Act 1: blocking makes him hit harder (once a turn). Race him, or take a hit instead of a small block.
	var bosun_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "BUFF", bonus_amount: 0, move_name: "Bellow", timing: "first", debuff: buff_might, amount: 1, duration: -1, weight: 0, use_trigger: "FIRST" },
	    { dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 4, move_name: "Belaying Pin", weight: 45 },
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 2, move_name: "Lash", timing: "last", weight: 35 },
	    { dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 4, move_name: "Brace", weight: 20 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("The Bosun", 17, 1, 66, 45, 0, bosun_moves, "weighted", true, passive_grudge), c_white, 1));

	// Barnacles (Jared, 2026-12-03): a five-turn cycle, not shown ahead (learn it). He opens with 2 Barnacles on the big
	// Barrage (3d4), then the Wall (2d4 a Barnacle), then Bind sheds them all (bare: hits on him deal 2 more), then the
	// Barrages build back up: 1d4, 2d4, 3d4. passive_titan_barnacles in scEnemyRules; stacks_clear / stacks_add /
	// dice_per_stack in oCombat Step. 110 health (80 died in 4 turns to a strong deck).
	var titan_moves = [
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 6, move_name: "Barnacle Barrage", timing: "last", stacks_id: "titan_barnacles", stacks_add: 1, dice_per_stack: 1 },
	    { dice_amount: 6, dice_value: 4, action_type: "BLK", bonus_amount: 4, move_name: "Barnacle Wall", timing: "first", stacks_id: "titan_barnacles", dice_per_stack: 2 },
	    { dice_amount: 1, dice_value: 6, action_type: "DEBUFF", bonus_amount: 0, move_name: "Barnacle Bind", timing: "last", debuff: debuff_barnacle_bind, amount: 1, duration: 1, stacks_id: "titan_barnacles", stacks_clear: true },
	    { dice_amount: 1, dice_value: 4, action_type: "ATK", bonus_amount: 6, move_name: "Barnacle Barrage", timing: "last", stacks_id: "titan_barnacles", stacks_add: 1, dice_per_stack: 1 },
	    { dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 6, move_name: "Barnacle Barrage", timing: "last", stacks_id: "titan_barnacles", stacks_add: 1, dice_per_stack: 1 },
	];
	var titan = enemy_create("Barnacle Titan", 18, 1, 110, 151, 0, titan_moves, "ordered", false, passive_titan_barnacles);
	ds_list_add(global.enemy_list, enemy_look(titan, c_white, 1));

	// -------------------------------
	// ACT 2: THE SMUGGLERS' REACH (v0.4, docs/design/enemies-act2-3.md). Hard-coded numbers, no chapter scaling (Jared, 2026-11-28)
	// -------------------------------

	// Hit-and-hide crew. The plain Act 2 body.
	var smuggler_moves = [
	    { dice_amount: 1, dice_value: 6, action_type: "ATK", bonus_amount: 5, move_name: "Quick Stab", weight: 60 },
	    { dice_amount: 2, dice_value: 2, action_type: "BLK", bonus_amount: 6, move_name: "Hide the Goods", weight: 40 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Smuggler", 19, 1, 33, 15, 0, smuggler_moves, "weighted"), c_white, 1, 2));

	// Buffs the crew. Kill it first or everything hits harder.
	var lookout_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "BUFF", bonus_amount: 0, move_name: "Signal", timing: "first", debuff: buff_might, weight: 40, target: "other", amount: 1, duration: -1 },
	    { dice_amount: 1, dice_value: 4, action_type: "ATK", bonus_amount: 4, move_name: "Sling Shot", weight: 60 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Lookout", 20, 1, 21, 12, 0, lookout_moves, "weighted"), c_white, 1, 2));

	// Takes your ink, then hits.
	var cutpurse_moves = [
	    { dice_amount: 0, dice_value: 3, action_type: "DRAIN", bonus_amount: 0, move_name: "Distract", timing: "first", weight: 35 },
	    { dice_amount: 1, dice_value: 8, action_type: "ATK", bonus_amount: 5, move_name: "Knife in the Ribs", weight: 65 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Cutpurse", 21, 1, 30, 14, 0, cutpurse_moves, "weighted"), c_white, 1, 2));

	// Keeps its block between turns, like the Turtle, but hits in a flurry.
	var reef_crab_moves = [
	    { dice_amount: 2, dice_value: 2, action_type: "BLK", bonus_amount: 8, move_name: "Burrow", timing: "first" },
	    { dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 6, move_name: "Pinch" },
	    { dice_amount: 3, dice_value: 2, action_type: "ATK", bonus_amount: 3, move_name: "Snip Snip", timing: "last" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Reef Crab", 22, 1, 39, 17, 12, reef_crab_moves, "pseudo_random", false, a2_passive_clam), c_white, 1, 2));

	// Hides, then lunges and binds a slot.
	var moray_moves = [
	    { dice_amount: 2, dice_value: 2, action_type: "BLK", bonus_amount: 7, move_name: "Slip Into the Rocks", timing: "first" },
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 6, move_name: "Lunge", timing: "last" },
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Coil", timing: "last", debuff: debuff_bind, amount: 1, duration: 1 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Moray Eel", 23, 1, 39, 18, 0, moray_moves, "ordered"), c_white, 1, 2));

	// Lights a fuse, then blows. Like the Peg-leg: a big hit on a clock.
	var powder_monkey_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "NONE", bonus_amount: 0, move_name: "Lighting Fuse" },
	    { dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 11, move_name: "Boom", timing: "last" },
	    { dice_amount: 1, dice_value: 2, action_type: "EXIT", bonus_amount: 2, move_name: "Scampering", timing: 2 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Powder Monkey", 24, 1, 18, 16, 0, powder_monkey_moves, "ordered", false, a2_passive_fuse), c_white, 1, 2));

	// Heals itself once when low. Slow to put down.
	var drowned_sailor_moves = [
	    { dice_amount: 2, dice_value: 3, action_type: "ATK", bonus_amount: 6, move_name: "Waterlogged Swing", weight: 60 },
	    { dice_amount: 2, dice_value: 3, action_type: "BLK", bonus_amount: 6, move_name: "Sink Down", weight: 40 },
	    { dice_amount: 2, dice_value: 4, action_type: "HEAL", bonus_amount: 5, move_name: "Rise Again", timing: "last", use_trigger: "HEALTH 40", weight: 0 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Drowned Sailor", 25, 1, 39, 17, 0, drowned_sailor_moves, "weighted"), c_white, 1, 2));

	// Pack enemy: little hits that leave Rot.
	var jellyfish_moves = [
	    { dice_amount: 1, dice_value: 4, action_type: "ATK", bonus_amount: 4, move_name: "Sting", weight: 65 },
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Venom", timing: "last", debuff: debuff_rot, amount: 1, duration: 1, weight: 35 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Jellyfish", 26, 1, 18, 9, 0, jellyfish_moves, "weighted"), c_white, 1, 2));

	// Blots your insight, then comes out of the fog.
	var fog_wraith_moves = [
	    { dice_amount: 0, dice_value: 4, action_type: "DRAIN", bonus_amount: 0, move_name: "Thicken the Fog", timing: "first", weight: 30 },
	    { dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 5, move_name: "Chill Touch", weight: 50 },
	    { dice_amount: 2, dice_value: 2, action_type: "BLK", bonus_amount: 6, move_name: "Fade", weight: 20 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Fog Wraith", 27, 1, 30, 18, 0, fog_wraith_moves, "weighted", false, a2_passive_ink_sac), c_white, 1, 2));

	// Plots a course (block bonus), then closes in with a plays-down debuff.
	var navigator_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "BUFF", bonus_amount: 0, move_name: "Plot a Course", timing: "first", debuff: buff_balance, amount: 2, duration: -1, weight: 0, use_trigger: "FIRST" },
	    { dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 5, move_name: "Boarding Axe", weight: 45 },
	    { dice_amount: 2, dice_value: 3, action_type: "BLK", bonus_amount: 6, move_name: "Brace", weight: 35 },
	    { dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 5, move_name: "Boarding Axe", weight: 0 },
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Tangle the Lines", timing: "last", debuff: debuff_barnacle_bind, amount: 1, duration: 1, weight: 20 },
	];
	var navigator = enemy_create("Navigator", 28, 1, 36, 18, 0, navigator_moves, "ordered");
	navigator.show_next = 2; // its next two moves are shown (drawn in oCombat)
	ds_list_add(global.enemy_list, enemy_look(navigator, c_white, 1, 2));

	// Calls her crew when hurt and hits hard behind them.
	var smuggler_queen_moves = [
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 8, move_name: "Gilded Cutlass", weight: 40 },
	    { dice_amount: 3, dice_value: 2, action_type: "BLK", bonus_amount: 10, move_name: "Counting House", weight: 30 },
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Jeer", timing: "last", debuff: debuff_mock, amount: 1, duration: 1, weight: 30 },
	    { dice_amount: 1, dice_value: 1, action_type: "SUMMON", bonus_amount: 0, move_name: "Call the Crew", timing: "last", weight: 0, summon: "Smuggler", use_trigger: "HEALTH 50" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Smuggler Queen", 36, 1, 98, 45, 0, smuggler_queen_moves, "weighted", true), c_white, 1, 2));

	// Takes your ink and your plays, and copies your last action.
	var phantom_moves = [
	    { dice_amount: 0, dice_value: 6, action_type: "DRAIN", bonus_amount: 0, move_name: "Cold Ledger", timing: "first", weight: 20 },
	    { dice_amount: 1, dice_value: 1, action_type: "SUMMON", bonus_amount: 0, move_name: "Impound", timing: "first", weight: 0, summon: "Strongbox", use_trigger: "FIRST" },
	    { dice_amount: 2, dice_value: 4, action_type: "MIMIC", bonus_amount: 6, move_name: "Audit", timing: "last", weight: 30 },
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 6, move_name: "Dock Pay", weight: 30 },
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Short Hands", timing: "last", debuff: debuff_barnacle_bind, amount: 1, duration: 1, weight: 20 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Phantom Quartermaster", 37, 1, 90, 45, 0, phantom_moves, "weighted", true, a2_passive_impound), c_white, 1, 2));

	// Rots and binds, and mends itself.
	var brine_hag_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Curse of Rot", timing: "first", debuff: debuff_rot, amount: 1, duration: 1, weight: 25 },
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Hag's Grasp", timing: "last", debuff: debuff_bind, amount: 1, duration: 1, weight: 20 },
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Kelp Snare", timing: "last", debuff: a2_debuff_kelp, amount: 1, duration: 1, weight: 20 },
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 7, move_name: "Barnacled Nails", weight: 25 },
	    { dice_amount: 2, dice_value: 4, action_type: "HEAL", bonus_amount: 4, move_name: "Brine Broth", timing: "last", weight: 10 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Brine Hag", 38, 1, 93, 45, 0, brine_hag_moves, "weighted", true), c_white, 1, 2));

	// Chapter 2's boss. Rises in cycles: shields, a heavy hit, a bind, and (once hurt) calls up his drowned crew.
	var admiral_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "BUFF", bonus_amount: 0, move_name: "Raise the Flag", timing: "first", debuff: buff_might, amount: 2, duration: -1, weight: 0, use_trigger: "FIRST" },
	    { dice_amount: 3, dice_value: 6, action_type: "ATK", bonus_amount: 8, move_name: "Broadside", timing: "last", weight: 35 },
	    { dice_amount: 2, dice_value: 6, action_type: "BLK", bonus_amount: 9, move_name: "Ghostly Hull", timing: "first", weight: 30 },
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Anchor Chain", timing: "last", debuff: debuff_bind, amount: 1, duration: 1, weight: 20 },
	    { dice_amount: 0, dice_value: 5, action_type: "DRAIN", bonus_amount: 0, move_name: "Tolling Bell", timing: "first", weight: 15 },
	    { dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 3, move_name: "Barnacle Shot", timing: "last", weight: 25 },
	    { dice_amount: 1, dice_value: 1, action_type: "SUMMON", bonus_amount: 0, move_name: "Raise the Crew", timing: "last", weight: 0, summon: "Drowned Sailor", use_trigger: "HEALTH 50" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("The Drowned Admiral", 41, 1, 158, 151, 0, admiral_moves, "weighted", false, a2_passive_barnacle), c_white, 1, 2));

	// the v0.4 casts: their own scripts, their own rules
	define_act_two_enemies();
	define_act_three_enemies();

	// keep the list in sprite-frame order, whichever file defined each enemy: that is the art order in docs/art/enemy-prompts.md
	var _sorted = [];
	for (var i = 0; i < ds_list_size(global.enemy_list); i++) array_push(_sorted, global.enemy_list[| i]);
	array_sort(_sorted, function(_a, _b) { return _a.index - _b.index; });
	ds_list_clear(global.enemy_list);
	for (var i = 0; i < array_length(_sorted); i++) ds_list_add(global.enemy_list, _sorted[i]);
}

/// @func enemy_copy_for_fight(_enemy)
/// @desc Returns a copy of an enemy definition with its own move list and its own move structs.
///       The buff templates the moves point at are shared on purpose, apply_buff clones those itself.
function enemy_copy_for_fight(_enemy) {
	var _copy = {};
	var _names = variable_struct_get_names(_enemy);
	for (var i = 0; i < array_length(_names); i++) {
		variable_struct_set(_copy, _names[i], variable_struct_get(_enemy, _names[i]));
	}
	
	_copy.moves = ds_list_create();
	for (var m = 0; m < ds_list_size(_enemy.moves); m++) {
		var _move = _enemy.moves[| m];
		var _move_copy = {};
		var _move_names = variable_struct_get_names(_move);
		for (var i = 0; i < array_length(_move_names); i++) {
			variable_struct_set(_move_copy, _move_names[i], variable_struct_get(_move, _move_names[i]));
		}
		ds_list_add(_copy.moves, _move_copy);
	}
	
	return _copy;
}


/// @func enemy_set_intent(_enemy, _move)
/// @desc Sets what an enemy will do this turn, and rolls its dice now. The rolls are kept on the intent so
///       the Legible state can show the exact result in advance, and the enemy's turn uses those same rolls.
function enemy_set_intent(_enemy, _move) {
	_enemy.intent.move = _move;
	_enemy.intent.halved = false; // Quill can halve this turn's numbers (enemy_halve_intent)

	_enemy.intent.rolls = [];
	repeat (max(0, _move.dice_amount)) {
		array_push(_enemy.intent.rolls, irandom_range(1, max(1, _move.dice_value)));
	}

	// the range shown when Faded (and the name shown for moves with no numbers)
	if (_move.action_type == "DRAIN") {
		_enemy.intent.text = string(_move.dice_value); // the ink it takes, fixed: shown at once, nothing to reveal
	} else if (_move.action_type == "DEBUFF" || _move.action_type == "BUFF" || _move.action_type == "SUMMON") {
		_enemy.intent.text = ""; // just its icon (a summon has no number, F139)
	} else if (_move.action_type == "NONE" || _move.action_type == "EXIT") {
		_enemy.intent.text = _move.move_name;
	} else {
		_enemy.intent.text = string(_move.dice_amount + _move.bonus_amount) + "-" + string((_move.dice_amount * _move.dice_value) + _move.bonus_amount);
	}
}

/// @func intent_has_numbers(_move)
/// @desc Attacks, blocks and heals have numbers to reveal; buffs, debuffs, waiting and fleeing don't.
function intent_has_numbers(_move) {
	return !(_move.action_type == "DEBUFF" || _move.action_type == "BUFF" || _move.action_type == "NONE" || _move.action_type == "EXIT" || _move.action_type == "SUMMON" || _move.action_type == "DRAIN");
}

/// @func intent_exact_value(_enemy)
/// @desc What the enemy's move will come to, from the rolls made when the intent was set, plus its bonus and
///       any of its own buffs that change rolls (Might, Balance). Shown when Legible.
function intent_exact_value(_enemy) {
var _move = _enemy.intent.move;
	var _type = string_split(_move.action_type, "/")[0];
	if (_type == "MIMIC") _type = oCombat.player_last_action_type;

	var _total = 0;
	for (var i = 0; i < array_length(_enemy.intent.rolls); i++) {
		var _ctx = { _d_amount: _enemy.intent.rolls[i], action_type: _type, owner: _enemy, target: _enemy };
		trigger_debuff_list(_enemy.debuffs, "on_roll_die", _ctx); // on_roll_die only adjusts the roll, it never counts buffs down
		_total += _ctx._d_amount;
	}
	_total += _move.bonus_amount;
	if (intent_is_halved(_enemy)) _total = floor(_total / 2);
	return _total;
}

/// @func intent_is_halved(_enemy)
function intent_is_halved(_enemy) {
	return variable_struct_exists(_enemy.intent, "halved") && _enemy.intent.halved;
}

/// @func intent_range_text(_enemy)
/// @desc The range shown when Faded ("4-9"), halved if the Quill halved it.
function intent_range_text(_enemy) {
	var _move = _enemy.intent.move;
	var _lo = _move.dice_amount + _move.bonus_amount;
	var _hi = (_move.dice_amount * _move.dice_value) + _move.bonus_amount;
	if (intent_is_halved(_enemy)) { _lo = floor(_lo / 2); _hi = floor(_hi / 2); }
	return string(_lo) + "-" + string(_hi);
}

/// @func intent_hover_text(_enemy, _intel_level)
/// @desc The plain description shown when hovering an enemy: what it will do and how much ("Attacks you for 4-9").
function intent_hover_text(_enemy, _intel_level) {
	var _move = _enemy.intent.move;
	var _number = intent_number_text(_enemy, _intel_level);
	var _parts = string_split(_move.action_type, "/");
	var _text = "";
	for (var i = 0; i < array_length(_parts); i++) {
		var _type = _parts[i];
		if (_type == "MIMIC") _type = oCombat.player_last_action_type;
		var _line = "";
		switch (_type) {
			case "ATK": _line = "Attacks you for " + intent_spoken(_number); break;
			case "BLK": _line = "Blocks " + intent_spoken(_number); break;
			case "HEAL": _line = "Heals " + intent_spoken(_number); break;
			case "INTEL": _line = "Gains ink"; break;
			case "DRAIN": _line = "Drains " + string(_move.dice_value) + " of your ink"; break;
			case "SUMMON": _line = "Summons " + ((variable_struct_exists(_move, "summon") && is_string(_move.summon)) ? _move.summon : "help"); break;
			case "DEBUFF": case "BUFF": _line = intent_status_text(_move); break;
			default: _line = "";
		}
		if (_line != "") _text += ((_text == "") ? "" : ", then ") + _line;
	}
	if (_text == "") _text = "Does something unusual";
	if (string_char_at(_text, string_length(_text)) != ".") _text += ".";
	if (intent_is_halved(_enemy)) _text += " Halved by your quill.";
	if (intent_has_numbers(_move) && _intel_level < INTEL_LEGIBLE) _text += " Spend " + string(combat_reveal_cost()) + " ink to reveal the exact amount.";
	return _text;
}

/// @func intent_status_text(_move)
/// @desc What a buff or debuff move does and to whom (F138): "Puts Mock on you for 1 turn." A debuff lands on you; a buff on
///       itself, or its allies (target "other"). What the status does is its own tooltip box.
function intent_status_text(_move) {
	if (!variable_struct_exists(_move, "debuff") || !is_struct(_move.debuff)) return "";
	var _b = _move.debuff;
	var _amount = variable_struct_exists(_move, "amount") ? _move.amount : 1;
	var _dur = variable_struct_exists(_move, "duration") ? _move.duration : 1;
	var _for = (_dur < 0) ? " for the rest of the fight" : " for " + string(_dur) + ((_dur == 1) ? " turn" : " turns");
	var _name = _b.name;
	if (_amount != 1 || _b.stackable) _name += " " + ((_amount > 0) ? "+" : "") + string(_amount); // "Might +1", "Might -2"
	var _who;
	if (_move.action_type == "DEBUFF") _who = "Puts " + _name + " on you";
	else if (variable_struct_exists(_move, "include_self") && _move.include_self) _who = "Gives an ally, or itself, " + _name;
	else if (variable_struct_exists(_move, "target") && _move.target == "other") _who = "Gives its allies " + _name;
	else _who = "Gives itself " + _name;
	// the status itself is explained in its own box under the tooltip (it's in global.status_glossary), not in this line (Jared, 2026-11-28)
	return _who + _for + ".";
}

/// @func intent_number_text(_enemy, _intel_level)
/// @desc The number shown beside an enemy's intent: the range when Faded, the exact result from Legible, "?" when Blotted.
function intent_number_text(_enemy, _intel_level) {
	if (intel_is_blotted()) return "?";
	if (!intent_has_numbers(_enemy.intent.move)) return _enemy.intent.text;
	var _dice_mode = !variable_global_exists("enemy_numbers_index") || global.enemy_numbers_index == 0;
	// revealed: each hit and its value ("7 + 4"), buffs in; a halved intent shows its total
	if (_intel_level >= INTEL_LEGIBLE) return (_dice_mode && !intent_is_halved(_enemy)) ? intent_hits_text(_enemy) : string(intent_exact_value(_enemy));
	return _dice_mode ? intent_dice_text(_enemy) : intent_range_text(_enemy);
}

/// @func intent_dice_text(_enemy)
/// @desc The unrevealed number as dice, "2d6+2" (Settings > Gameplay > Enemy numbers: Dice; Range shows "4-14"). A halved
///       intent keeps the range, which can show the halving.
function intent_dice_text(_enemy) {
	var _move = _enemy.intent.move;
	if (intent_is_halved(_enemy) || _move.dice_amount <= 0) return intent_range_text(_enemy);
	var _b = _move.bonus_amount;
	return string(_move.dice_amount) + "d" + string(_move.dice_value) + ((_b > 0) ? "+" + string(_b) : ((_b < 0) ? string(_b) : ""));
}

/// @func intent_hits_text(_enemy)
/// @desc The revealed number as its hits, one per die, each with the enemy's own buffs (Might, Balance) in and the move's
///       bonus on the first: "7 + 4". One die is just its value.
function intent_hits_text(_enemy) {
	var _move = _enemy.intent.move;
	var _type = string_split(_move.action_type, "/")[0];
	if (_type == "MIMIC") _type = oCombat.player_last_action_type;
	// each hit's value, equal ones in a row grouped: "6x4,3" is four 6s then a 3 (drawn by draw_intent_text, F388)
	var _vals = [];
	for (var i = 0; i < array_length(_enemy.intent.rolls); i++) {
		var _ctx = { _d_amount: _enemy.intent.rolls[i], action_type: _type, owner: _enemy, target: _enemy };
		trigger_debuff_list(_enemy.debuffs, "on_roll_die", _ctx);
		array_push(_vals, _ctx._d_amount + ((i == 0) ? _move.bonus_amount : 0));
	}
	if (array_length(_vals) == 0) return string(intent_exact_value(_enemy));
	var _text = "", _i = 0;
	while (_i < array_length(_vals)) {
		var _run = 1;
		while (_i + _run < array_length(_vals) && _vals[_i + _run] == _vals[_i]) _run++;
		_text += ((_text == "") ? "" : ",") + string(_vals[_i]) + ((_run > 1) ? "x" + string(_run) : "");
		_i += _run;
	}
	return _text;
}

/// @func intent_spoken(_t)
/// @desc A hit list for a sentence (Jared, 2026-12-03): "11,3" reads "11, then 3", "6x3,4" reads "6 three times, then 4".
function intent_spoken(_t) {
	if (!intent_text_is_hits(_t)) return _t;
	var _words = ["", "", "twice", "three times", "four times", "five times", "six times"];
	var _parts = string_split(_t, ","), _out = "";
	for (var p = 0; p < array_length(_parts); p++) {
		var _xs = string_split(_parts[p], "x");
		var _n = (array_length(_xs) > 1) ? real(_xs[1]) : 1;
		_out += ((p > 0) ? ", then " : "") + _xs[0] + ((_n > 1) ? " " + ((_n < array_length(_words)) ? _words[_n] : string(_n) + " times") : "");
	}
	return _out;
}

/// @func intent_text_is_hits(_t)
/// @desc Whether a number text is a hit list ("1,1", "6x4,3"): only digits, "x" and ",", with at least one of the last two.
function intent_text_is_hits(_t) {
	if (!is_string(_t) || _t == "") return false;
	var _has = false;
	for (var i = 1; i <= string_length(_t); i++) {
		var _c = string_char_at(_t, i);
		if (_c == "x" || _c == ",") _has = true;
		else if (string_digits(_c) == "") return false;
	}
	return _has;
}

/// @func intent_text_width(_t)
/// @desc How wide an intent's number draws in the current font at scale 1 (a hit list is laid out by draw_intent_text).
function intent_text_width(_t) {
	if (!intent_text_is_hits(_t)) return string_width(_t);
	var _w = 0, _parts = string_split(_t, ",");
	for (var p = 0; p < array_length(_parts); p++) {
		var _xs = string_split(_parts[p], "x");
		_w += string_width(_xs[0]);
		if (array_length(_xs) > 1) _w += string_width("x" + _xs[1]) * 0.62 + 2;
		if (p < array_length(_parts) - 1) _w += string_width(",") + 5;
	}
	return _w;
}

/// @func draw_intent_text(_t, _x, _y, _scale, _col, _outline_col, _outline_w, _alpha)
/// @desc Draws an intent's number at _x (left aligned, the caller's valign). A hit list is drawn like Slay the Spire's: the
///       values close together after a comma, a repeat as a smaller "x4" ("6x4, 3"). Anything else is drawn as text.
function draw_intent_text(_t, _x, _y, _scale, _col, _outline_col, _outline_w, _alpha) {
	if (!intent_text_is_hits(_t)) { draw_outline_text(_t, _outline_col, _col, _outline_w, _x, _y, _scale, _alpha); return; }
	var _cx = _x, _parts = string_split(_t, ",");
	for (var p = 0; p < array_length(_parts); p++) {
		var _xs = string_split(_parts[p], "x");
		draw_outline_text(_xs[0], _outline_col, _col, _outline_w, _cx, _y, _scale, _alpha);
		_cx += string_width(_xs[0]) * _scale;
		if (array_length(_xs) > 1) {
			var _ks = _scale * 0.62;
			draw_outline_text("x" + _xs[1], _outline_col, _col, _outline_w, _cx + 2 * _scale, _y + string_height("M") * _scale * 0.12, _ks, _alpha);
			_cx += (string_width("x" + _xs[1]) * 0.62 + 2) * _scale;
		}
		if (p < array_length(_parts) - 1) {
			draw_outline_text(",", _outline_col, _col, _outline_w, _cx, _y, _scale, _alpha);
			_cx += (string_width(",") + 5) * _scale;
		}
	}
}



// =====================================================================
// PICKING AND REWRITING MOVES
// =====================================================================

/// @func enemy_pick_move_index(_enemy)
/// @desc Choose the index of an enemy's move this turn by its move_order (read only: it doesn't change the enemy).
function enemy_pick_move_index(_enemy) {
	var _data = _enemy.data;
	var _index = 0;

	if (_data.move_order == "true_random") {
		_index = irandom(ds_list_size(_data.moves) - 1);
	} else if (_data.move_order == "ordered") {
		// the move after the current one (reading only: planning a turn ahead must not move the enemy along)
		// moves with a use_trigger are skipped (the trigger loop in oCombat Step plays them); bounded so an all-trigger table can't spin
		var _n = ds_list_size(_data.moves);
		_index = _enemy.move_number;
		repeat (_n) {
			_index = (_index + 1) mod _n;
			if (!variable_struct_exists(_data.moves[| _index], "use_trigger")) break;
		}
	} else if (_data.move_order == "weighted") {
		var num_moves = ds_list_size(_data.moves);

		var weighted = [];
		array_resize(weighted, num_moves);

		for (var i = 0; i < num_moves; i++) {
		    weighted[i] = {
		        value: i,
		        weight: _data.moves[| i].weight  // or 1 if no weight
		    };
		}

		_index = choose_weighting_list(weighted);

	} else if (_data.move_order == "pseudo_random") {
		// look through three latest moves, don't allow for 4 in a row, and weight odds to something else after every move
		var latest_moves = [];
		var move_index_avoid = -1;
		var move_index_completely_avoid = -1;
		var move_index = irandom(ds_list_size(_data.moves) - 1);
		
		// Add last 3 moves name to array; NEED TO FIX SO THAT IT FLEXES TO LIST SIZE
		var num_previous_moves = ds_list_size(_enemy.move_history);
		for (var m = num_previous_moves; m > max(0, num_previous_moves - 3); m--) {
			var move = _enemy.move_history[| m - 1];
		
			array_push(latest_moves, move);
		}
	
		if (array_length(latest_moves) > 0) {
			// only counts once we have three moves of history and every one of them matches
			var all_same = (array_length(latest_moves) == 3);
		
			for (var o = 0; o < array_length(latest_moves); o++) {
				if (latest_moves[o] != latest_moves[0]) {
					all_same = false;
				}
			}
			// If all three moves are the same
			if (all_same) {
				for (var i = 0; i < ds_list_size(_data.moves); i++) {
					if (latest_moves[0].move_name == _data.moves[| i].move_name) move_index_completely_avoid = i;
				}
			} else {
				// just avoid the last move
				for (var i = 0; i < ds_list_size(_data.moves); i++) {
					if (latest_moves[0].move_name == _data.moves[| i].move_name) {
						move_index_avoid = i;
					}
				}
			}
	
			// If we are avoiding a move
			if (move_index_completely_avoid != -1) {
				// Randomise until we don't get that index
				var rand_index;
				
				do {
					rand_index = irandom(ds_list_size(_data.moves) - 1);
				} until (rand_index != move_index_completely_avoid);
				
				move_index = rand_index;
			// otherwise
			} else if (move_index_avoid != -1) {
				// randomise twice and if the first one is our index, take the second regardless
				var rand_1 = irandom(ds_list_size(_data.moves) - 1);
				var rand_2 = irandom(ds_list_size(_data.moves) - 1);
		
				if (rand_1 == move_index_avoid) {
					move_index = rand_2;
				} else {
					move_index = rand_1;
				}
			}
		}
	
		_index = move_index;
	}

	return _index;
}

/// @func enemy_can_rewrite_intent(_enemy)
/// @desc Quill (top intel state): can this enemy's intent be rewritten? Forced moves (triggers, Stunned) can't, and
///       nor can an enemy with only one move to choose from.
function enemy_can_rewrite_intent(_enemy) {
	if (variable_struct_exists(_enemy.intent.move, "use_trigger")) return false;
	return array_length(enemy_rewrite_options(_enemy)) > 0;
}

/// @func enemy_can_halve_intent(_enemy)
/// @desc Quill: an attack, block or heal can be halved (forced moves too), once.
function enemy_can_halve_intent(_enemy) {
	return intent_has_numbers(_enemy.intent.move) && !intent_is_halved(_enemy);
}

/// @func enemy_can_quill(_enemy)
/// @desc Is there anything the Quill can do to this intent: reroll it or halve it?
function enemy_can_quill(_enemy) {
	return enemy_can_rewrite_intent(_enemy) || enemy_can_halve_intent(_enemy);
}

/// @func enemy_halve_intent(_enemy)
/// @desc Quill: this turn's attack, block or heal comes out at half (rounded down). process_action applies it.
function enemy_halve_intent(_enemy) {
	if (!enemy_can_halve_intent(_enemy)) return false;
	_enemy.intent.halved = true;
	return true;
}

/// @func enemy_rewrite_options(_enemy)
/// @desc The moves a rewritten intent can become: the enemy's own untriggered moves, other than the current one.
function enemy_rewrite_options(_enemy) {
	var _options = [];
	var _moves = _enemy.data.moves;
	for (var i = 0; i < ds_list_size(_moves); i++) {
		var _move = _moves[| i];
		if (_move == _enemy.intent.move || _move.move_name == _enemy.intent.move.move_name) continue;
		if (variable_struct_exists(_move, "use_trigger")) continue;
		array_push(_options, i);
	}
	return _options;
}

/// @func enemy_rewrite_intent(_enemy)
/// @desc Quill (top intel state): the enemy chooses again, a different move, rolled fresh..
function enemy_rewrite_intent(_enemy) {
	combat_seed_next();
	var _options = enemy_rewrite_options(_enemy);
	if (array_length(_options) == 0) return false;
	var _index = _options[irandom(array_length(_options) - 1)];
	_enemy.move_number = _index;
	enemy_set_intent(_enemy, _enemy.data.moves[| _index]);
	return true;
}

// intel_level is what you can see of enemy intents: a range, or exact numbers once you've spent insight on it
#macro INTEL_FADED 0
#macro INTEL_LEGIBLE 1
// what insight buys during your turn (combat_buy)
#macro INSIGHT_COST_REVEAL 1 // see exact enemy intents this turn: always 1 (Jared, 2026-11-24; it was 2 against a lone enemy)
#macro INSIGHT_COST_REROLL ink_cost_reroll() // a reroll: 3, 2 with Sharpened Quill (F242)
#macro INSIGHT_COST_REDRAW ink_cost_reroll() // a redraw: the same
#macro INSIGHT_COST_PLAY 4   // one more play
#macro INSIGHT_COST_QUILL ink_cost_rewrite()  // rewrite an intent: 6, 4 with Captain's Logbook (F242)
#macro INSIGHT_MAX intel_max()        // the most you can hold (the gauge)
#macro INK_MAX_BASE 12

/// @func intel_max()
/// @desc The most ink you can hold: 12, 20 with Captain's Logbook, plus this fight's Inkpot dice (oCombat.ink_max_bonus).
function intel_max() {
	var _m = runmanager_has_keepsake_id("captains_logbook") ? 20 : INK_MAX_BASE;
	if (instance_exists(oCombat) && variable_instance_exists(oCombat, "ink_max_bonus")) _m += oCombat.ink_max_bonus;
	return _m;
}

/// @func ink_cost_reroll()
/// @desc What a reroll or a redraw costs: 3 ink, 2 with Sharpened Quill.
function ink_cost_reroll() {
	return runmanager_has_keepsake_id("sharpened_quill") ? 2 : 3;
}

/// @func ink_cost_rewrite()
/// @desc What rewriting an intent costs: 6 ink, 4 with Captain's Logbook.
function ink_cost_rewrite() {
	return runmanager_has_keepsake_id("captains_logbook") ? 4 : 6;
}

/// @func intel_level_for(_intel)
/// @desc The intel state (the INTEL_ macros: Faded, Legible, Inked, Underlined, Quill) this much intel reaches. Below 0 is still 0, but Blotted (intel_is_blotted).
function intel_level_for(_intel) {
	var _level = 0;
	for (var i = 0; i < ds_list_size(global.player_intel_data); i++) {
		if (_intel >= global.player_intel_data[| i].requirement) _level = i;
	}
	return _level;
}

/// @func intel_is_blotted()
/// @desc Below 0 intel (Overwhelm) the logbook page is smudged: enemy intents are hidden.
function intel_is_blotted() {
	return instance_exists(oCombat) && oCombat.player_intel < 0;
}

/// @func intel_state(_level)
/// @desc The state to show (name, description, eye frame): Blotted below 0 intel, otherwise this level's.
function intel_state(_level) {
	return intel_is_blotted() ? global.intel_blotted : global.player_intel_data[| _level];
}

/// @func enemy_move_point(_move)
/// @desc Where in your queue this move happens (the timeline, F193): after your slot N. A move's timing says "first"
///       (after slot 1), "last" (after your last slot: ENEMY_POINT_LAST), or a slot number; otherwise it's rolled,
///       after slot 1 to ENEMY_POINT_ROLL_MAX. A point past the slots you build happens at the end.
#macro ENEMY_POINT_LAST 99
#macro ENEMY_POINT_ROLL_MAX 4
#macro INK_COST_MOVE 3 // moving an enemy's marker on the timeline (Jared, 2026-11-24: it was 4)
function enemy_move_point(_move) {
	if (variable_struct_exists(_move, "timing")) {
		if (is_string(_move.timing) && _move.timing == "first") return 1;
		if (is_string(_move.timing) && _move.timing == "last") return ENEMY_POINT_LAST;
		if (is_real(_move.timing)) return _move.timing;
	}
	return irandom_range(1, ENEMY_POINT_ROLL_MAX);
}

/// @func enemy_point_text(_enemy)
/// @desc "After your slot 2" / "After your last slot".
function enemy_point_text(_enemy) {
	var _p = variable_struct_exists(_enemy.intent, "after_slot") ? _enemy.intent.after_slot : ENEMY_POINT_LAST;
	if (_p >= ENEMY_POINT_LAST) return "After your last slot.";
	return "After your slot " + string(_p) + ".";
}
