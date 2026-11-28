// Act 3 regular enemies, second half, v0.4 (rules prefixed a3b_).
// Each regular has one clear rule as its passive. Rules are buff templates on the enemy (docs/context/combat.md "Enemy rules").
// Two things to remember when writing an effect here:
//  - on_enemy_turn_start fires for EVERY enemy's buffs each time any enemy acts (ctx.stunned_enemy is the one acting), so a rule
//    that means "on my own turn" compares ctx.stunned_enemy with ctx.owner (a3b_own_turn).
//  - on_enemy_take_damage fires before the damage is subtracted, so a rule that needs the result stores it and acts on a later event.

/// @func a3b_own_turn(_ctx)
/// @desc True when the enemy whose buff this is is the one acting (on_enemy_turn_start).
function a3b_own_turn(_ctx) {
	return is_struct(_ctx.owner) && variable_struct_exists(_ctx, "stunned_enemy") && _ctx.stunned_enemy == _ctx.owner;
}

/// @func a3b_spines_grow(_enemy, _add)
/// @desc Anchor Golem: give an enemy Spines (its own kind, a3b_buff_spines) or add to the ones it has. Capped at 6.
function a3b_spines_grow(_enemy, _add) {
	var _inst = enemy_buff_find(_enemy, "a3b_spines");
	if (_inst == undefined) {
		apply_buff(_enemy, oRunManager.a3b_buff_spines, 1, _add, false, { source: _enemy, index: -1 }, true);
	} else {
		_inst.amount = min(6, _inst.amount + _add);
	}
}

