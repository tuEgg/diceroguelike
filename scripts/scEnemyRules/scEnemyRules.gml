// Engine hooks for the v0.4 enemy rules (docs/design/sts-enemy-analysis.md, docs/context/combat.md "Enemy rules").
// Every rule is a buff template on an enemy (see scDebuffs): it reacts to the events combat_trigger_effects already fires.
// Rules call apply_buff / these helpers; nothing here changes a shared enemy definition (enemies are copied per fight).

/// @func enemy_look(_enemy, _tint, _size, [_act])
/// @desc Placeholder art: the same few sEnemies frames, but each enemy gets its own colour wash and size (Jared, 2026-11-28).
///       Returns the enemy so a definition can wrap its enemy_create call.
function enemy_look(_enemy, _tint, _size, _act = undefined) {
	_enemy.tint = _tint;
	_enemy.size = _size;
	if (_act != undefined) _enemy.act = _act;
	return _enemy;
}

/// @func enemy_stun(_enemy)
/// @desc Stun an enemy for its next turn (the same call the Giant Conch makes).
function enemy_stun(_enemy) {
	apply_buff(_enemy, oRunManager.debuff_stunned, 1, 1, oRunManager.debuff_stunned.remove_next_turn, { source: "player", index: -1 }, false);
}

/// @func enemy_give_might(_enemy, _amount)
/// @desc Permanent Might on an enemy (stacks).
function enemy_give_might(_enemy, _amount) {
	apply_buff(_enemy, oRunManager.buff_might, 1, _amount, false, { source: _enemy, index: -1 }, true);
}

/// @func enemy_buff_find(_enemy, _id)
/// @desc The instance of a buff an enemy carries by its template id, or undefined.
function enemy_buff_find(_enemy, _id) {
	for (var i = 0; i < ds_list_size(_enemy.debuffs); i++) {
		if (_enemy.debuffs[| i].template._id == _id) return _enemy.debuffs[| i];
	}
	return undefined;
}

/// @func enemy_buff_remove(_enemy, _inst)
/// @desc Take one buff instance off an enemy now (safe inside a buff's own effect).
function enemy_buff_remove(_enemy, _inst) {
	var _at = ds_list_find_index(_enemy.debuffs, _inst);
	if (_at != -1) ds_list_delete(_enemy.debuffs, _at);
}

/// @func enemy_damage_player(_enemy, _amount)
/// @desc A flat hit on the player from an enemy, through process_action (so block counts and the hit shows).
function enemy_damage_player(_enemy, _amount) {
	with (oCombat) process_action("player", 0, _amount, 0, _enemy, -1, "ATK");
}

/// @func enemy_living_count()
/// @desc How many enemies are still standing in this fight.
function enemy_living_count() {
	var _n = 0;
	for (var i = 0; i < ds_list_size(oCombat.room_enemies); i++) if (!oCombat.room_enemies[| i].dead) _n++;
	return _n;
}

/// @func enemy_summon(_name, [_count])
/// @desc Bring more enemies into the fight by name, up to ENEMY_CAP on screen. Returns how many arrived.
#macro ENEMY_CAP 5
#macro ENEMY_HP_JITTER 2 // each enemy's health varies by up to this either way (add_enemy_to_fight)
function enemy_summon(_name, _count = 1) {
	var _added = 0;
	repeat (_count) {
		if (enemy_living_count() >= ENEMY_CAP) break;
		var _def = enemy_find_by_name(_name);
		if (_def == undefined) break;
		with (oCombat) {
			add_enemy_to_fight(_def);
			room_enemies[| ds_list_size(room_enemies) - 1].turn_done = true; // arrives this turn, acts from the next (never counted in enemy_turns_remaining)
			enemies_left_this_combat++;
		}
		_added++;
	}
	if (_added > 0) with (oCombat) enemy_layout_update();
	return _added;
}

// ---------------------------------------------------------------- junk dice

