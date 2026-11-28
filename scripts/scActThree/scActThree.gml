// Act 3 (the Edge of the Map) regular enemies and their rules, v0.4 (rules prefixed a3a_).
function define_act_three_rules() {
	define_act_three_a_rules();
	define_act_three_b_rules();
	define_act_three_boss_rules();
}

function define_act_three_enemies() {
	define_act_three_a_enemies();
	define_act_three_b_enemies();
	define_act_three_boss_enemies();
}

// ---------------------------------------------------------------- helpers

/// @func a3a_sink(_e)
/// @desc The Grey Galleon slips under: it counts as gone the way a fled enemy does (no bounty, fades out), so the fight can be won.
///       Its other buffs stay on the list on purpose: this runs inside that list's own trigger loop.
function a3a_sink(_e) {
	if (_e.dead) return;
	_e.dead = true;
	_e.fled = true;
	_e.looted = true; // no bounty: only a kill pays
	with (oCombat) {
		if (!_e.turn_done) enemy_turns_remaining--;
		enemies_left_this_combat--;
		enemies_to_fade_out += 1;
		add_feed_entry(_e.data.name + " slips under the waves.");
		// the target must not stay on a ship that has gone
		if (ds_list_find_index(room_enemies, _e) == enemy_target_index) {
			for (var i = 0; i < ds_list_size(room_enemies); i++) {
				if (!room_enemies[| i].dead) { enemy_target_index = i; break; }
			}
		}
	}
	particle_emit(_e.pos_x, _e.pos_y, "rise", c_white);
}

/// @func a3a_blast_add(_enemy, _heat)
/// @desc A dead Fire Ship's heat goes onto you as a blast that goes off when your next turn starts. A second ship's heat adds to it.
function a3a_blast_add(_enemy, _heat) {
	if (_heat <= 0) return;
	for (var i = 0; i < ds_list_size(global.player_debuffs); i++) {
		var _b = global.player_debuffs[| i];
		if (_b.template._id == "a3a_blast") { _b.amount += _heat; return; }
	}
	apply_buff("player", oRunManager.a3a_debuff_explosion, 1, _heat, false, { source: _enemy, index: -1 });
}

// ---------------------------------------------------------------- rules

