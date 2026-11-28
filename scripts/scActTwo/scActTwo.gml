// Act 2 (the Smugglers' Reach) rules and new enemies, v0.4. See docs/design/sts-enemy-analysis.md.
// Rules are buff templates (a2_ prefix) on oRunManager, given to an enemy as its passive or applied by a move.

/// @func a2_stun_safe(_e)
/// @desc Stun an enemy for the turn it is in. A stun only clears itself when the enemy then acts, so one that has already
///       acted this turn is never stunned (its "Stunned" move would stay in the pool). Returns true if it is stunned now.
function a2_stun_safe(_e) {
	if (_e.dead || _e.turn_done) return false;
	if (enemy_buff_find(_e, "stunned") != undefined) return true;
	enemy_stun(_e);
	return true;
}

/// @func a2_state_flag(_state, _name)
/// @desc A true/false flag in a buff's state struct (false if it was never set).
function a2_state_flag(_state, _name) {
	return variable_struct_exists(_state, _name) && variable_struct_get(_state, _name);
}

/// @func a2_move_landed(_ctx)
/// @desc On the player's buff list at on_enemy_turn_end: true when the enemy that just acted used a move that applies this
///       buff's template. A repeat application merges and fires no on_debuff_acquired, so carriers hook the move instead.
function a2_move_landed(_ctx) {
	if (!is_string(_ctx.owner) || !is_struct(_ctx.target) || !variable_struct_exists(_ctx.target, "intent")) return false;
	var _m = _ctx.target.intent.move;
	return variable_struct_exists(_m, "debuff") && is_struct(_m.debuff) && _m.debuff._id == _ctx.debuff.template._id;
}

/// @func a2_clam_pay(_owner, _inst)
/// @desc Clam: hand over the Block it is owed from the first hit this turn.
function a2_clam_pay(_owner, _inst) {
	if (!a2_state_flag(_inst.state, "owed")) return;
	_inst.state.owed = false;
	_owner.block_amount += 6;
	float_text(_owner.pos_x, _owner.pos_y - 160, "+6 Block", c_white);
}

/// @func a2_aloft_ground(_e, _inst)
/// @desc Aloft: the third hit brings it down. It is stunned (next turn if it already acted) and takes full damage until it
///       has acted twice more (the stunned turn, then its real one).
function a2_aloft_ground(_e, _inst) {
	_inst.state.grounded = true;
	_inst.state.wait = 2;
	float_text(_e.pos_x, _e.pos_y - 160, "Grounded", c_white);
	if (!a2_stun_safe(_e)) _inst.state.stun_next = true;
}

/// @func a2_impound_pick()
/// @desc The die the Strongbox holds: the biggest in your bag by dice_value, the second biggest if you have fewer than 8 dice.
///       Junk is never taken. Returns the die struct (still in the bag) or undefined.
function a2_impound_pick() {
	if (!ds_safe_exists(global.dice_bag, ds_type_list)) return undefined;
	var _rank = (deck_size() < 8) ? 2 : 1;
	var _picked = undefined;
	var _skip = undefined;
	repeat (_rank) {
		var _best = undefined;
		for (var i = 0; i < ds_list_size(global.dice_bag); i++) {
			var _d = global.dice_bag[| i];
			if (die_is_junk(_d) || _d == _skip) continue;
			if (_best == undefined || _d.dice_value > _best.dice_value) _best = _d;
		}
		if (_best == undefined) break; // not enough dice for a second: keep the biggest
		_picked = _best;
		_skip = _best;
	}
	return _picked;
}

/// @func a2_impound_return(_inst)
/// @desc Give the held die back to the bag and drop the Impounded debuff. If the bag can't take it, the debuff stays so the die is never lost.
function a2_impound_return(_inst) {
	var _die = variable_struct_exists(_inst.state, "die") ? _inst.state.die : undefined;
	if (_die != undefined) {
		if (!ds_safe_exists(global.dice_bag, ds_type_list)) return;
		ds_list_add(global.dice_bag, _die);
		_inst.state.die = undefined;
		float_text(global.player_x, global.player_y - 150, "Die returned", c_white);
	}
	var _at = ds_list_find_index(global.player_debuffs, _inst);
	if (_at != -1) ds_list_delete(global.player_debuffs, _at);
}