/// @func junk_die_make(_kind)
/// @desc A junk die for this fight only: "seaweed" does nothing; "ember" burns you if it's still in your hand when your turn
///       ends (discard_dice_in_play). Both are generic d1s that roll 0, leave the bag when the fight ends (combat_purge_junk)
///       and can't build a slot. Play one into a slot to throw it overboard.
function junk_die_make(_kind) {
	var _zero = [{
		trigger: "after_roll_die",
		modify: function(_context) {
			if (!variable_struct_exists(_context, "_die_struct_source") || _context.die.uid != _context._die_struct_source.uid) return;
			_context._d_amount = 0;
		}
	}];
	var _d;
	if (_kind == "ember") {
		_d = make_die_struct(1, 1, "None", "None", "", "Ember", "If it's in your hand when your turn ends, take 3 damage. Play it to put it out.", "common", 0, _zero);
		_d.keywords = ["Junk", "Ember", "Overboard"];
	} else {
		_d = make_die_struct(1, 1, "None", "None", "", "Seaweed", "Does nothing. Play it to throw it overboard.", "common", 0, _zero);
		_d.keywords = ["Junk", "Overboard"];
	}
	_d.junk = true;
	return _d;
}

/// @func die_is_junk(_die)
function die_is_junk(_die) {
	return is_struct(_die) && variable_struct_exists(_die, "junk") && _die.junk;
}

/// @func combat_add_junk(_kind, _count)
/// @desc Put junk dice into the bag for the rest of this fight (they come out like any die). Shows a note.
function combat_add_junk(_kind, _count) {
	if (!ds_safe_exists(global.dice_bag, ds_type_list)) return;
	repeat (_count) ds_list_add(global.dice_bag, junk_die_make(_kind));
	float_text(global.player_x, global.player_y - 120, "+" + string(_count) + " " + ((_kind == "ember") ? "Ember" : "Seaweed"), c_white);
}

/// @func combat_purge_junk()
/// @desc Junk never outlasts the fight (the Overboard rule): take it out of the bag and the discard pile.
function combat_purge_junk() {
	var _lists = [global.dice_bag, global.discard_pile];
	for (var l = 0; l < array_length(_lists); l++) {
		var _ls = _lists[l];
		if (!ds_safe_exists(_ls, ds_type_list)) continue;
		for (var i = ds_list_size(_ls) - 1; i >= 0; i--) {
			if (die_is_junk(_ls[| i])) ds_list_delete(_ls, i);
		}
	}
	if (instance_exists(oCombat) && variable_instance_exists(oCombat, "overboard_dice")) {
		for (var i = array_length(oCombat.overboard_dice) - 1; i >= 0; i--) {
			if (die_is_junk(oCombat.overboard_dice[i])) array_delete(oCombat.overboard_dice, i, 1);
		}
	}
}

/// @func combat_bargain_queue(_title, _options)
/// @desc An enemy makes you choose (Calypso's Bargain). _options is an array of { label, apply } where apply is a function that
///       does the cost; the popup (oCombat) shows once your next turn starts and nothing else can be done until you pick one.
function combat_bargain_queue(_title, _options) {
	if (!instance_exists(oCombat)) return;
	array_push(oCombat.bargain_pending, { title: _title, options: _options });
}

// ---------------------------------------------------------------- phases and move tables

/// @func enemy_swap_moves(_enemy, _moves, [_order])
/// @desc Replace an enemy's whole move table (a phase change). _moves is an array of move structs; they are copied so the
///       shared definition is untouched. Its move history starts over.
function enemy_swap_moves(_enemy, _moves, _order = undefined) {
	var _list = _enemy.data.moves;
	ds_list_clear(_list);
	for (var i = 0; i < array_length(_moves); i++) {
		var _copy = {};
		var _names = variable_struct_get_names(_moves[i]);
		for (var n = 0; n < array_length(_names); n++) variable_struct_set(_copy, _names[n], variable_struct_get(_moves[i], _names[n]));
		ds_list_add(_list, _copy);
	}
	if (_order != undefined) _enemy.data.move_order = _order;
	ds_list_clear(_enemy.move_history);
	_enemy.move_number = -1;
}

