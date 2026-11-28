// Act 3 elites and the Pirate King, and their rules, v0.4. Every rule variable here starts a3c_.
// Rule templates are instance variables of oRunManager (see define_enemy_rules), so effect functions reach them as oRunManager.a3c_x.

// ---------------------------------------------------------------- helpers

/// @func a3c_player_buff_find(_id)
/// @desc The instance of a buff on the player by template id, or undefined.
function a3c_player_buff_find(_id) {
	if (!ds_safe_exists(global.player_debuffs, ds_type_list)) return undefined;
	for (var i = 0; i < ds_list_size(global.player_debuffs); i++) {
		if (global.player_debuffs[| i].template._id == _id) return global.player_debuffs[| i];
	}
	return undefined;
}

/// @func a3c_enemy_alive(_name)
/// @desc Is an enemy of this name standing in the fight?
function a3c_enemy_alive(_name) {
	for (var e = 0; e < ds_list_size(oCombat.room_enemies); e++) {
		var _en = oCombat.room_enemies[| e];
		if (!_en.dead && _en.data.name == _name) return true;
	}
	return false;
}

/// @func a3c_impound_pick()
/// @desc Index in the bag of the die the Strongbox takes: the biggest by dice_value (then dice_amount), the second biggest if
///       the bag holds fewer than 8 dice. Junk is never taken. -1 if there is nothing to take.
function a3c_impound_pick() {
	if (!ds_safe_exists(global.dice_bag, ds_type_list)) return -1;
	var _skip = (deck_size() < 8); // the whole deck, like the Act 2 Impound
	var _best = -1, _best_score = -1, _second = -1, _second_score = -1;
	for (var i = 0; i < ds_list_size(global.dice_bag); i++) {
		var _d = global.dice_bag[| i];
		if (die_is_junk(_d)) continue;
		var _score = _d.dice_value * 100 + _d.dice_amount;
		if (_score > _best_score) {
			_second = _best; _second_score = _best_score;
			_best = i; _best_score = _score;
		} else if (_score > _second_score) {
			_second = i; _second_score = _score;
		}
	}
	return (_skip && _second >= 0) ? _second : _best;
}

/// @func a3c_impound_try()
/// @desc The Pirate King's Impound has landed: the Strongbox takes a die from the bag, held on a buff on the player.
function a3c_impound_try() {
	if (a3c_player_buff_find("a3c_impound") != undefined) return;
	if (!a3c_enemy_alive("Pirate Strongbox")) return;
	var _at = a3c_impound_pick();
	if (_at < 0) return;
	var _die = global.dice_bag[| _at];
	ds_list_delete(global.dice_bag, _at);
	apply_buff("player", oRunManager.a3c_debuff_impound, 1, 1, false, { source: "player", index: -1 }, true);
	var _inst = a3c_player_buff_find("a3c_impound");
	if (_inst == undefined) {
		ds_list_add(global.dice_bag, _die); // nowhere to hold it: it goes straight back
		return;
	}
	_inst.state.die = _die;
	_inst.template.desc = "Locked in the Strongbox: " + string(_die.name) + ".";
	float_text(global.player_x, global.player_y - 120, "Impounded: " + string(_die.name), c_white);
}

/// @func a3c_impound_release(_inst)
/// @desc The impounded die goes back into the bag and the buff goes. Safe to call twice.
function a3c_impound_release(_inst) {
	if (variable_struct_exists(_inst.state, "die") && _inst.state.die != undefined && ds_safe_exists(global.dice_bag, ds_type_list)) {
		ds_list_add(global.dice_bag, _inst.state.die);
		float_text(global.player_x, global.player_y - 120, "Returned: " + string(_inst.state.die.name), c_white);
		_inst.state.die = undefined;
	}
	var _at = ds_list_find_index(global.player_debuffs, _inst);
	if (_at != -1) ds_list_delete(global.player_debuffs, _at);
}