/// @func a2_impound_start(_q)
/// @desc The Quartermaster's Impound move has just resolved: hold a die for as long as the Strongbox it brought lives.
function a2_impound_start(_q) {
	var _box = undefined;
	for (var e = ds_list_size(oCombat.room_enemies) - 1; e >= 0; e--) {
		var _en = oCombat.room_enemies[| e];
		if (!_en.dead && _en.data.name == "Strongbox") { _box = _en; break; }
	}
	if (_box == undefined) return;
	_box.turn_done = true; // it was not counted in this turn's enemy turns, so it must not act as an extra one
	for (var d = 0; d < ds_list_size(global.player_debuffs); d++) {
		if (global.player_debuffs[| d].template._id == "a2_impounded") return;
	}
	var _die = a2_impound_pick();
	if (_die == undefined) return;
	var _at = ds_list_find_index(global.dice_bag, _die);
	if (_at == -1) return;
	ds_list_delete(global.dice_bag, _at);
	apply_buff("player", oRunManager.a2_debuff_impounded, 1, 0, false, { source: _box, index: -1 }, true);
	var _inst = undefined;
	for (var d = 0; d < ds_list_size(global.player_debuffs); d++) {
		if (global.player_debuffs[| d].template._id == "a2_impounded") _inst = global.player_debuffs[| d];
	}
	if (_inst == undefined) { ds_list_add(global.dice_bag, _die); return; } // never lose it
	_inst.state.die = _die;
	_inst.state.box = _box;
	float_text(global.player_x, global.player_y - 150, "Impounded: " + string(_die.name), c_white);
}