function define_act_three_a_rules() {
	// Grey Galleon: it sinks after 5 turns (the counter); its attacks grow, and each hit you land takes some of that back
	a3a_sinks = {
		_id: "a3a_sinks",
		name: "Sinking",
		duration: 1,
		amount: 5,
		show_amount: true,
		desc: "Gains 1 Might each turn, loses 1 for each hit you land. Sinks when the count ends.",
		icon_index: 6,
		debuff: false,
		color: make_colour_rgb(140, 160, 175),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					var _e = _ctx.owner;
					if (!is_struct(_e) || _e.dead) return;
					// Shifting: a hit takes 1 off its Might, never below 0
					if (buff_total(_e.debuffs, "might").total > 0) enemy_give_might(_e, -1);
				}
			},
			{
				trigger: "on_enemy_turn_end",
				modify: function(_ctx) {
					var _e = _ctx.owner;
					if (!is_struct(_e) || _ctx.target != _e || _e.dead) return;
					_ctx.debuff.amount--;
					if (_ctx.debuff.amount <= 0) {
						enemy_buff_remove(_e, _ctx.debuff);
						a3a_sink(_e);
					} else {
						enemy_give_might(_e, 1);
					}
				}
			}
		]
	};

	// Mist Wight: every third turn your dice are face down (oCombat.dice_hidden, drawn elsewhere). The count is the turns until then.
	a3a_mist = {
		_id: "a3a_mist",
		name: "Mist",
		duration: 1,
		amount: 3,
		show_amount: true,
		desc: "Every third turn your dice are face down.",
		icon_index: 11,
		debuff: false,
		color: make_colour_rgb(190, 210, 230),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					var _e = _ctx.owner;
					if (!is_struct(_e) || _e.dead) return;
					if (_ctx.debuff.amount <= 0) _ctx.debuff.amount = 3; // a new count after a misty turn
					_ctx.debuff.amount--;
					if (_ctx.debuff.amount <= 0) oCombat.dice_hidden = true; // 0 on the icon: this turn
				}
			}
		]
	};

	// Thing in the Net: hurt before it acts and it picks a different move, once a turn (a rewrite deals no damage, so it can't chain)
	a3a_restless = {
		_id: "a3a_restless",
		name: "Restless",
		duration: 1,
		amount: 0,
		desc: "Hurt it before it acts and it changes its move, once a turn.",
		icon_index: 8,
		debuff: false,
		color: make_colour_rgb(110, 150, 140),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (is_struct(_ctx.owner)) _ctx.debuff.state.flipped = false;
				}
			},
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					var _e = _ctx.owner;
					if (!is_struct(_e) || _e.dead || _e.turn_done) return;
					if (variable_struct_exists(_ctx.debuff.state, "flipped") && _ctx.debuff.state.flipped) return;
					_ctx.debuff.state.flipped = true;
					// the new move fires at its own point on the timeline, not the old move's
					if (enemy_rewrite_intent(_e)) _e.intent.after_slot = enemy_move_point(_e.intent.move);
				}
			}
		]
	};

	// Fire Ship: stores heat each turn. It's wiped from the enemy the moment it dies, so the blow that kills it (this fires
	// before the health comes off) hands the heat to you as a blast that goes off at the start of your next turn.
	a3a_heat = {
		_id: "a3a_heat",
		name: "Heat",
		duration: 1,
		amount: 0,
		show_amount: true,
		desc: "Gains 4 heat each turn. If it dies, you take its heat at the start of your next turn.",
		icon_index: 2,
		debuff: false,
		color: make_colour_rgb(240, 110, 40),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					var _e = _ctx.owner;
					if (!is_struct(_e) || _e.dead) return;
					_ctx.debuff.amount += 4;
				}
			},
			{
				trigger: "on_enemy_take_damage",
				modify: function(_ctx) {
					var _e = _ctx.owner;
					if (!is_struct(_e) || _e.dead) return;
					if (_e.hp - _ctx.amount > 0) return; // only the killing blow
					a3a_blast_add(_e, _ctx.debuff.amount);
					_ctx.debuff.amount = 0;
				}
			}
		]
	};
	// what the dead Fire Ship leaves on you: lasts until your next turn starts, then deals its amount
	a3a_debuff_explosion = {
		_id: "a3a_blast",
		name: "Blast",
		duration: 1,
		amount: 0,
		show_amount: true,
		desc: "Takes damage when your next turn starts.",
		icon_index: 3,
		debuff: true,
		color: make_colour_rgb(240, 110, 40),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_turn_start",
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (_ctx.owner != "player") return;
					var _n = _ctx.debuff.amount;
					var _src = _ctx.debuff.source_info.source;
					if (_n <= 0 || !is_struct(_src)) return;
					enemy_damage_player(_src, _n);
				}
			}
		]
	};

	// Brittle Idol: the amount on the icon is the bonus the next die you roll against it gets; it goes up by 1 with each, and resets each turn
	a3a_brittle = {
		_id: "a3a_brittle",
		name: "Brittle",
		duration: 1,
		amount: 0,
		show_amount: true,
		desc: "Each attack die deals 1 more than the one before it this turn.",
		icon_index: 7,
		debuff: false,
		color: make_colour_rgb(200, 170, 120),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_turn_start",
				modify: function(_ctx) {
					if (is_struct(_ctx.owner)) _ctx.debuff.amount = 0;
				}
			},
			{
				trigger: "before_enemy_take_damage",
				modify: function(_ctx) {
					if (_ctx.amount > 0) _ctx.amount += _ctx.debuff.amount;
					_ctx.debuff.amount++;
				}
			},
			{
				// "It Is Time" counts up: every time it is used its attacks gain Might
				trigger: "on_enemy_turn_end",
				modify: function(_ctx) {
					var _e = _ctx.owner;
					if (!is_struct(_e) || _ctx.target != _e || _e.dead) return;
					if (_e.intent.move.move_name == "It Is Time") enemy_give_might(_e, 3);
				}
			}
		]
	};

	// Sea's Judge: a captain with strong convictions, either way, is easy to judge
	a3a_conviction = {
		_id: "a3a_conviction",
		name: "Conviction",
		duration: 1,
		amount: 0,
		desc: "Takes 2 more from each die while your alignment is under 20 or over 80.",
		icon_index: 10,
		debuff: false,
		color: make_colour_rgb(235, 225, 190),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "before_enemy_take_damage",
				modify: function(_ctx) {
					if (_ctx.amount <= 0) return;
					if (global.player_alignment < 20 || global.player_alignment > 80) _ctx.amount += 2;
				}
			}
		]
	};

	// Siren: a max roll feeds it (on_die_rolled fires as a die is dealt, rerolls and redraws too)
	a3a_charmed = {
		_id: "a3a_charmed",
		name: "Charmed",
		duration: 1,
		amount: 0,
		desc: "Heals 2 for each max you roll.",
		icon_index: 14,
		debuff: false,
		color: make_colour_rgb(120, 210, 200),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_die_rolled",
				modify: function(_ctx) {
					var _e = _ctx.owner;
					if (!is_struct(_e) || _e.dead) return;
					if (_ctx.min_roll >= _ctx.max_roll || _ctx.face != _ctx.max_roll) return;
					if (_e.hp >= _e.max_hp) return;
					_e.hp = min(_e.max_hp, _e.hp + 2);
					float_text(_e.pos_x, _e.pos_y - 110, "+2", c_lime);
				}
			}
		]
	};

	// Tide Witch: no effect of its own, the rule is the fixed order of its moves (its next two are drawn: show_next on the enemy)
	a3a_tide = {
		_id: "a3a_tide",
		name: "Tide",
		duration: 1,
		amount: 0,
		desc: "Always Block, Rot, strike, in that order. Its next two moves are shown.",
		icon_index: 1,
		debuff: false,
		color: make_colour_rgb(90, 140, 190),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: []
	};

	// Deep Angler: it feeds on the ink you hold. This fires for every enemy's turn, so it checks it is its own.
	a3a_ink_eater = {
		_id: "a3a_ink_eater",
		name: "Ink Eater",
		duration: 1,
		amount: 0,
		desc: "Gains 1 Block per ink you hold when it acts.",
		icon_index: 13,
		debuff: false,
		color: make_colour_rgb(60, 70, 130),
		stackable: false,
		remove_next_turn: false,
		removal_event: "on_round_end",
		effects: [
			{
				trigger: "on_enemy_turn_start",
				modify: function(_ctx) {
					var _e = _ctx.owner;
					if (!is_struct(_e) || _ctx.stunned_enemy != _e || _e.dead || _e.turn_done) return;
					var _ink = max(0, oCombat.player_intel);
					if (_ink > 0) _e.block_amount += _ink;
				}
			}
		]
	};

	array_push(global.status_glossary, a3a_sinks, a3a_mist, a3a_restless, a3a_heat, a3a_debuff_explosion, a3a_brittle, a3a_conviction, a3a_charmed, a3a_tide, a3a_ink_eater);
}