/// @func a3c_junk_debuff(_id, _name, _kind, _count, _icon, _col)
/// @desc A one-turn player debuff that puts junk dice in the bag each time an enemy uses its move (the Warden's Cinder, the Pirate King's Brine).
///       The kind and count live on the template, so one effect function serves both.
function a3c_junk_debuff(_id, _name, _kind, _count, _icon, _col) {
	return {
		_id: _id,
		name: _name,
		duration: 1,
		amount: 1,
		desc: "Adds " + string(_count) + " " + ((_kind == "ember") ? "Embers" : "Seaweed") + " to your bag.",
		icon_index: _icon,
		debuff: true,
		color: _col,
		stackable: false,
		remove_next_turn: true,
		removal_event: "on_round_end",
		junk_kind: _kind,
		junk_count: _count,
		effects: [
			{
				// a repeat application merges and fires no on_debuff_acquired, so it hooks the move that carries it
				trigger: "on_enemy_turn_end",
				modify: function(_ctx) {
					if (!a2_move_landed(_ctx)) return;
					combat_add_junk(_ctx.debuff.template.junk_kind, _ctx.debuff.template.junk_count);
				}
			}
		]
	};
}

/// @func a3c_king_refresh(_inst, _owner)
/// @desc The Pirate King's one passive follows his bar: when the phase has changed since it last looked, it renames itself,
///       resets its per-turn state and sets his Tide preview (show_next) for the Pact only. Cheap, so every event calls it.
function a3c_king_refresh(_inst, _owner) {
	var _p = _owner.phase_index;
	if (variable_struct_exists(_inst.state, "phase") && _inst.state.phase == _p) return;
	_inst.state.phase = _p;
	_inst.state.lost = 0;
	_owner.data.show_next = (_p == 1) ? 2 : 0; // the next two moves are drawn in the Pact (another script reads it)
	var _t = _inst.template;
	_t.show_amount = false;
	switch (_p) {
		case 0:
			_t.name = "Impound";
			_t.desc = "Locks away your biggest die until the Strongbox is broken.";
			_t.icon_index = 9;
			_t.color = make_colour_rgb(210, 170, 70);
		break;
		case 1:
			_t.name = "The Pact";
			_t.desc = "Hides your dice every other turn. Its next moves are known.";
			_t.icon_index = 14;
			_t.color = make_colour_rgb(150, 110, 200);
		break;
		default:
			_t.name = "Ironbound";
			_t.desc = "Loses at most 30 health a turn. Gains 2 Might each turn.";
			_t.icon_index = 15;
			_t.color = make_colour_rgb(150, 150, 165);
			_t.show_amount = true;
			_t.amount_label = "health left this turn";
			_inst.amount = 30;
		break;
	}
}

// ---------------------------------------------------------------- rules