function define_act_two_rules() {
	// ------------------------------------------------ player-facing statuses
	// a move that adds junk: the debuff is only the carrier, it adds the dice each time an enemy uses the move
	a2_debuff_kelp = {
		_id: "a2_kelp",
		name: "Kelp",
		duration: 1,
		amount: 1,
		desc: "Adds 2 Seaweed to your bag.",
		icon_index: 5,
		debuff: true,
		color: make_colour_rgb(70, 150, 70),
		stackable: false,
		remove_next_turn: true,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_enemy_turn_end",
				modify: function(_ctx) {
					if (a2_move_landed(_ctx)) combat_add_junk("seaweed", 2);
				}
			}
		]
	};

	// the Strongbox holds one of your dice (state: die, box). It comes back when the box breaks, when the box is gone, or when the fight ends.
	a2_debuff_impounded = {
		_id: "a2_impounded",
		name: "Impounded",
		duration: 1,
		amount: 0,
		desc: "A die is held until the Strongbox breaks.",
		icon_index: 10,
		debuff: true,
		color: make_colour_rgb(150, 110, 50),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_enemy_death",
				modify: function(_ctx) {
					var _st = _ctx.debuff.state;
					if (variable_struct_exists(_st, "box") && _ctx.target == _st.box) a2_impound_return(_ctx.debuff);
				}
			},
			{
				// the box fled (its leader fell) or is otherwise gone
				trigger: "on_turn_start",
				modify: function(_ctx) {
					var _st = _ctx.debuff.state;
					if (!variable_struct_exists(_st, "box") || _st.box.dead) a2_impound_return(_ctx.debuff);
				}
			},
			{
				trigger: "on_combat_end",
				modify: function(_ctx) {
					a2_impound_return(_ctx.debuff);
				}
			}
		]
	};

	// ------------------------------------------------ enemy rules
	// Powder Monkey: 6 damage before it acts puts the fuse out. The count (the white number) is what is left this turn.
	a2_passive_fuse = {
		_id: "a2_fuse",
		name: "Fuse",
		duration: 1,
		amount: 6,
		desc: "Take 6 damage from it before it acts and the fuse goes out. It is stunned.",
		icon_index: 6,
		debuff: false,
		color: make_colour_rgb(240, 150, 40),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		show_amount: true,
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner)) return;
					_ctx.debuff.amount = 6;
					_ctx.debuff.state.out = false;
				}
			},
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					var _o = _ctx.owner;
					if (!is_struct(_o) || _o.intent.move.move_name != "Boom") return; // only the lit fuse can be put out
					_ctx.debuff.amount -= _ctx.amount;
					if (_ctx.debuff.amount > 0 || a2_state_flag(_ctx.debuff.state, "out")) return;
					_ctx.debuff.state.out = true;
					if (a2_stun_safe(_o)) float_text(_o.pos_x, _o.pos_y - 160, "Fuse out", c_white);
				}
			}
		]
	};

	// Albatross: half damage from each hit, and three hits bring it down. The white number is hits left.
	a2_passive_aloft = {
		_id: "a2_aloft",
		name: "Aloft",
		duration: 1,
		amount: 3,
		desc: "Takes half damage from each hit. Three hits knock it down.",
		icon_index: 12,
		debuff: false,
		color: make_colour_rgb(170, 210, 235),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		show_amount: true,
		effects: [
			{
				trigger: "before_enemy_take_damage",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner) || a2_state_flag(_ctx.debuff.state, "grounded")) return;
					if (_ctx.amount < 1) return;
					_ctx.amount = max(1, floor(_ctx.amount / 2));
					_ctx.debuff.amount = max(0, _ctx.debuff.amount - 1);
					if (_ctx.debuff.amount <= 0) a2_aloft_ground(_ctx.owner, _ctx.debuff);
				}
			},
			{
				// a knock-down that came after it had acted is stunned at the start of the next turn
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner) || !a2_state_flag(_ctx.debuff.state, "stun_next")) return;
					_ctx.debuff.state.stun_next = false;
					a2_stun_safe(_ctx.owner);
				}
			},
			{
				// it flies again when it next acts (the stunned turn does not count)
				trigger: "on_enemy_turn_start",
				modify: function(_ctx) {
					var _o = _ctx.owner;
					if (!is_struct(_o) || _ctx.stunned_enemy != _o || _o.turn_done || _o.dead) return;
					if (!a2_state_flag(_ctx.debuff.state, "grounded")) return;
					_ctx.debuff.state.wait -= 1;
					if (_ctx.debuff.state.wait <= 0) {
						_ctx.debuff.state.grounded = false;
						_ctx.debuff.amount = 3;
						float_text(_o.pos_x, _o.pos_y - 160, "Aloft", c_white);
					}
				}
			}
		]
	};

	// Reef Crab, Reef Warden: Block the first time it is hit each turn, even a hit its Block soaks up. The Block is owed from
	// that hit and paid once the hit has landed (on_enemy_take_damage), or before the next hit, or at the next turn start.
	// It also keeps its block between turns, like the Turtle Shell.
	a2_passive_clam = {
		_id: "a2_clam",
		name: "Clam",
		duration: 1,
		amount: 0,
		desc: "Gains 6 Block the first time it is hit each turn. Keeps its Block between turns.",
		icon_index: 8,
		debuff: false,
		color: make_colour_rgb(150, 160, 190),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner)) return;
					_ctx.owner.keep_block_between_turns = true; // from turn 1, so a starting block survives its first action
					a2_clam_pay(_ctx.owner, _ctx.debuff);
					_ctx.debuff.state.hit = false;
				}
			},
			{
				trigger: "before_enemy_take_damage",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner)) return;
					a2_clam_pay(_ctx.owner, _ctx.debuff); // a hit that was blocked outright pays out before the next one
					if (a2_state_flag(_ctx.debuff.state, "hit")) return;
					_ctx.debuff.state.hit = true;
					_ctx.debuff.state.owed = true;
				}
			},
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					if (is_struct(_ctx.owner)) a2_clam_pay(_ctx.owner, _ctx.debuff);
				}
			},
			{
				trigger: "on_enemy_turn_end",
				modify: function(_ctx) {
					if (is_struct(_ctx.owner)) _ctx.owner.keep_block_between_turns = true;
				}
			}
		]
	};

	// Phantom Quartermaster: its Impound move brings a Strongbox, and while the box lives it holds one of your dice.
	a2_passive_impound = {
		_id: "a2_impound",
		name: "Impound",
		duration: 1,
		amount: 0,
		desc: "Its Strongbox holds your biggest die until the box breaks.",
		icon_index: 10,
		debuff: false,
		color: make_colour_rgb(150, 110, 50),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_enemy_turn_end",
				modify: function(_ctx) {
					var _o = _ctx.owner;
					if (!is_struct(_o) || _ctx.target != _o || _o.intent.move.move_name != "Impound") return;
					a2_impound_start(_o);
				}
			}
		]
	};

	// Ink Eater, Fog Wraith: it feeds on the ink you hold. Block when it acts (it goes after its old Block is cleared).
	a2_passive_ink_sac = {
		_id: "a2_ink_sac",
		name: "Ink Sac",
		duration: 1,
		amount: 0,
		desc: "Gains 1 Block for each ink you hold when it acts.",
		icon_index: 2,
		debuff: false,
		color: make_colour_rgb(80, 60, 130),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_enemy_turn_start",
				modify: function(_ctx) {
					var _o = _ctx.owner;
					if (!is_struct(_o) || _ctx.stunned_enemy != _o || _o.turn_done || _o.dead) return;
					if (_o.intent.move.move_name == "Stunned") return;
					var _n = max(0, oCombat.player_intel);
					if (_n <= 0) return;
					_o.block_amount += _n;
					float_text(_o.pos_x, _o.pos_y - 160, "+" + string(_n) + " Block", c_white);
				}
			}
		]
	};

	// Man o' War: at half health it splits. The split is done inside the hit that crosses the line: the damage is applied
	// right after on_enemy_take_damage, so hp is set to (what it keeps + this hit) and the engine takes the hit off.
	a2_passive_split = {
		_id: "a2_split",
		name: "Split",
		duration: 1,
		amount: 0,
		desc: "Splits in two at half health.",
		icon_index: 1,
		debuff: false,
		color: make_colour_rgb(190, 120, 200),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					var _o = _ctx.owner;
					if (!is_struct(_o) || _ctx.target != _o || a2_state_flag(_ctx.debuff.state, "split")) return;
					var _left = _o.hp - _ctx.amount; // health once this hit lands
					if (_left < 2 || _left > _o.max_hp / 2) return;
					if (enemy_summon("Man o' War Half", 1) <= 0) return; // no room on screen: try again on the next hit
					_ctx.debuff.state.split = true;
					var _half = oCombat.room_enemies[| ds_list_size(oCombat.room_enemies) - 1];
					var _give = floor(_left / 2);
					var _keep = _left - _give;
					if (_half.data.name == "Man o' War Half") {
						_half.max_hp = _give;
						_half.hp = _give;
						_half.hp_display = _give;
						_half.data.max_hp = _give;
						_half.data.current_hp = _give;
						_half.turn_done = true; // it was not counted in this turn's enemy turns, so it waits for the next one
					}
					_o.max_hp = _keep;
					_o.data.max_hp = _keep;
					_o.hp = _keep + _ctx.amount;
					float_text(_o.pos_x, _o.pos_y - 160, "Splits", c_white);
				}
			}
		]
	};

	// Sea Urchin: Barbs hit back for their amount. The Bristle move stacks them: the buff is applied permanent at the start of
	// the fight at 0 and the move (which re-applies the same buff, a no-op) adds 1 when it has resolved.
	a2_buff_urchin_spines = {
		_id: "a2_barbs",
		name: "Barbs",
		duration: 1,
		amount: 0,
		desc: "Deals damage back when hit, equal to its Barbs. Bristling adds 1.",
		icon_index: 7,
		debuff: false,
		color: make_colour_rgb(120, 70, 150),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		show_amount: true,
		effects: [
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner) || _ctx.target != _ctx.owner || _ctx.debuff.amount <= 0) return;
					enemy_damage_player(_ctx.owner, _ctx.debuff.amount);
				}
			},
			{
				trigger: "on_enemy_turn_end",
				modify: function(_ctx) {
					var _o = _ctx.owner;
					if (!is_struct(_o) || _ctx.target != _o || _o.intent.move.move_name != "Bristle") return;
					_ctx.debuff.amount += 1;
				}
			}
		]
	};

	// The Drowned Admiral: each Barnacle Shot that gets past your Block puts a Seaweed in your bag.
	a2_passive_barnacle = {
		_id: "a2_barnacle",
		name: "Barnacles",
		duration: 1,
		amount: 0,
		desc: "Each Barnacle Shot that hurts you adds a Seaweed to your bag.",
		icon_index: 1,
		debuff: false,
		color: make_colour_rgb(150, 160, 120),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_player_damaged",
				modify: function(_ctx) {
					var _en = _ctx.enemy;
					if (!is_struct(_en) || _en != _ctx.owner || !variable_struct_exists(_en, "intent")) return;
					if (_en.intent.move.move_name != "Barnacle Shot") return;
					combat_add_junk("seaweed", 1);
				}
			}
		]
	};

	// Moray Matriarch: stunned the first time it falls to half health. A rule, not a move.
	a2_passive_rattled = {
		_id: "a2_rattled",
		name: "Rattled",
		duration: 1,
		amount: 0,
		desc: "Stunned the first time it falls to half health.",
		icon_index: 11,
		debuff: false,
		color: make_colour_rgb(200, 90, 90),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					var _o = _ctx.owner;
					if (!is_struct(_o) || _ctx.target != _o || a2_state_flag(_ctx.debuff.state, "done")) return;
					var _left = _o.hp - _ctx.amount;
					if (_left <= 0 || _left > _o.max_hp / 2) return;
					_ctx.debuff.state.done = true;
					float_text(_o.pos_x, _o.pos_y - 160, "Rattled", c_white);
					if (!a2_stun_safe(_o)) _ctx.debuff.state.stun_next = true; // it already acted: stunned as next turn starts
				}
			},
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner) || !a2_state_flag(_ctx.debuff.state, "stun_next")) return;
					_ctx.debuff.state.stun_next = false;
					a2_stun_safe(_ctx.owner);
				}
			}
		]
	};

	// explained wherever their names are written
	array_push(global.status_glossary, a2_debuff_kelp, a2_debuff_impounded, a2_buff_urchin_spines);
}