function define_act_three_b_rules() {
	// Storm Petrel: a flock. The last one left is the angriest.
	a3b_passive_flock = {
		_id: "a3b_flock",
		name: "Flock",
		duration: 1,
		amount: 0,
		desc: "Gains 2 Might when it is the last one left.",
		icon_index: 2,
		debuff: false,
		color: make_colour_rgb(150, 170, 200),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner)) return;
					var _st = _ctx.debuff.state;
					var _n = enemy_living_count();
					// it must have seen company first, so a lone petrel isn't angry from the start
					if (_n >= 2) _st.seen = true;
					if (_n == 1 && variable_struct_exists(_st, "seen") && !variable_struct_exists(_st, "done")) {
						_st.done = true;
						enemy_give_might(_ctx.owner, 2);
						float_text(_ctx.owner.pos_x, _ctx.owner.pos_y - 160, "Alone", c_white);
					}
				}
			}
		]
	};

	// Lava Crab: the first hit each turn is met with a hard shell
	a3b_passive_clam = {
		_id: "a3b_clam",
		name: "Clam",
		duration: 1,
		amount: 0,
		desc: "Gains 6 Block the first time it is hit each turn.",
		icon_index: 14,
		debuff: false,
		color: make_colour_rgb(230, 90, 40),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					_ctx.debuff.state.used = false;
				}
			},
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner)) return;
					var _st = _ctx.debuff.state;
					if (variable_struct_exists(_st, "used") && _st.used) return;
					_st.used = true;
					_ctx.owner.block_amount += 6;
					float_text(_ctx.owner.pos_x, _ctx.owner.pos_y - 160, "+6 Block", c_white);
				}
			}
		]
	};

	// Magma Imp: a clock. It only gets worse.
	a3b_passive_stoke = {
		_id: "a3b_stoke",
		name: "Stoke",
		duration: 1,
		amount: 0,
		desc: "Gains 1 Might every turn.",
		icon_index: 3,
		debuff: false,
		color: make_colour_rgb(255, 110, 30),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (is_struct(_ctx.owner)) enemy_give_might(_ctx.owner, 1);
				}
			}
		]
	};

	// Spines for the Anchor Golem: its own kind, so the amount can grow. It hits back for `amount`.
	// An effect buff never stacks through apply_buff, so a3b_spines_grow adds to the instance by hand.
	a3b_buff_spines = {
		_id: "a3b_spines",
		name: "Barnacle Spines",
		duration: 1,
		amount: 1,
		desc: "Deals damage back when hit.",
		icon_index: 7,
		debuff: false,
		color: make_colour_rgb(120, 140, 110),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		show_amount: true,
		amount_label: "damage back",
		effects: [
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					if (_ctx.debuff.amount <= 0) return;
					// the same pattern as Spines (scDebuffs): through process_action so block counts and the hit shows
					var _owner = _ctx.owner;
					var _back = _ctx.debuff.amount;
					with (oCombat) {
						process_action("player", 0, _back, 0, _owner, -1, "ATK");
					}
				}
			}
		]
	};

	// Anchor Golem: keeps its block, and grows spines on each of its turns
	a3b_passive_golem = {
		_id: "a3b_golem",
		name: "Anchor Hull",
		duration: 1,
		amount: 0,
		desc: "Keeps its block between turns. Gains 1 Barnacle Spines each turn.",
		icon_index: 8,
		debuff: false,
		color: make_colour_rgb(90, 120, 130),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_enemy_turn_end",
				modify: function(_ctx) {
					if (is_struct(_ctx.owner)) _ctx.owner.keep_block_between_turns = true;
				}
			},
			{
				// spines are there from the first turn, at 1
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner)) return;
					_ctx.owner.keep_block_between_turns = true; // from turn 1, so a starting block survives its first action
					if (enemy_buff_find(_ctx.owner, "a3b_spines") == undefined) a3b_spines_grow(_ctx.owner, 1);
				}
			},
			{
				trigger: "on_enemy_turn_start",
				modify: function(_ctx) {
					if (!a3b_own_turn(_ctx)) return;
					a3b_spines_grow(_ctx.owner, 1);
				}
			}
		]
	};

	// Reaper's Crow: feeds on what you do to it. Damage lands after the event fires, so the heal is stored and paid on its turn.
	a3b_passive_carrion = {
		_id: "a3b_carrion",
		name: "Carrion",
		duration: 1,
		amount: 0,
		desc: "Heals 2 each time it loses health, on its turn.",
		icon_index: 6,
		debuff: false,
		color: make_colour_rgb(150, 60, 120),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		show_amount: true,
		amount_label: "to heal",
		effects: [
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					if (_ctx.amount <= 0) return;
					_ctx.debuff.amount = min(8, _ctx.debuff.amount + 2);
				}
			},
			{
				trigger: "on_enemy_turn_start",
				modify: function(_ctx) {
					if (!a3b_own_turn(_ctx)) return;
					var _o = _ctx.owner;
					if (_ctx.debuff.amount <= 0 || _o.hp <= 0) return;
					var _heal = min(_ctx.debuff.amount, _o.max_hp - _o.hp);
					_ctx.debuff.amount = 0;
					if (_heal <= 0) return;
					_o.hp += _heal;
					float_text(_o.pos_x, _o.pos_y - 160, "+" + string(_heal), c_white);
				}
			}
		]
	};

	// Shipwreck Ghoul: at half health it comes apart. The split waits for its own turn (safe: damage is applied after the hit event).
	a3b_passive_split = {
		_id: "a3b_split",
		name: "Wreckage",
		duration: 1,
		amount: 0,
		desc: "Splits in two at half health.",
		icon_index: 9,
		debuff: false,
		color: make_colour_rgb(100, 150, 140),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner)) return;
					var _st = _ctx.debuff.state;
					if (variable_struct_exists(_st, "armed")) return;
					var _left = _ctx.owner.hp - _ctx.amount;
					if (_left > 0 && _left <= _ctx.owner.max_hp / 2) _st.armed = true;
				}
			},
			{
				trigger: "on_enemy_turn_start",
				modify: function(_ctx) {
					if (!a3b_own_turn(_ctx)) return;
					var _st = _ctx.debuff.state;
					if (!variable_struct_exists(_st, "armed") || variable_struct_exists(_st, "done")) return;
					var _o = _ctx.owner;
					if (_o.hp < 2 || _o.dead) return;
					_st.done = true;
					var _half = floor(_o.hp / 2);
					if (enemy_summon("Ghoul Shard", 1) <= 0) return; // no room on screen: it stays whole
					var _shard = oCombat.room_enemies[| ds_list_size(oCombat.room_enemies) - 1];
					_shard.max_hp = _half;
					_shard.data.max_hp = _half;
					_shard.hp = _half;
					_shard.hp_display = _half;
					_o.hp -= _half;
					float_text(_o.pos_x, _o.pos_y - 160, "Splits", c_white);
					screen_shake(5);
				}
			}
		]
	};

	array_push(global.status_glossary, a3b_passive_flock, a3b_passive_clam, a3b_passive_stoke, a3b_buff_spines, a3b_passive_carrion, a3b_passive_split);
}