function define_act_three_boss_rules() {
	// ---- The Warden of the Volcano: Embers and a Might clock
	a3c_debuff_cinder = a3c_junk_debuff("a3c_cinder", "Cinder", "ember", 2, 7, make_colour_rgb(240, 120, 40));
	array_push(global.status_glossary, a3c_debuff_cinder);

	a3c_passive_smoulder = {
		_id: "a3c_smoulder",
		name: "Smoulder",
		duration: 1,
		amount: 0,
		desc: "Gains 1 Might at the start of each of its turns.",
		icon_index: 6,
		debuff: false,
		color: make_colour_rgb(240, 120, 40),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner)) return;
					enemy_give_might(_ctx.owner, 1);
				}
			}
		]
	};

	// ---- The Drowned Knight: ghostly on its ghost moves (it is solid on the rest), so every other turn
	a3c_passive_phasing = {
		_id: "a3c_phasing",
		name: "Solid",
		duration: 1,
		amount: 0,
		desc: "Ghostly every other turn: each die you play deals 1. Its Scythe lands only when it is solid.",
		icon_index: 8,
		debuff: false,
		color: make_colour_rgb(200, 190, 170),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				// its move was chosen before this event, so the planned move says whether this turn is ghostly (and telegraphs it)
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner)) return;
					var _m = _ctx.owner.intent.move;
					var _ghost = variable_struct_exists(_m, "ghost") && _m.ghost;
					_ctx.debuff.state.ghost = _ghost;
					var _t = _ctx.debuff.template; // this instance's own copy
					if (_ghost) {
						_t.name = "Ghostly";
						_t.desc = "Each die you play deals 1 damage this turn.";
						_t.color = make_colour_rgb(120, 170, 220);
					} else {
						_t.name = "Solid";
						_t.desc = "Ghostly next turn: each die you play will deal 1. Its Scythe lands only when it is solid.";
						_t.color = make_colour_rgb(200, 190, 170);
					}
				}
			},
			{
				trigger: "before_enemy_take_damage",
				modify: function(_ctx) {
					if (_ctx.owner != _ctx.target) return;
					if (variable_struct_exists(_ctx.debuff.state, "ghost") && _ctx.debuff.state.ghost) _ctx.amount = min(_ctx.amount, 1);
				}
			}
		]
	};

	// ---- Calypso: Bargain
	a3c_debuff_bargain = {
		_id: "a3c_bargain",
		name: "Bargain",
		duration: 1,
		amount: 1,
		desc: "Pay a price when your next turn starts.",
		icon_index: 13,
		debuff: true,
		color: make_colour_rgb(70, 190, 170),
		stackable: false,
		remove_next_turn: true,
		removal_event: "on_round_end",
		effects: [
			{
				// each Bargain move queues a choice, even while an earlier one is still on you
				trigger: "on_enemy_turn_end",
				modify: function(_ctx) {
					if (!a2_move_landed(_ctx)) return;
					combat_bargain_queue("Calypso's Bargain", [
						{ label: "Lose a play", apply: function() {
							// the popup opens after your turn has started, so take it straight off this turn's plays
							if (oCombat.dice_allowed_per_turn > 1) oCombat.dice_allowed_this_turn_bonus -= 1;
						} },
						{ label: "Take 2 Seaweed", apply: function() { combat_add_junk("seaweed", 2); } },
						{ label: "Lose 4 ink", apply: function() { oCombat.player_intel -= 4; } },
						{ label: "Take 6 damage", apply: function() { global.player_hp = max(1, global.player_hp - 6); } }
					]);
				}
			}
		]
	};
	array_push(global.status_glossary, a3c_debuff_bargain);

	// ---- The Pirate King
	// Impound: held on the player (the Strongbox and the King lose their buffs when they fall, the player's list lasts the fight).
	a3c_debuff_impound = {
		_id: "a3c_impound",
		name: "Impounded",
		duration: 1,
		amount: 1,
		desc: "A die is locked in the Strongbox.",
		icon_index: 9,
		debuff: true,
		color: make_colour_rgb(210, 170, 70),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_enemy_death",
				modify: function(_ctx) {
					if (!is_string(_ctx.owner) || !is_struct(_ctx.target) || !variable_struct_exists(_ctx.target, "data")) return;
					var _n = _ctx.target.data.name;
					if (_n == "Pirate Strongbox" || _n == "Pirate King") a3c_impound_release(_ctx.debuff);
				}
			},
			{
				trigger: "on_combat_end",
				modify: function(_ctx) {
					a3c_impound_release(_ctx.debuff);
				}
			}
		]
	};
	a3c_debuff_brine = a3c_junk_debuff("a3c_brine", "Brine", "seaweed", 2, 5, make_colour_rgb(60, 140, 90));
	array_push(global.status_glossary, a3c_debuff_brine);

	// One passive for all three bars, gated by the King's phase_index (a phase change keeps it).
	a3c_passive_king = {
		_id: "a3c_king",
		name: "Impound",
		duration: 1,
		amount: 0,
		desc: "Locks away your biggest die until the Strongbox is broken.",
		icon_index: 9,
		debuff: false,
		color: make_colour_rgb(210, 170, 70),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_combat_started",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner)) return;
					a3c_king_refresh(_ctx.debuff, _ctx.owner);
				}
			},
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner)) return;
					a3c_king_refresh(_ctx.debuff, _ctx.owner);
					var _p = _ctx.owner.phase_index;
					if (_p == 1) {
						// Mist: the planned move says whether this is a fog turn (every other move in the Pact's cycle)
						var _m = _ctx.owner.intent.move;
						if (variable_struct_exists(_m, "mist") && _m.mist) oCombat.dice_hidden = true;
					} else if (_p >= 2) {
						enemy_give_might(_ctx.owner, 2);
						_ctx.debuff.state.lost = 0;
						_ctx.debuff.amount = 30;
					}
				}
			},
			{
				// Ironbound: at most 30 health a turn. The cap is on what gets past block, so block is added to what may come in.
				trigger: "before_enemy_take_damage",
				modify: function(_ctx) {
					if (_ctx.owner != _ctx.target) return;
					a3c_king_refresh(_ctx.debuff, _ctx.owner);
					if (_ctx.owner.phase_index < 2) return;
					var _room = max(0, 30 - _ctx.debuff.state.lost) + max(0, _ctx.owner.block_amount);
					_ctx.amount = min(_ctx.amount, _room);
				}
			},
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					if (_ctx.owner != _ctx.target) return;
					a3c_king_refresh(_ctx.debuff, _ctx.owner);
					_ctx.debuff.state.lost += _ctx.amount;
					if (_ctx.owner.phase_index >= 2) _ctx.debuff.amount = max(0, 30 - _ctx.debuff.state.lost);
				}
			},
			{
				// Impound lands with his first-turn Strongbox: the die is taken once that move has played
				trigger: "on_enemy_turn_end",
				modify: function(_ctx) {
					if (_ctx.owner != _ctx.target || _ctx.owner.phase_index != 0) return;
					var _m = _ctx.owner.intent.move;
					if (variable_struct_exists(_m, "move_name") && _m.move_name == "Impound") a3c_impound_try();
				}
			}
		]
	};
}