function define_act_two_enemies() {
	// New Act 2 regulars. Art is the shared sEnemies frames with a colour wash (enemy_look); numbers are hard-coded.

	// Kelp Snare puts 2 Seaweed in your bag. Pairs well with anything that makes a bag feel small.
	var kelp_tangler_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Kelp Snare", timing: "first", debuff: a2_debuff_kelp, amount: 1, duration: 1, weight: 40 },
	    { dice_amount: 1, dice_value: 6, action_type: "ATK", bonus_amount: 4, move_name: "Slap", weight: 60 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Kelp Tangler", 2, 1, 42, 16, 0, kelp_tangler_moves, "weighted"), make_colour_rgb(110, 190, 110), 1.05, 2));

	// Half damage from each hit, until three hits bring it down. Usually a pair.
	var albatross_moves = [
	    { dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 3, move_name: "Dive", timing: "last", weight: 60 },
	    { dice_amount: 1, dice_value: 4, action_type: "BLK", bonus_amount: 4, move_name: "Ride the Wind", weight: 40 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Albatross", 7, 0.9, 48, 17, 0, albatross_moves, "weighted", false, a2_passive_aloft), make_colour_rgb(210, 225, 245), 1.1, 2));

	// Eats your ink: Block for every ink you hold when it acts.
	var ink_eater_moves = [
	    { dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 4, move_name: "Tentacle Whip", weight: 55 },
	    { dice_amount: 2, dice_value: 3, action_type: "BLK", bonus_amount: 3, move_name: "Draw In", weight: 45 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Ink Eater", 5, 1, 42, 17, 0, ink_eater_moves, "weighted", false, a2_passive_ink_sac), make_colour_rgb(120, 90, 190), 1.0, 2));

	// Splits in two at half health, each half keeping half of what is left.
	var man_o_war_moves = [
	    { dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 4, move_name: "Stinging Tentacles", weight: 60 },
	    { dice_amount: 2, dice_value: 3, action_type: "BLK", bonus_amount: 4, move_name: "Bell Pulse", weight: 40 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Man o' War", 6, 1, 66, 19, 0, man_o_war_moves, "weighted", false, a2_passive_split), make_colour_rgb(150, 190, 255), 1.15, 2));
	// what a Man o' War leaves behind (not in encounters): its HP is set when it splits
	var man_o_war_half_moves = [
	    { dice_amount: 1, dice_value: 6, action_type: "ATK", bonus_amount: 3, move_name: "Sting", weight: 60 },
	    { dice_amount: 1, dice_value: 4, action_type: "BLK", bonus_amount: 3, move_name: "Drift", weight: 40 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Man o' War Half", 6, 0.8, 33, 8, 0, man_o_war_half_moves, "weighted"), make_colour_rgb(150, 190, 255), 0.8, 2));

	// Bristle stacks Barbs that hit back for their amount, then it jabs. Kill it early or leave it be.
	var urchin_moves = [
	    { dice_amount: 1, dice_value: 1, action_type: "BUFF", bonus_amount: 0, move_name: "Bristle", timing: "first", debuff: a2_buff_urchin_spines, amount: 1, duration: -1 },
	    { dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 5, move_name: "Spine Jab", timing: "last" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Sea Urchin", 3, 1, 45, 18, 0, urchin_moves, "ordered", false, a2_buff_urchin_spines), make_colour_rgb(190, 110, 190), 1.0, 2));

	// What the Phantom Quartermaster impounds your die into. It does nothing; break it to get the die back.
	var strongbox_moves = [
	    { dice_amount: 0, dice_value: 0, action_type: "NONE", bonus_amount: 0, move_name: "Locked", timing: "last" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Strongbox", 5, 0.8, 27, 5, 0, strongbox_moves, "ordered"), make_colour_rgb(190, 140, 70), 0.9, 2));

	// Act 2 elites
	// Fights beside two Albatrosses (the encounter is built in scMap). Clam on a big body, and it rallies the flock.
	var reef_warden_moves = [
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 7, move_name: "Tidal Maul", weight: 40 },
	    { dice_amount: 3, dice_value: 2, action_type: "BLK", bonus_amount: 8, move_name: "Reef Wall", weight: 30 },
	    { dice_amount: 1, dice_value: 1, action_type: "BUFF", bonus_amount: 0, move_name: "Rally the Flock", timing: "first", debuff: buff_might, target: "other", amount: 1, duration: -1, weight: 30 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Reef Warden", 3, 1.2, 100, 45, 0, reef_warden_moves, "weighted", true, a2_passive_clam), make_colour_rgb(120, 170, 190), 1.3, 2));

	// Rattled the first time it falls to half health: stunned once. Hides, lunges, binds.
	var matriarch_moves = [
	    { dice_amount: 2, dice_value: 3, action_type: "BLK", bonus_amount: 8, move_name: "Hide", timing: "first", weight: 35 },
	    { dice_amount: 3, dice_value: 4, action_type: "ATK", bonus_amount: 8, move_name: "Lunge", timing: "last", weight: 40 },
	    { dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Coil Bind", timing: "last", debuff: debuff_bind, amount: 1, duration: 1, weight: 25 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Moray Matriarch", 4, 1.2, 95, 45, 0, matriarch_moves, "weighted", true, a2_passive_rattled), make_colour_rgb(110, 200, 150), 1.3, 2));
}