function define_act_three_b_enemies() {
	// Storm Petrel: a flock of four, tiny hits. The last one standing gets Might.
	var petrel_moves = [
		{ dice_amount: 1, dice_value: 3, action_type: "ATK", bonus_amount: 1, move_name: "Peck", timing: "first" },
		{ dice_amount: 1, dice_value: 4, action_type: "ATK", bonus_amount: 2, move_name: "Dive" },
		{ dice_amount: 1, dice_value: 3, action_type: "BLK", bonus_amount: 1, move_name: "Wheel" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Storm Petrel", 2, 0.5, 24, 7, 0, petrel_moves, "pseudo_random", false, a3b_passive_flock), make_colour_rgb(120, 140, 190), 0.8, 3));

	// Lava Crab: shells up on the first hit, rots your dice
	var lava_crab_moves = [
		{ dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 3, move_name: "Pincer" },
		{ dice_amount: 1, dice_value: 4, action_type: "BLK", bonus_amount: 3, move_name: "Harden" },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Scald", timing: "last", debuff: debuff_rot, amount: 1, duration: 1, weight: 30 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Lava Crab", 3, 1, 60, 20, 0, lava_crab_moves, "pseudo_random", false, a3b_passive_clam), make_colour_rgb(255, 100, 50), 1.1, 3));

	// Magma Imp: +1 Might every turn, burns with Rot
	var imp_moves = [
		{ dice_amount: 1, dice_value: 6, action_type: "ATK", bonus_amount: 2, move_name: "Scorch" },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Singe", timing: "last", debuff: debuff_rot, amount: 1, duration: 1, weight: 30 },
		{ dice_amount: 2, dice_value: 3, action_type: "ATK", bonus_amount: 1, move_name: "Flare", timing: "last" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Magma Imp", 7, 0.8, 36, 18, 0, imp_moves, "pseudo_random", false, a3b_passive_stoke), make_colour_rgb(255, 70, 20), 0.85, 3));

	// Marine: the Pirate King's soldier. Heavy hits, and Balance makes its Block heavy too.
	var marine_moves = [
		{ dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 6, move_name: "Rifle Butt", timing: "last", weight: 55 },
		{ dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 3, move_name: "Shield Wall", weight: 45 },
		{ dice_amount: 1, dice_value: 1, action_type: "BUFF", bonus_amount: 0, move_name: "Stand Firm", timing: "first", debuff: buff_balance, amount: 2, duration: -1, weight: 0, use_trigger: "FIRST" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Marine", 1, 1, 44, 22, 0, marine_moves, "weighted"), make_colour_rgb(110, 130, 190), 1.1, 3));

	// Cannon Crew: two gunners on a three turn count, one turn apart. Powder Boy fires on turns 2, 5, 8 and the Cannoneer on 3, 6, 9,
	// so a volley lands two turns in a row and then there is a quiet one.
	// "ordered" moves cycle from the first, and neither can be started part way, so Powder Boy's cycle is the Cannoneer's turned round.
	var cannoneer_moves = [
		{ dice_amount: 0, dice_value: 0, action_type: "NONE", bonus_amount: 0, move_name: "Load" },
		{ dice_amount: 0, dice_value: 0, action_type: "NONE", bonus_amount: 0, move_name: "Load" },
		{ dice_amount: 3, dice_value: 6, action_type: "ATK", bonus_amount: 6, move_name: "Volley", timing: "last" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Cannoneer", 5, 1, 30, 18, 0, cannoneer_moves, "ordered"), make_colour_rgb(150, 110, 80), 1.0, 3));
	var powder_moves = [
		{ dice_amount: 0, dice_value: 0, action_type: "NONE", bonus_amount: 0, move_name: "Load" },
		{ dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 4, move_name: "Volley", timing: "last" },
		{ dice_amount: 0, dice_value: 0, action_type: "NONE", bonus_amount: 0, move_name: "Reload" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Powder Boy", 0, 0.8, 26, 14, 0, powder_moves, "ordered"), make_colour_rgb(190, 150, 110), 0.85, 3));

	// Kraken Tentacle: a pack of three. Each Coil binds a slot; a second Bind just refreshes the first.
	var tentacle_moves = [
		{ dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 4, move_name: "Lash" },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Coil", timing: "last", debuff: debuff_bind, amount: 1, duration: 1, weight: 30 },
		{ dice_amount: 1, dice_value: 6, action_type: "ATK", bonus_amount: 3, move_name: "Thrash", timing: "first" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Kraken Tentacle", 3, 0.8, 40, 16, 0, tentacle_moves, "pseudo_random"), make_colour_rgb(110, 40, 120), 0.9, 3));

	// Reaper's Crow: heals a little for every hit you land
	var crow_moves = [
		{ dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 4, move_name: "Rend" },
		{ dice_amount: 1, dice_value: 8, action_type: "ATK", bonus_amount: 2, move_name: "Carrion Dive", timing: "first" },
		{ dice_amount: 1, dice_value: 4, action_type: "BLK", bonus_amount: 3, move_name: "Wing Cover" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Reaper's Crow", 2, 0.9, 38, 18, 0, crow_moves, "pseudo_random", false, a3b_passive_carrion), make_colour_rgb(70, 40, 90), 1.0, 3));

	// Anchor Golem: keeps its block, and its spines grow each turn
	var golem_moves = [
		{ dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 5, move_name: "Drop Anchor", timing: "last" },
		{ dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 4, move_name: "Rust Over" },
		{ dice_amount: 1, dice_value: 4, action_type: "BLK/ATK", bonus_amount: 3, move_name: "Chain Sweep" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Anchor Golem", 4, 1.3, 70, 26, 0, golem_moves, "pseudo_random", false, a3b_passive_golem), make_colour_rgb(80, 110, 120), 1.3, 3));

	// Shipwreck Ghoul: splits at half health, the other half is a Ghoul Shard
	var ghoul_moves = [
		{ dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 4, move_name: "Claw" },
		{ dice_amount: 1, dice_value: 8, action_type: "ATK", bonus_amount: 3, move_name: "Lurch", timing: "first" },
		{ dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 2, move_name: "Barnacle Skin" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Shipwreck Ghoul", 1, 1.1, 64, 24, 0, ghoul_moves, "pseudo_random", false, a3b_passive_split), make_colour_rgb(70, 130, 120), 1.15, 3));

	// the half it leaves behind: summoned by name, never in an encounter
	var shard_moves = [
		{ dice_amount: 1, dice_value: 6, action_type: "ATK", bonus_amount: 3, move_name: "Gnash" },
		{ dice_amount: 1, dice_value: 4, action_type: "BLK", bonus_amount: 2, move_name: "Cower" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Ghoul Shard", 1, 0.8, 30, 5, 0, shard_moves, "pseudo_random"), make_colour_rgb(90, 160, 140), 0.8, 3));
}