// ---------------------------------------------------------------- enemies

function define_act_three_a_enemies() {
	// Grey Galleon: you can't sink it, it sinks on its own after 5 turns and the fight ends (if nothing else is left). Kill it first for the bounty.
	var galleon_moves = [
		{ dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 3, move_name: "Broadside" },
		{ dice_amount: 3, dice_value: 3, action_type: "ATK", bonus_amount: 0, move_name: "Grapeshot", timing: "first" },
		{ dice_amount: 2, dice_value: 6, action_type: "BLK", bonus_amount: 8, move_name: "Run Out the Guns" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Grey Galleon", 6, 1.6, 300, 90, 0, galleon_moves, "pseudo_random", false, a3a_sinks), make_colour_rgb(150, 165, 175), 1.5, 3));

	// Mist Wight: every third turn it hides your dice
	var wight_moves = [
		{ dice_amount: 2, dice_value: 4, action_type: "ATK", bonus_amount: 2, move_name: "Cold Touch" },
		{ dice_amount: 1, dice_value: 8, action_type: "ATK", bonus_amount: 3, move_name: "Wail", timing: "last" },
		{ dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 3, move_name: "Dissolve" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Mist Wight", 4, 1, 48, 30, 0, wight_moves, "pseudo_random", false, a3a_mist), make_colour_rgb(190, 210, 235), 1.05, 3));

	// Thing in the Net: hit it late in the turn, or it changes its mind
	var net_moves = [
		{ dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 2, move_name: "Thrash" },
		{ dice_amount: 1, dice_value: 12, action_type: "ATK", bonus_amount: 4, move_name: "Drag Under", timing: "last" },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Entangle", timing: "last", debuff: debuff_bind, amount: 1, duration: 1 },
		{ dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 4, move_name: "Curl Up" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Thing in the Net", 3, 1.2, 60, 35, 0, net_moves, "pseudo_random", false, a3a_restless), make_colour_rgb(70, 110, 115), 1.25, 3));

	// Fire Ship: kill it early, or not at all while it's hot
	var fire_moves = [
		{ dice_amount: 2, dice_value: 5, action_type: "ATK", bonus_amount: 3, move_name: "Hot Shot" },
		{ dice_amount: 1, dice_value: 10, action_type: "ATK", bonus_amount: 4, move_name: "Ram", timing: "last" },
		{ dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 2, move_name: "Bank the Fires" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Fire Ship", 5, 1.3, 48, 30, 0, fire_moves, "pseudo_random", false, a3a_heat), make_colour_rgb(240, 120, 55), 1.15, 3));

	// Brittle Idol: wants a swarm of small dice, and a count to "It Is Time"
	var idol_moves = [
		{ dice_amount: 1, dice_value: 8, action_type: "ATK", bonus_amount: 2, move_name: "Stone Fall" },
		{ dice_amount: 1, dice_value: 4, action_type: "ATK", bonus_amount: 1, move_name: "It Is Time", timing: "last" },
		{ dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 4, move_name: "Hold" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Brittle Idol", 2, 1.3, 66, 40, 0, idol_moves, "pseudo_random", false, a3a_brittle), make_colour_rgb(195, 165, 115), 1.3, 3));

	// Sea's Judge: your alignment is on trial
	var judge_moves = [
		{ dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 4, move_name: "Verdict" },
		{ dice_amount: 1, dice_value: 12, action_type: "ATK", bonus_amount: 2, move_name: "Gavel", timing: "last" },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Scorn", timing: "last", debuff: debuff_mock, amount: 1, duration: 1 },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Sea's Judge", 1, 1.2, 72, 45, 0, judge_moves, "pseudo_random", false, a3a_conviction), make_colour_rgb(235, 228, 195), 1.25, 3));

	// Siren: drains your ink, then mimics; every max you roll feeds it
	var siren_moves = [
		{ dice_amount: 0, dice_value: 5, action_type: "DRAIN", bonus_amount: 0, move_name: "Siren Song", timing: "first" },
		{ dice_amount: 3, dice_value: 3, action_type: "MIMIC", bonus_amount: 2, move_name: "Echo", timing: "last" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Siren", 7, 1, 42, 30, 0, siren_moves, "ordered", false, a3a_charmed), make_colour_rgb(120, 205, 195), 1.0, 3));

	// Tide Witch: block, Rot, strike, and you can read the next two
	var witch_moves = [
		{ dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 4, move_name: "Ward" },
		{ dice_amount: 1, dice_value: 1, action_type: "DEBUFF", bonus_amount: 0, move_name: "Curse of Rot", timing: "last", debuff: debuff_rot, amount: 1, duration: 1 },
		{ dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 4, move_name: "Tide Strike" },
	];
	var tide_witch = enemy_look(enemy_create("Tide Witch", 0, 1, 54, 35, 0, witch_moves, "ordered", false, a3a_tide), make_colour_rgb(85, 135, 195), 1.1, 3);
	tide_witch.show_next = 2;
	ds_list_add(global.enemy_list, tide_witch);

	// Deep Angler: the more ink you hold, the thicker its block
	var angler_moves = [
		{ dice_amount: 0, dice_value: 4, action_type: "DRAIN", bonus_amount: 0, move_name: "Lure", timing: "first" },
		{ dice_amount: 2, dice_value: 6, action_type: "ATK", bonus_amount: 3, move_name: "Snap" },
		{ dice_amount: 2, dice_value: 4, action_type: "BLK", bonus_amount: 2, move_name: "Dive" },
	];
	ds_list_add(global.enemy_list, enemy_look(enemy_create("Deep Angler", 3, 1.15, 50, 35, 0, angler_moves, "pseudo_random", false, a3a_ink_eater), make_colour_rgb(55, 80, 150), 1.15, 3));
}