/// @func enemy_try_next_phase(_enemy)
/// @desc Called when an enemy reaches 0 health. If its definition has `phases` (an array of { name, max_hp, moves, order,
///       summon, summon_count, text }) and one is left, it starts the next phase instead of dying (Heart style: its own bar):
///       full health bar, new move table, its debuffs cleared (not its passive), an optional summon. Returns true if it did.
function enemy_try_next_phase(_enemy) {
	if (!variable_struct_exists(_enemy.data, "phases") || !is_array(_enemy.data.phases)) return false;
	var _next = _enemy.phase_index + 1;
	if (_next >= array_length(_enemy.data.phases)) return false;
	var _p = _enemy.data.phases[_next];
	_enemy.phase_index = _next;
	_enemy.max_hp = _p.max_hp;
	_enemy.hp = _p.max_hp;
	_enemy.data.max_hp = _p.max_hp;
	_enemy.hp_display = 0; // the bar refills visibly
	_enemy.block_amount = 0;
	// debuffs go, the passive stays (it was applied permanent as the first buff of the fight)
	for (var d = ds_list_size(_enemy.debuffs) - 1; d >= 0; d--) {
		var _b = _enemy.debuffs[| d];
		if (_enemy.data.passive != undefined && _b.template._id == _enemy.data.passive._id) continue;
		if (variable_struct_exists(_p, "keep") && is_array(_p.keep) && array_contains(_p.keep, _b.template._id)) continue;
		ds_list_delete(_enemy.debuffs, d);
	}
	enemy_swap_moves(_enemy, _p.moves, variable_struct_exists(_p, "order") ? _p.order : undefined);
	enemy_apply_attack_boost(_enemy.data); // the new table gets the same boost as phase 1
	var _text = variable_struct_exists(_p, "text") ? _p.text : _p.name;
	float_text(_enemy.pos_x, _enemy.pos_y - 160, _text, c_white);
	screen_shake(9);
	particle_emit_later(_enemy.pos_x, _enemy.pos_y, "burst", global.ui_col.ink, 40);
	if (variable_struct_exists(_p, "summon") && _p.summon != "") enemy_summon(_p.summon, variable_struct_exists(_p, "summon_count") ? _p.summon_count : 1);
	return true;
}

/// @func enemy_hp_threshold(_move_trigger)
/// @desc Percent from a "HEALTH n" use_trigger, or -1. (HEALTH 50 was the only one; any n works now.)
function enemy_hp_threshold(_trigger) {
	if (!is_string(_trigger) || string_pos("HEALTH ", _trigger) != 1) return -1;
	return real(string_delete(_trigger, 1, 7));
}

// ---------------------------------------------------------------- shared rules, Act 1 and up

/// Rule templates are instance variables of oRunManager (like buff_might). Rules for Act 2 and Act 3 live in
/// scActTwo and scActThree; this holds only the Act 1 additions. Icons reuse the sDebuffIcon frames until there is art.
function define_enemy_rules() {
	// The Bosun and Brawler (Act 1): Block dice make them stronger. A tax, not a lock: nothing stops you blocking.
	passive_grudge = {
		_id: "grudge",
		name: "Grudge",
		duration: 1,
		amount: 0,
		desc: "Gains 1 Might each time you play a Block die.",
		icon_index: 3,
		debuff: false,
		color: make_colour_rgb(220, 120, 40),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_dice_played_to_slot",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner) || _ctx._d_struct.action_type != "BLK") return;
					enemy_give_might(_ctx.owner, 1);
				}
			}
		]
	};
	// the Brawler's small version: once a turn
	passive_grudge_small = {
		_id: "grudge_small",
		name: "Grudge",
		duration: 1,
		amount: 0,
		desc: "Gains 1 Might the first time you play a Block die each turn.",
		icon_index: 3,
		debuff: false,
		color: make_colour_rgb(220, 120, 40),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (is_struct(_ctx.owner)) _ctx.debuff.state.used = false;
				}
			},
			{
				trigger: "on_dice_played_to_slot",
				modify: function(_ctx) {
					if (!is_struct(_ctx.owner) || _ctx._d_struct.action_type != "BLK") return;
					if (variable_struct_exists(_ctx.debuff.state, "used") && _ctx.debuff.state.used) return;
					_ctx.debuff.state.used = true;
					enemy_give_might(_ctx.owner, 1);
				}
			}
		]
	};
	array_push(global.status_glossary, passive_grudge);
}