// ---------------------------------------------------------------- enemies

function define_act_three_boss_enemies() {
	// ---- ELITES (act 3, the enemy_apply_attack_boost +20% comes on top)

	// Spits Cinder (Embers into your bag) and grows a Might each turn. Its Embers make you spend plays or burn.
	var warden_moves = [
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Cinder Spit", timing: "last", debuff: a3c_debuff_cinder, amount: 1, duration: 1, weight: 30 },
		{ dice_amount: 3, dice_value: 6, action_type: "ATK", bonus_amount: 7, move_name: "Magma Fist", weight: 35 },
		{ dice_amount: 3, dice_value: 4, action_type: "BLK", bonus_amount: 8, move_name: "Basalt Shell", timing: "first", weight: 20 },
		{ dice_amount: 4, dice_value: 4, action_type: "ATK", bonus_amount: 6, move_name: "Eruption", timing: "last", weight: 15 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("The Warden of the Volcano", 3, 1.3, 150, 60, 0, warden_moves, "weighted", true, a3c_passive_smoulder), make_colour_rgb(190, 70, 40), 1.3, 3));

	// Ghostly every other turn (each die you play deals 1); its Scythe only swings when it is solid. The order is fixed so the
	// telegraph matches: ghost, solid, ghost, solid.
	var knight_moves = [
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Mournful Wail", timing: "last", debuff: debuff_rot, amount: 1, duration: 1, ghost: true },
		{ dice_amount: 3, dice_value: 6, action_type: "ATK", bonus_amount: 8, move_name: "Scythe", timing: "last" },
		{ dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 4, move_name: "Cold Grasp", ghost: true },
		{ dice_amount: 2, dice_value: 8, action_type: "ATK", bonus_amount: 6, move_name: "Drowned Anchor" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("The Drowned Knight", 7, 1.25, 140, 60, 0, knight_moves, "ordered", true, a3c_passive_phasing), make_colour_rgb(80, 105, 150), 1.25, 3));

	// Bargains: a debuff that makes you pay a price. The rest is a cycle of Rot, Bind, Mock, two attacks and a heal.
	var calypso_moves = [
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Bargain", timing: "last", debuff: a3c_debuff_bargain, amount: 1, duration: 1 },
		{ dice_amount: 3, dice_value: 6, action_type: "ATK", bonus_amount: 6, move_name: "Tidal Lash" },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Curse of Rot", timing: "last", debuff: debuff_rot, amount: 1, duration: 1 },
		{ dice_amount: 3, dice_value: 4, action_type: "HEAL", bonus_amount: 5, move_name: "Siphon Tide", timing: "last" },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Bargain", timing: "last", debuff: a3c_debuff_bargain, amount: 1, duration: 1 },
		{ dice_amount: 3, dice_value: 6, action_type: "ATK", bonus_amount: 8, move_name: "Calypso's Wrath", timing: "last" },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Weed Chains", timing: "last", debuff: debuff_bind, amount: 1, duration: 1 },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Mocking Laughter", timing: "last", debuff: debuff_mock, amount: 1, duration: 1 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Calypso", 4, 1.2, 135, 60, 0, calypso_moves, "ordered", true), make_colour_rgb(50, 140, 125), 1.2, 3));

	// ---- The Strongbox (a body for the Pirate King's Impound: break it to get the die back)
	var strongbox_moves = [
		{ dice_amount: 1, dice_value: 1, action_type: "NONE", bonus_amount: 0, move_name: "Holding your die" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Pirate Strongbox", 5, 0.9, 30, 0, 0, strongbox_moves, "ordered"), make_colour_rgb(150, 110, 50), 0.85, 3));

	// ---- BOSS: the Pirate King, three bars (Heart style): the Captain, the Pact, the Damned. 90 + 80 + 80 health.
	// Phase 1: Impound (a Strongbox holds your biggest die) and heavy attacks.
	var king_p1 = [
		{ dice_amount: 1, dice_value: 1, action_type: "SUMMON", bonus_amount: 0, move_name: "Impound", timing: "first", summon: "Pirate Strongbox", weight: 0, use_trigger: "FIRST" },
		{ dice_amount: 3, dice_value: 6, action_type: "ATK", bonus_amount: 8, move_name: "Royal Cutlass", weight: 35 },
		{ dice_amount: 4, dice_value: 4, action_type: "ATK", bonus_amount: 6, move_name: "Broadside", timing: "last", weight: 25 },
		{ dice_amount: 3, dice_value: 4, action_type: "BLK", bonus_amount: 9, move_name: "Hold Fast", timing: "first", weight: 20 },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Black Spot", timing: "last", debuff: debuff_mock, amount: 1, duration: 1, weight: 20 },
	];
	// Phase 2: the Pact. Fog on two of the four moves (a fixed order, so you can read ahead), Seaweed, Rot.
	var king_p2 = [
		{ dice_amount: 3, dice_value: 6, action_type: "ATK", bonus_amount: 6, move_name: "Rising Fog", mist: true },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Rotten Offering", timing: "last", debuff: a3c_debuff_brine, amount: 1, duration: 1 },
		{ dice_amount: 2, dice_value: 8, action_type: "ATK", bonus_amount: 8, move_name: "Pact-bound Blade", mist: true },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Drowning Hex", timing: "last", debuff: debuff_rot, amount: 1, duration: 1 },
	];
	// Phase 3: the Damned. Might climbs each turn and he can lose only 30 health a turn, so the numbers here are smaller.
	var king_p3 = [
		{ dice_amount: 3, dice_value: 6, action_type: "ATK", bonus_amount: 6, move_name: "Damned Broadside", weight: 30 },
		{ dice_amount: 2, dice_value: 8, action_type: "ATK", bonus_amount: 8, move_name: "Cursed Cutlass", weight: 30 },
		{ dice_amount: 3, dice_value: 4, action_type: "BLK", bonus_amount: 9, move_name: "Iron Will", timing: "first", weight: 15 },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Chains of the Pact", timing: "last", debuff: debuff_bind, amount: 1, duration: 1, weight: 15 },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Final Insult", timing: "last", debuff: debuff_mock, amount: 1, duration: 1, weight: 10 },
	];
	var king = enemy_create("Pirate King", 0, 1.6, 90, 200, 0, king_p1, "weighted", false, a3c_passive_king);
	king.show_next = 0; // the Pact turns it on (a3c_king_refresh)
	king.phases = [
		{ name: "Pirate King", max_hp: 90, moves: king_p1, order: "weighted", text: "The Captain" },
		{ name: "The Pact", max_hp: 80, moves: king_p2, order: "ordered", summon: "Marine", summon_count: 1, text: "The Pact" },
		{ name: "The Damned", max_hp: 80, moves: king_p3, order: "weighted", summon: "Marine", summon_count: 2, text: "The Damned" },
	];
	ds_list_add(global.enemy_list, enemy_look(king, make_colour_rgb(110, 60, 130), 1.6, 3));
}
