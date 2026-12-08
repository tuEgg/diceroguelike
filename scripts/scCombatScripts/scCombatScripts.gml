/// process_action(_target, _dice_amount, _dice_value, _bonus_amount, _source, _source_index, _type, _slot_number, _slot_die, _dice_list_index)
/// _target: "enemy" or "player"
/// _dice_amount: base amount of dice
/// _dice_value: highest roll of dice
/// _bonus_amount: the bonus value to add to the roll
/// _source: "enemy" or "player" (attacker or caster)
/// _type: "atk" or "heal"

function process_action(_target, _dice_amount, _dice_value, _bonus_amount, _source, _source_index, _type, _slot_number = -1, _slot_die = undefined, _dice_list_index = 0, _enemy_roll_offset = 0) {
	//show_debug_message("this die has a value of: "+string(_dice_value));
	
	// Generate a unique id for this action process
	var roll_id = string_concat(_target, _dice_amount, _dice_value, _bonus_amount, _source, _source_index, _type, _slot_number, _slot_die, _dice_list_index);

    // --- Roll total amount ---
    var amount = 0;
	var slot_bonus_amount = _bonus_amount;
	var _keepsake_dice_bonus_amount = 0;
	var enemy_bonus_used_once = false;
	var first_die_bonus_used = false;
	var _enemy_roll_index = _enemy_roll_offset; // which of the enemy's pre-rolled dice is next (a later hit of a multi-hit attack starts further along)
	var _face_index = 0; // rolled dice: which of the die's faces (rolled when dealt) is next
	
	repeat (_dice_amount) {
		// Roll starts at default range
		var _min_roll = 1;
		var _max_roll = _dice_value;
		var final_roll = amount;
		
		// Player tweaks numbers differently from enemy
		if (_source == "player") {
			var dice_output = get_dice_output(_slot_die, _slot_number, _dice_list_index, false, "player");
			
			_min_roll = dice_output.min_roll;			
			_max_roll = dice_output.max_roll;
			
			if (_min_roll > _max_roll) _min_roll = _max_roll;
			
			_keepsake_dice_bonus_amount = dice_output.keepsake_dice_bonus_amount;
			var _keepsake_weighting = dice_output.weighting; // currently only used to add weighting to coins from the Lucky Coin 
			var _prev_slot_type = dice_output.previous_slot_type;
			
			// Create our array for weighted rolling
			var distribution_array = [];
			
			var distr = _slot_die.distribution; // the distribution to check for, can be overridden by _keepsake_weighting
		
			if (_keepsake_weighting != "") {
				distr = _keepsake_weighting;
			}
		
			// depending on distribution, use the array or not
			define_dice_distributions(distr, _min_roll, _max_roll, distribution_array);
			
			//show_debug_message("---" + string(_min_roll));
			//show_debug_message("dice MINIMUM roll is " + string(_min_roll));
			//show_debug_message("---" + string(_min_roll));
			
			// Our new weighted roll values, will be a range from 1 to the sum of the entire distribution array
			var weight_min = 1;
			var weight_max = 0;
			for (var d = 0; d < array_length(distribution_array); d++) {
				weight_max += distribution_array[d];
			}
			// a squeezed range can leave a core's weights all zero (Mock caps attacks at 1, and "weighted" or "dome" give
			// a 1-1 range no weight): every face it can still roll counts the same then, so the roll always lands (B125)
			if (weight_max <= 0) {
				for (var d = 0; d < array_length(distribution_array); d++) distribution_array[d] = 1;
				weight_max = array_length(distribution_array);
			}

			// rolled dice: the number it rolled when dealt (die_roll_faces), kept within today's range
			var _face = -1;
			if (die_has_faces(_slot_die) && _face_index < array_length(_slot_die.faces)) _face = clamp(_slot_die.faces[_face_index], _min_roll, _max_roll);
			_face_index++;

			// Roll between all the values in the array
			var weighted_roll = irandom_range(weight_min, weight_max);
			var _rolled_twice = undefined; // both faces, when the die rolls twice and keeps the higher
			// roll advantage. A die that already rolled twice when dealt (Accurate) doesn't again; a keepsake's
			// "roll twice" (Navigation Chart, Starver's Efficiency) rolls once more and keeps the higher.
			if (_slot_die.roll_twice || (dice_output.roll_twice && !(_face != -1 && variable_struct_exists(_slot_die, "faces_twice") && _slot_die.faces_twice))) {
				var second_roll = irandom_range(weight_min, weight_max);
				var _first_face = (_face != -1) ? _face : weighted_to_face(distribution_array, weighted_roll, _min_roll);
				var _second_face = weighted_to_face(distribution_array, second_roll, _min_roll);
				_rolled_twice = [_first_face, _second_face];

				if (_face != -1) _face = max(_face, _second_face);
				else if (second_roll > weighted_roll) weighted_roll = second_roll;

				_slot_die.roll_twice = false; // reset after we roll twice
			}
			
			// Get roll amount if we are forcing (an effect's forced roll wins over the rolled face)
			var _force = (_slot_die.forced_roll != -1) ? _slot_die.forced_roll : _face;
			if (_force != -1) {
			    var _clamped_forced = clamp(_force, _min_roll, _max_roll);
			    // the forced face must have some weight, or the lookup below stops on an earlier face, or on none (B125)
			    var _fk = _clamped_forced - _min_roll;
			    if (_fk >= 0 && _fk < array_length(distribution_array) && distribution_array[_fk] <= 0) distribution_array[_fk] = 1;
			    weighted_roll = 0;
    
			    for (var d = 0; d < (_clamped_forced - _min_roll + 1); d++) {
			        weighted_roll += distribution_array[d];
			    }
			}
			
			// used for determining which numbers can actually be rolled when taking into account distribution
			var actual_possible_numbers = [];
		
			// Assign a value to that rolled weighted value, 1,2,3 = 1; 4,5,6,7 = 2; 8,9,10,11,12 = 3; 13,14,15,16,17,18 = 4; for a d4
			for (var d = 0; d < array_length(distribution_array); d++) {
				// remove this arrays value
				weighted_roll -= distribution_array[d];
				
				// add to our actual possible numbers array any entry that isn't empty (aka its a number that can be rolled)
				if (distribution_array[d] != 0)	{
					array_push(actual_possible_numbers, d + _min_roll );
					//show_debug_message("Adding  " + string( d + _min_roll ) + " to the list of actual possible numbers for this die");
				}
				
				//show_debug_message("---");
				//show_debug_message("Current array iteration index  " + string(d));
				//show_debug_message("Current array iteration value  " + string(distribution_array[d]));
				//show_debug_message("Weighted roll after subtraction is " + string(weighted_roll));
			
				// once we reach our number, assign the final roll value
				if (weighted_roll <= 0) {
					final_roll = d + _min_roll;
					
					var ctx = {
						_d_amount: final_roll,
						_p_slot_type: _prev_slot_type,
						_c_slot_type: _type,
						_slot_die: _slot_die,
						die: _slot_die,
						min_roll: (array_length(actual_possible_numbers) > 0) ? actual_possible_numbers[0] : _min_roll, // first row in distribution array that isn't zero (never read an empty list: B125)
						max_roll: _max_roll,
						slot_bonus: slot_bonus_amount,
						keepsake_bonus: _keepsake_dice_bonus_amount,
						// the slot's first-die bonus, if this is that die (Single Focus, a slot's place bonus)
						first_bonus: (_dice_list_index == 0 && !first_die_bonus_used && _slot_number >= 0 && _slot_number < ds_list_size(oCombat.action_queue)) ? oCombat.action_queue[| _slot_number].first_die_bonus : 0,
						dice_index: _dice_list_index,
						_slot: oCombat.action_queue[| _slot_number],
						slot_num: _slot_number, 
						//max_roll: actual_possible_numbers[ array_length(actual_possible_numbers) - 1] // first row in distribution array that isn't zero -- THIS isn't possible yet because we need to continue looping through the numbers after we find our actual number to check for what our real max is
					}
					
					// rolled twice: show both faces, then the one kept
					if (is_array(_rolled_twice)) {
						roll_popup(_slot_number, _dice_list_index, "Rolled " + string(_rolled_twice[0]) + " and " + string(_rolled_twice[1]) + ", kept " + string(max(_rolled_twice[0], _rolled_twice[1])), global.color_gold);
					}

					combat_trigger_effects("after_roll_die", ctx);

					if (_slot_die.reset_after_next_roll != false && _slot_die.reset_this_turn) {
						_slot_die.reset_after_next_roll(_slot_die);
						_slot_die.reset_after_next_roll = false;
					}
					
					final_roll = ctx._d_amount + slot_bonus_amount + _keepsake_dice_bonus_amount;
					final_roll = max(0, final_roll); // a die never rolls below 0 (Splash's -2 on a 1)

					// bonuses that only apply to the first die in the slot (a slot's place bonus)
					if (_dice_list_index == 0 && !first_die_bonus_used && _slot_number >= 0 && _slot_number < ds_list_size(oCombat.action_queue)) {
						final_roll += oCombat.action_queue[| _slot_number].first_die_bonus;
						first_die_bonus_used = true;
					}
					
					// die statistics (times_played_this_combat is counted when it's played, not again here: B163)
										
					array_push(_slot_die.statistics.roll_history, final_roll);
					
					break;
				}
			}
		} else {
			// an enemy uses the dice it rolled when its intent was set (shown when Legible)
			if (is_struct(_source) && variable_struct_exists(_source.intent, "rolls") && _enemy_roll_index < array_length(_source.intent.rolls) && _source.intent.move.dice_value == _dice_value) {
				final_roll = _source.intent.rolls[_enemy_roll_index];
			} else {
				final_roll = irandom_range( _min_roll, _max_roll );
			}
			_enemy_roll_index++;
			
			var ctx = {
				_d_amount: final_roll,
				action_type: _type,
				owner: _source,
				target: _source, // the roller, same meaning as for player rolls (buffs check owner == target)
			}
			
			// We need to make sure we update the visuals for enemy intent roll values with these buffs in mind.
			//show_debug_message("Rolled amound before buffs " + string(final_roll));
					
			trigger_debuff_list(_source.debuffs, "on_roll_die", ctx);
					
			final_roll = ctx._d_amount;
			//show_debug_message("Rolled amound after buffs " + string(final_roll));
			
			if (!enemy_bonus_used_once) {
				final_roll += slot_bonus_amount;
				enemy_bonus_used_once = true;
			}
		}
		
		amount += final_roll; // add the roll, the slot bonus and the keepsake/dice bonus to create the final amount.
			
		var ctx = {
			final_amount: amount,
			type: _type,
			_slot_die: _slot_die,
			slot_num: _slot_number,
		}
					
		combat_trigger_effects("after_slot_damage_calculated", ctx);
		
		// Set the rolled value of this dice to 
		if (_slot_die != undefined) {
			_slot_die.rolled_value = amount;
		}
		
		// Used for drawing numbers above slots
		//if (_slot_number != -1) {
		//	spawn_floating_number("slot", amount, -1, c_white, -1, _slot_number, _dice_amount);
		//}
	}
	
	// Rot: the rotten slot (oCombat.bound_slot) comes to half its total. Its dice resolve one at a time, so the odd point
	// carries to the next die (rot_spare) and the slot's dice add up to exactly half, rounded down
	if (_source == "player" && _slot_number != undefined && _slot_number >= 0 && instance_exists(oCombat) && _slot_number == oCombat.bound_slot) {
		if (_dice_list_index == 0) oCombat.rot_spare = 0;
		var _rot_sum = amount + oCombat.rot_spare;
		amount = floor(_rot_sum / 2);
		oCombat.rot_spare = _rot_sum mod 2;
	}

	// used for flat damage
	if (_dice_amount == 0) {
		amount = _dice_value;
		//show_debug_message("dice amount is zero - this is for flat damage - setting value to "+string(_dice_value));
	}

	// an intent the Quill halved: its attack, block or heal comes out at half
	if (is_struct(_source) && variable_struct_exists(_source, "intent") && intent_is_halved(_source) && (_type == "ATK" || _type == "BLK" || _type == "HEAL")) {
		amount = floor(amount / 2);
	}


    var inst_color = c_red; // default color for damage
	
    // --- DAMAGE ---
    switch (_type) {
		case "ATK":
        
			var block_used = 0;
	        var final_damage = amount;

	        // Player attacking enemy
	        if (_target != "player") {
				
				if (_dice_amount > 0) {
					global.player_x += 50;
				}
					
				// before_enemy_take_damage is used to make adjustments before block is calculated
				var before_ctx = {
					source: _source,
					target: _target,
					owner: _target,
					amount: final_damage,
				};

				trigger_debuff_list(_target.debuffs, "before_enemy_take_damage", before_ctx);
				
				final_damage = before_ctx.amount;
				
				if (final_damage <= 0) {
					spawn_floating_number(_target, 0, -1, global.color_block, 1, -1, _dice_list_index);
				}
				
				//show_debug_message("Value of taken_damage_this_turn: " + string(_target.taken_damage_this_turn));
			
	            // If the enemy has block
	            if (_target.block_amount > 0) {
	                block_used = clamp(final_damage, 0, _target.block_amount);
	                _target.block_amount -= block_used;
					balance_add("soaked", block_used);
	                final_damage -= block_used;
	
	                var num = spawn_floating_number(_target, block_used, -1, global.color_block, -1, -1, _dice_list_index);
					num.x += 20;
					num.y += 20;
	            }

	            // Deal any remaining damage
	            if (final_damage > 0) {
					
					// Only trigger debuffs/buffs on the enemy that actually took damage
					var ctx = {
					    source: _source,
					    target: _target,
					    owner: _target,
						amount: final_damage,
					};

					trigger_debuff_list(_target.debuffs, "on_enemy_take_damage", ctx);
					
	                _target.hp = max(0, _target.hp - final_damage);
	                spawn_floating_number(_target, final_damage, -1, c_red, -1, -1, _dice_list_index);
					_target.hit_t = current_time; // a white flash (oCombat Draw GUI)
					if (final_damage >= 8) screen_shake(min(10, 2 + final_damage * 0.4)); // a big hit lands
					run_stat_add("damage_dealt", final_damage);
					balance_add("dealt", final_damage);
					run_stat_max("biggest_hit", final_damage);
	            }

	            inst_color = c_red;
				
				// Enemy death event
				if (_target.hp <= 0 && !_target.dead) enemy_try_next_phase(_target); // a phased boss starts its next bar instead of dying (scEnemyRules)
				if (_target.hp <= 0 && !_target.dead) {
					//show_debug_message("Enemy target index: " + string(enemy_target_index));
					
					_target.dead = true;
					if (!_target.turn_done) enemy_turns_remaining--; // it may have acted already this turn (the timeline)
					enemies_left_this_combat--;
							
					// Remove any debuffs from the enemy
					for (var d = ds_list_size(_target.debuffs) - 1; d >= 0 ; d--) {
						var inst = _target.debuffs[| d];
							ds_list_delete(_target.debuffs, d);
					}
					
					enemies_to_fade_out += 1;
					_target.alpha = 0.5;
					// it goes down: a flash, a tilt and a sink (oCombat Draw GUI), a shake and a splash of ink
					_target.death_t = current_time;
					screen_shake(7);
					particle_emit_later(_target.pos_x, _target.pos_y, "burst", global.ui_col.ink, 26);
					particle_emit_later(_target.pos_x, _target.pos_y, "rise", global.color_attack, 12);
					
					var possible_new_targets = ds_list_create();
					var new_target = undefined;
					
					for (var e = 0; e < ds_list_size(room_enemies); e++) {
						if (!room_enemies[| e].dead) ds_list_add(possible_new_targets, room_enemies[| e]);
					}
					
					new_target = possible_new_targets[| irandom(ds_list_size(possible_new_targets) - 1)];
					
					enemy_target_index = ds_list_find_index(room_enemies, new_target);
					
					ds_list_destroy(possible_new_targets);
					
					var context = {
						target: _target,
					};
					
					combat_trigger_effects("on_enemy_death", context);

					// when an elite or the boss falls, the rest of its crew flee: no gold, and the fight is won
					if (enemy_is_leader(_target)) combat_enemies_flee(_target);

					//show_debug_message("Enemies left this combat: " + string(enemies_left_this_combat));
					//show_debug_message("NEW Enemy target index: " + string(enemy_target_index));
				}
	        }

	        // Enemy attacking player
	        else {
				if (_dice_amount != 0) _source.pos_x -= 50;
				
	            if (player_block_amount > 0) {
	                block_used = clamp(final_damage, 0, player_block_amount);
	                player_block_amount -= block_used;
					balance_add("blocked", block_used);
	                final_damage -= block_used;

	                var num = spawn_floating_number("player", block_used, -1, global.color_block, -1, -1, _dice_list_index);
					num.x += 40;
					num.y += 40;

					// the whole hit stopped (F242): Spiked Hull hits back, a Tidepusher played this turn heals
					if (block_used > 0 && final_damage <= 0) {
						combat_trigger_effects("on_hit_fully_blocked", { enemy: _source, blocked: block_used }, "player");
						if (heal_on_full_block > 0) process_action("player", 0, heal_on_full_block, 0, "player", undefined, "HEAL");
					}
	            }

	            if (final_damage > 0) {
	                global.player_hp = max(0, global.player_hp - final_damage);
	                spawn_floating_number("player", final_damage, -1, c_red, -1, -1, _dice_list_index);
					player_hit_t = current_time; // a white flash on your ship
					screen_shake(clamp(2 + final_damage * 0.5, 3, 12)); // you feel every hit, more the bigger it is
					run_stat_add("damage_taken", final_damage);
					balance_add("taken", final_damage);
					combat_trigger_effects("on_player_damaged", { enemy: _source, amount: final_damage }); // health lost to an enemy hit (enemy rules, scEnemyRules)
				
	            }

	            inst_color = c_red;
	        }
				
			switch (amount) {
				case 1:
				case 2:
				case 3:
				case 4:
					var snd_atk = choose(soSwordLight1, soSwordLight2, soSwordLight3, soSwordLight4);
					sfx_play(snd_atk, AUDIO_GROUP.SFX, random_range(0.01, 0.05), 1.0);
				break;
					
				default:
					var snd_atk = choose(soSwordMedium1, soSwordMedium2);
					sfx_play(snd_atk, AUDIO_GROUP.SFX, random_range(0.01, 0.05), 1.0);
				break;
			}
		break;

	    // --- BLOCK ---
	    case "BLK":
	        if (_target != "player") {
				_target.turns_since_last_block = 0;
	            _target.block_amount += amount;
				
				// Animate shield
				var shield = instance_create_depth(_target.pos_x, _target.pos_y, depth, oSingleParticle);
				
	        } else if (_target == "player") {
	            player_block_amount += amount;
				balance_add("block", amount);
				
				var ctx = {
					block_gained: amount,
				}
				
				combat_trigger_effects("on_player_block_gained", ctx)
				
				// Animate shield
				var shield = instance_create_depth(global.player_x, global.player_y, depth, oSingleParticle);
	        }

	        spawn_floating_number(_target, amount, -1, global.color_block, 1, -1, _dice_list_index);
	        inst_color = global.color_block;
				
			switch (amount) {
				case 1:
				case 2:
				case 3:
				case 4:
					var snd_block = choose(soShieldLight1, soShieldLight2);
					sfx_play(snd_block, AUDIO_GROUP.SFX, random_range(0.01, 0.05), 1.0);
				break;
					
				default:
					var snd_block = choose(soShieldMedium, soShieldMedium);
					sfx_play(snd_block, AUDIO_GROUP.SFX, random_range(0.01, 0.05), 1.0);
				break;
			}
		break;

	    // --- HEAL ---
	    case "HEAL":
	        if (_target != "player") {
	            _target.hp = min(_target.max_hp, _target.hp + amount);
				particle_emit(_target.pos_x, _target.pos_y, "rise", c_lime);
				if (_target != _source) {
					particle_emit(_source.pos_x, _source.pos_y, "burst", c_lime);
				}
	        } else if (_target == "player") {
				balance_add("healed", min(amount, global.player_max_hp - global.player_hp));
	            global.player_hp = min(global.player_max_hp, global.player_hp + amount);
				if (room == rmCombat) {
					particle_emit(global.player_x, global.player_y, "burst", c_lime);
				} else {
					particle_emit(global.heal_pos, 25, "burst", c_lime, 30);
				}
	        }
			
			if (room == rmCombat) {
				spawn_floating_number(_target, amount, -1, c_lime, 1);
			}
	        inst_color = c_lime;
		break;
		
		case "DEBUFF":
			if (_target == "player") {
				var _duration = _source.intent.move.duration;
				var _permanent = false;
				if (_source.intent.move.duration == -1) {
					_duration = 1;
					_permanent = true;
				}
				// enemy debuffs land after the player has acted, so they always last through the following turn
			    apply_buff("player", _source.intent.move.debuff, _duration, _source.intent.move.amount, true, { source: _source, index: _source_index }, _permanent);
				particle_emit(global.player_x, global.player_y, "burst", _source.intent.move.debuff.color);
				
				combat_trigger_effects( "on_player_debuffed", {});
			}
		break;
		
		case "BUFF":
			if (_target != "player") {
				var _duration = _source.intent.move.duration;
				var _permanent = false;
				if (_source.intent.move.duration == -1) {
					_duration = 1;
					_permanent = true;
				}
				// _target is the enemy itself, or an ally when the move targets "other"
			    apply_buff(_target, _source.intent.move.debuff, _duration, _source.intent.move.amount, true, { source: _source, index: _source_index }, _permanent);
			}
		break;
		
		case "INTEL":
			if (_source == "player") {
				sfx_play(soInk2, AUDIO_GROUP.SFX, random_range(0.01, 0.05), 0.8); // wet, as when it's moved (Jared, 2026-11-22)
				// the ink goes straight into the pips (Jared, 2026-12-02: no more queued ink)
				combat_gain_ink(amount);
				var num = spawn_floating_number("player", amount, -1, global.text_intel, 1, -1, _dice_list_index);
				num.x += 20;
				num.y -= 20;
			} else {
			    apply_buff("player", oRunManager.debuff_overwhelm, 1, 3, oRunManager.debuff_overwhelm.remove_next_turn, { source: _source, index: _source_index });
				particle_emit(global.player_x, global.player_y, "burst", oRunManager.debuff_overwhelm.color);
			}
		break;
		
		case "DRAIN":
			// an enemy drains your ink as the move is played (Overwhelm, 2026-11-24): it can take you below 0 (Blotted)
			if (_source != "player") {
				oCombat.player_intel -= amount;
				var _dn = spawn_floating_number("player", amount, -1, global.text_attack, 1, -1, 0);
				_dn.x += 20;
				_dn.y -= 20;
				sfx_play(soInk2, AUDIO_GROUP.SFX, random_range(0.01, 0.05), 0.8);
				particle_emit(global.player_x, global.player_y, "burst", make_color_rgb(205, 54, 40));
			}
		break;

		case "SUMMON":
			if (enemy_living_count() >= ENEMY_CAP) break; // no room on the screen
			add_enemy_to_fight(enemy_find_by_name(_source.intent.move.summon));
			room_enemies[| ds_list_size(room_enemies) - 1].turn_done = true; // acts from next turn (never counted in enemy_turns_remaining)
			enemies_left_this_combat++;
			
			//global.enemy_x = display_get_gui_width() / 2 + 650 + (enemies_left_this_combat*110);
			//enemy_x_offset = -460 + (enemies_left_this_combat*80);
			//enemy_y_offset = -90;

			for (var e = 0; e < ds_list_size(room_enemies); e++) {
				var enemy_data = room_enemies[| e].data;
				var enemy = room_enemies[| e];
	
				enemy.pos_x = global.enemy_x - 200 + (enemy_x_offset * e);
				enemy.pos_x_start = global.enemy_x - 200 + (enemy_x_offset * e);
				enemy.pos_y = global.enemy_y + (enemy_y_offset * e);
				enemy.pos_y_start = global.enemy_y + (enemy_y_offset * e);
				enemy.start_scale = 1.0 - ((enemies_left_this_combat-1) * 0.1);
				enemy.target_scale = 1.08 - ((enemies_left_this_combat-1) * 0.1);
				enemy.bar_scale = 1.0 - ((enemies_left_this_combat-1) * 0.2);
			}
		break;
	}
}


function spawn_floating_number(_target, _amount, _txt, _inst_color, _num_sign, _slot_number = -1, _number = -1) {
	// Spawn floating number
    var inst_x, inst_y;
	
	var offset_x = 30 * (sin(_number*30));
	var offset_y = (_number * 30);
	
    switch (_target) {
		
		case "player":
        inst_x = global.player_x + offset_x;
        inst_y = global.player_y + offset_y;
		break;
		
		case "slot":
		inst_x = slot_positions[| _slot_number].x + global.gui.action_tile_w/2 + random_range(-50, 50);
		inst_y = slot_positions[| _slot_number].y - 80 + random_range(-50, 50);
		break;
		
		case "bag":
		inst_x = 165;
		inst_y = 1000;
		break;
		
		default:
		inst_x = _target.pos_x;
		inst_y = _target.pos_y;
    }

	inst_x += sin(instance_number(oDamageText) * 30) * 40;
	inst_y += instance_number(oDamageText) * 20;
	
    var inst = instance_create_layer(inst_x, inst_y, "Instances", oDamageText);
	inst.txt = _txt;
    inst.amount = _amount;
    inst.color_main = _inst_color;
	inst.num_sign = _num_sign;
	
	return inst;
}

/// @param die_id  The instance ID of the dropped die
/// @param slot_index  The index of the hovered slot

/// @func slot_placement_check(_die_struct, _slot, _slot_i)
/// @desc The one placement rule. Says whether this die can go in this slot right now, what placing it would do,
///       and if not, why (shown to the player). Used by the slot highlight, the hover hint and apply_dice_to_slot.
/// @returns {struct} { ok, action, reason }
///          action: "claim" (an empty slot takes the die's type), "replace" (an Exclusive die clears a slot of
///          another type and claims it), "add" (joins the slot)
function slot_placement_check(_die_struct, _slot, _slot_i) {
	var _no = function(_reason) { return { ok: false, action: "", reason: _reason }; };
	var _yes = function(_action) { return { ok: true, action: _action, reason: "" }; };

	// coins are free to play; everything else needs a play left this turn
	if (die_play_cost(_die_struct) > 0 && dice_played + die_play_cost(_die_struct) > dice_allowed_per_turn) {
		if (die_play_cost(_die_struct) > 1 && dice_played < dice_allowed_per_turn) return _no("It needs 2 plays.");
		return _no("No plays left this turn. Coins are still free.");
	}

	// slots fill left to right: every slot before this one needs an action (a chained slot doesn't count)
	for (var j = 0; j < _slot_i; j++) {
		if (slot_is_locked(j)) continue;
		if (!slot_has_action(action_queue[| j])) return _no("Slots fill in order: slot " + string(j + 1) + " needs an action first.");
	}

	var _slot_empty = (_slot.possible_type == "None");
	var _slot_all = (_slot.possible_type == "All");
	var _die_neutral = (_die_struct.possible_type == "None");
	var _die_exclusive = die_has_keyword(_die_struct, "Exclusive");
	var _slot_exclusive = false;
	for (var i = 0; i < ds_list_size(_slot.dice_list); i++) {
		if (die_has_keyword(_slot.dice_list[| i], "Exclusive")) _slot_exclusive = true;
	}
	// rolled dice: any size of die can join a slot (there used to be a "d6 or bigger" rule, with coins let off it)

	// does the die share a type with the slot?
	var _matches = false;
	var _die_types = string_split(_die_struct.possible_type, " ");
	for (var n = 0; n < array_length(_die_types); n++) {
		if (string_pos(_die_types[n], _slot.possible_type)) _matches = true;
	}
	// (a Twofold die follows the same placing rules as any die: Jared, 2026-12-03)

	// an Exclusive die always takes the whole slot: whatever is in it is ejected, as its keyword says. (A slot built by
	// sacrificing neutral dice has no type yet but does hold dice, so "claim" alone left them in.)
	if (_die_exclusive && !_die_neutral && ds_list_size(_slot.dice_list) > 0) return _yes("replace");

	if (!_die_neutral) {
		if (_slot_empty) return _yes("claim");
		if (_slot_all) return _no("Coloured dice can't go in an 'All' slot.");
		if (_matches) {
			if (_die_exclusive) return _no("Exclusive dice need a slot to themselves.");
			if (_slot_exclusive) return _no("Nothing can join an Exclusive die.");
			return _yes("add");
		}
		if (_die_exclusive) return _yes("replace");
		return _no("Wrong type for this slot.");
	}

	// generic (neutral) dice join slots that already have a type, they can't start one (or build one: sacrifice_die)
	if (_slot_all) return _yes("add");
	if (_slot_empty) return _no("Generic dice can't start a slot.");
	if (_die_exclusive) return _no("Exclusive dice need a slot to themselves.");
	if (_slot_exclusive) return _no("Nothing can join an Exclusive die.");
	return _yes("add");
}

function apply_dice_to_slot(_die, _slot_i) {
    var die  = _die;
    var slot = action_queue[| _slot_i];

	// the same rule the highlight and hover hint use
	var check = slot_placement_check(die.struct, slot, _slot_i);
	var reject_dice = !check.ok;

	// a rejected drop says why, in the same words as the hover hint
	if (!check.ok) throw_error("Can't place here", check.reason);

	if (!check.ok && die_play_cost(die.struct) > 0 && dice_played + die_play_cost(die.struct) > dice_allowed_per_turn) {
		// out of plays: flash the dice-played counter
		dice_played_scale = 1.4;
		dice_played_color = c_red;
		return;
	}

	if (check.ok) {
		var sticky = die_has_keyword(die.struct, "sticky");
		var _was_empty = (ds_list_size(slot.dice_list) == 0);

		switch (check.action) {
			case "replace":
				// an Exclusive die clears out the slot (any type), then claims it
				eject_dice_in_slot(oCombat.action_queue[| _slot_i], oCombat.slot_positions[| _slot_i], true);
			// fall through to claim
			case "claim":
				// an empty slot becomes the die's type, and the die stays a turn (base)
				slot.current_action_type = die.struct.action_type;
				slot.possible_type = die.struct.possible_type;
				ds_list_add(slot.dice_list, clone_die(die.struct, sticky ? "sticky" : "base")); // a Sticky die that claims a slot stays an extra turn too
			break;

			case "add":
				// coloured dice stay a turn (base), neutral dice leave at the end of this one (temporary)
				var permanence = (die.struct.possible_type == "None") ? "temporary" : "base";
				if (sticky) permanence = "sticky";
				ds_list_add(slot.dice_list, clone_die(die.struct, permanence));

				// a multitype die adds any types the slot doesn't have yet
				var parts = string_split(die.struct.possible_type, " ");
				if (array_length(parts) > 1) {
					for (var i = 0; i < array_length(parts); i++) {
						if (string_pos(string(parts[i]), slot.possible_type) == 0) {
							slot.possible_type = string_concat(slot.possible_type, " ", parts[i]);
						}
					}
				}

				// rolled dice: the first die in an empty built slot (Attack/Block...) picks its type for the turn
				if (_was_empty && die.struct.action_type != "None" && string_pos(die.struct.action_type, slot.possible_type) > 0) {
					slot.current_action_type = die.struct.action_type;
				}
			break;
		}

		// rolled dice: it can be taken back this turn (combat_take_back), unless it has a "when played" effect of its own
		var _added = slot.dice_list[| ds_list_size(slot.dice_list) - 1];
		_added.played_turn = turn_count;
		_added.play_locked = die_has_effect_trigger(die.struct, "on_dice_played_to_slot");
		_added.built_slot = false; // played into a slot, not building one
		_added.revealed_turn = turn_count; // Mist: a die in a slot is face up, and stays so if it's taken back this turn

		// junk dissolves as it lands (it is thrown overboard): it never sits in the slot, so it can't be taken back and the
		// slot resolves without it. The play is still spent below, and its effects (none) fire from the hand die's struct.
		if (die_is_junk(die.struct) && check.action == "add") {
			ds_list_delete(slot.dice_list, ds_list_size(slot.dice_list) - 1);
			var _jx = device_mouse_x_to_gui(0), _jy = device_mouse_y_to_gui(0);
			particle_emit_later(_jx, _jy, "burst", make_color_rgb(150, 150, 155), 18);
			float_text(_jx, _jy - 50, "Overboard", c_white);
		}
	}

    //-----------------------------------------
    // Result
    //-----------------------------------------
    if (!reject_dice) {
		var played_data = {
			_slot: slot,
			_slot_num: _slot_i,
			_d_struct: die.struct,
			_slot_die: die.struct,
			dice_object: die,
			duplicate_die: false
		};
		
		particle_emit(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "burst", get_dice_color(die.struct.possible_type), 30);

		// "when played" effects fire once per die per turn: a die taken back and played again doesn't fire them twice
		var _first_play = !array_contains(played_uids, die.struct.uid);
		if (_first_play) {
			array_push(played_uids, die.struct.uid);
			combat_trigger_effects("on_dice_played_to_slot", played_data);
			run_stat_add("dice_played", 1);
			die.struct.statistics.times_played_this_combat++;
		} else {
			// keepsakes that read the queue (Single Focus) still work it out again
			runmanager_trigger_keepsakes("after_change_current_action", {});
		}

		if (played_data.duplicate_die) {
			var die_copy2 = clone_die(die.struct, "temporary");
			die_copy2.uid = global._die_uid_counter++; // a duplicate is its own die, so the two never answer for each other's rolls
			die_copy2.reset_at_end_combat = function(_dice) {
				ds_list_delete(global.dice_bag, ds_list_find_index(global.dice_bag, _dice));
			}
			ds_list_add(slot.dice_list, die_copy2);
		}
	
        add_feed_entry("You used a die!");
		dice_played += die_play_cost(die.struct);
		if (die_has_keyword(die.struct, "coin")) coins_played_this_turn++; // Purser's die (taken back: combat_die_to_hand)
		dice_played_scale = 1.2;
		dice_played_color = c_green;

		// a wooden clack, and an ink die's wet squelch over it (Jared, 2026-11-23)
		sfx_play(choose(soClack1, soClack2, soClack3, soClack4), AUDIO_GROUP.SFX, random_range(0.01, 0.05), (die.struct.action_type == "INTEL") ? 0.4 : 0.6);
		if (die.struct.action_type == "INTEL") sfx_play(soInk2, AUDIO_GROUP.SFX, random_range(0.01, 0.05), 0.8);
		
		instance_destroy(die);
    }
}

/// is_mouse_over_discard_button()
function is_mouse_over_discard_button() {
	// the discard pile, beside the draw bag bottom left (combat_discard_spot)
	var _s = combat_discard_spot();
	var _x1 = _s.x - sprite_get_xoffset(sDiceBag) * _s.s - 10, _y1 = _s.y - sprite_get_yoffset(sDiceBag) * _s.s - 10;
	var mx = device_mouse_x_to_gui(0), my = device_mouse_y_to_gui(0);
	return (mx > _x1 && mx < _x1 + sprite_get_width(sDiceBag) * _s.s + 20 && my > _y1 && my < _y1 + sprite_get_height(sDiceBag) * _s.s + 20);
}

/// @func combat_gain_ink(_amount)
/// @desc Ink straight into your pips, up to the most you can hold (it can't lift you past the cap, and never lowers ink
///       you already had above it). Returns what was added.
function combat_gain_ink(_amount) {
	if (!instance_exists(oCombat) || _amount <= 0) return 0;
	var _gain = max(0, min(_amount, intel_max() - oCombat.player_intel));
	oCombat.player_intel += _gain;
	return _gain;
}

/// @func combat_ink_pot()
/// @desc Where your inkwell sits in a fight (F403): just before the action queue, as it was before the ink tray (Jared,
///       2026-12-03), off the left end of the centred queue, a little bigger. { cx, cy, s, x1, y1, x2, y2 }: the pot's middle as draw_inkwell takes it, its scale, and
///       a box round the pot, quill and the number under it, which is its hover and click area and the tips' target.
function combat_ink_pot() {
	var _s = 1.25;
	var _cx = global.player_x + 150, _cy = global.player_y + 10;
	if (instance_exists(oCombat) && variable_instance_exists(oCombat, "aq_left")) { _cx = oCombat.aq_left - 66 * global.ui_scale; _cy = oCombat.aq_mid_y - 8; }
	return { cx: _cx, cy: _cy, s: _s, x1: _cx - 27 * _s, y1: _cy - 42 * _s, x2: _cx + 28 * _s, y2: _cy + 24 * _s + 40 };
}

/// @func combat_inkwell_pos()
/// @desc The middle of the inkwell (combat_ink_pot): float text and the start-of-turn pulse use it.
function combat_inkwell_pos() {
	var _p = combat_ink_pot();
	return { x: _p.cx, y: _p.cy };
}

/// @func draw_bag_spot()
/// @desc Where the draw bag's sprite is drawn (sDiceBag frame 0, origin bottom left) and its scale: smaller, bottom left,
///       in a fight (F403), with the discard bag below and right of it; full size elsewhere.
function draw_bag_spot() {
	var _gh = display_get_gui_height();
	if (room == rmCombat) return { x: 70, y: _gh - 100, s: 0.85 }; // out of the corner a little (2026-12-03)
	return { x: 60, y: _gh - 40, s: 1 };
}

/// @func draw_bag_centre()
/// @desc The middle of the draw bag as drawn (draw_bag_spot): where dealt dice come out and returning dice fly to.
function draw_bag_centre() {
	var _b = draw_bag_spot();
	return { x: _b.x + sprite_get_width(sDiceBag) * _b.s / 2, y: _b.y - sprite_get_height(sDiceBag) * _b.s / 2 };
}

/// @func combat_shuffle_effect(_n)
/// @desc The discard pile is shuffled back into the bag (deal_single_die): a burst at the pile, up to 8 dice flying out
///       of it in an arc and into the bag (look-only oDiceParticles: visual_only, so landing adds or discards
///       nothing), another burst as they land, and a shuffle sound.
function combat_shuffle_effect(_n) {
	var _s = combat_discard_spot();
	var _fx = _s.x + sprite_get_width(sDiceBag) * _s.s / 2, _fy = _s.y - sprite_get_height(sDiceBag) * _s.s / 2;
	var _bc = draw_bag_centre();
	var _tx = _bc.x, _ty = _bc.y;
	particle_emit(_fx, _fy, "burst", global.ui_col.rule, 24);
	repeat (min(8, max(1, _n))) {
		var _p = instance_create_layer(_fx + irandom_range(-14, 14), _fy + irandom_range(-10, 10), "Instances", oDiceParticle);
		_p.visual_only = true;
		_p.target_x = _tx;
		_p.target_y = _ty;
		_p.x_speed = random_range(-3.5, -1.5); // up and back toward the bag
		_p.y_speed = -irandom_range(9, 13);
		_p.die_struct = clone_die(global.discard_pile[| irandom(ds_list_size(global.discard_pile) - 1)], "");
		_p.color_main = get_dice_color(_p.die_struct.possible_type);
	}
	sfx_play(choose(soSmallRocks1, soSmallRocks2, soSmallRocks3, soSmallRocks4, soSmallRocks5), AUDIO_GROUP.SFX, random_range(0.01, 0.05), 0.5); // small rocks (Jared, 2026-11-23)
}

/// @func combat_discard_spot()
/// @desc Where the discard pile sits in a fight (its sprite's draw position, origin bottom left, and scale s): smaller,
///       below and right of the draw bag, bottom left (F403), so End Turn has the bottom right to itself. Spent
///       dice fly here.
function combat_discard_spot() {
	return { x: 212, y: display_get_gui_height() - 38, s: 0.7 };
}

function discard_dice(_die) {
    var die = _die;

    // --- 1. Determine which struct this die uses
    var die_struct;
    if (variable_instance_exists(die, "die_struct")) {
        die_struct = die.die_struct;
    } else {
        die_struct = die.struct;
    }

    // --- 2. Clone the struct before adding to discard pile
    var die_copy = clone_die(die_struct, "");
    die_clear_faces(die_copy); // rolled dice: it rolls fresh next time it's dealt

    // --- 3. Add to discard pile
    ds_list_add(global.discard_pile, die_copy);

    // --- 4. Cleanup visuals
    instance_destroy(die);

    // --- 5. Combat feed + reset state
    if (instance_exists(oCombat)) oCombat.is_discarding = false;
    //with (oCombat) add_feed_entry("You discarded a die!");
}

function add_dice_to_bag(_die) {
	var die = _die;

    // --- 1. Determine which struct this die uses
    var die_struct;
    if (variable_instance_exists(die, "die_struct")) {
        die_struct = die.die_struct;
    } else {
        die_struct = die.struct;
    }

    // --- 2. Clone the struct before adding to discard pile
    var die_copy = clone_die(die_struct, "");
    die_clear_faces(die_copy); // rolled dice: it rolls fresh next time it's dealt

    // --- 3. Add to discard pile
    ds_list_add(global.dice_bag, die_copy);

    // --- 4. Cleanup visuals
    instance_destroy(die);
}



/// @func sacrifice_die(_die)
/// @desc Rolled dice: a die dropped on the new-slot tile waits there (it uses a play, coins are free, and it can be taken
///       back) until enough dice on it (new_slot_min_dice) add up to new_slot_threshold. Then the slot is built (combat_try_build_slot).
function sacrifice_die(_die) {
	var _why_not = die_cant_build_slot_reason(_die.struct);
	if (_why_not != "") {
		throw_error("Can't build a slot", _why_not);
		return;
	}
	if (!combat_all_slots_have_action()) {
		throw_error("Fill your slots first", "Every slot needs an action first.");
		return;
	}
	if (die_play_cost(_die.struct) > 0 && dice_played + die_play_cost(_die.struct) > dice_allowed_per_turn) {
		dice_played_scale = 1.4;
		dice_played_color = c_red;
		throw_error("No plays left", "Coins are still free to play.");
		return;
	}
	dice_played += die_play_cost(_die.struct);
	if (die_has_keyword(_die.struct, "coin")) coins_played_this_turn++; // Purser's die
	dice_played_scale = 1.2;
	dice_played_color = c_green;

	var _copy = clone_die(_die.struct, "temporary");
	_copy.played_turn = turn_count; // it can be taken back until the slot is built (combat_take_back, slot -1)
	_copy.revealed_turn = turn_count; // Mist: face up on the tile
	_copy.play_locked = false;
	ds_list_add(global.sacrifice_list, _copy);

	particle_emit(_die.x, _die.y, "burst", _die.struct.color);
	var _ink = (_die.struct.action_type == "INTEL");
	instance_destroy(_die);
	// a wooden clack, and an ink die's wet squelch over it (Jared, 2026-11-23)
	sfx_play(choose(soClack1, soClack2, soClack3, soClack4), AUDIO_GROUP.SFX, random_range(0.01, 0.05), _ink ? 0.4 : 0.6);
	if (_ink) sfx_play(soInk1, AUDIO_GROUP.SFX, random_range(0.01, 0.05), 0.8);

	update_sacrificed_type_array();
	combat_try_build_slot();
}

/// @func die_cant_build_slot_reason(_die_struct)
/// @desc Why this die can't go on the new-slot tile, or "" if it can. A generic (neutral) die can't start a slot (B36,
///       Jared 2026-11-20), but once a coloured die is on the tile it can help build it (Jared, 2026-11-21).
function die_cant_build_slot_reason(_die_struct) {
	if (die_is_junk(_die_struct)) return "Junk can't build a slot.";
	if (_die_struct.possible_type == "None" && !new_slot_has_coloured()) return "Add a coloured die first.";
	return "";
}

/// @func new_slot_has_coloured()
/// @desc Is a coloured (non-generic) die waiting on the new-slot tile? A slot is only built with one (it gives the type).
function new_slot_has_coloured() {
	if (!ds_safe_exists(global.sacrifice_list, ds_type_list)) return false;
	for (var j = 0; j < ds_list_size(global.sacrifice_list); j++) if (global.sacrifice_list[| j].possible_type != "None") return true;
	return false;
}

/// @func new_slot_threshold()
/// @desc What the dice on the new-slot tile must add up to: 3 for slot 2, 6 for slot 3, 9 for slot 4..., plus
///       slot_cost_modifier in pips (Cursed Heart: -2). Never below 1.
function new_slot_threshold() {
	var _slot_number = ds_list_size(oCombat.action_queue) + 1;
	return max(1, 2 * (_slot_number - 1) + oCombat.slot_cost_modifier); // 2, 4, 6... pips (F193, Jared 2026-11-22)
}

/// @func new_slot_min_dice()
/// @desc How many dice the new-slot tile needs at least: 1 for slot 2, 2 for slot 3, 3 for slot 4...
function new_slot_min_dice() {
	return 1; // no dice minimum since the timeline (F193): just the pips
}

/// @func new_slot_total()
/// @desc What the dice on the new-slot tile add up to (their rolled numbers).
function new_slot_total() {
	var _t = 0;
	if (!ds_safe_exists(global.sacrifice_list, ds_type_list)) return 0;
	for (var j = 0; j < ds_list_size(global.sacrifice_list); j++) {
		var _d = global.sacrifice_list[| j];
		var _f = die_face_total(_d);
		if (_f == -1) { _t += ceil(_d.dice_value / 2); continue; } // a die that wasn't dealt (and so never rolled) counts half its size
		// the same bonus the die shows in hand (its own effect, Might, keepsakes: a 3+1 counts as 4); the tile's own-effect
		// reading can be higher when the effect depends on the slot, so the larger one counts (Jared, 2026-12-01)
		var _b = get_dice_output(_d, -1, -1, true, "player").keepsake_dice_bonus_amount;
		_t += _f + max(_b, die_tile_effect_amount(_d));
	}
	return _t;
}

/// @func die_tile_effect_amount(_die)
/// @desc What a die's own effect adds on the new-slot tile, worked out as if it were already in the slot it builds (the
///       last one), so a bonus counts the moment it's played (Jared, 2026-11-22: Kill coin's +2 counts toward the pips).
///       Only its own on_roll_die effect, on a read-only stand-in slot; an effect that needs a real slot adds nothing.
function die_tile_effect_amount(_die) {
	if (!instance_exists(oCombat) || !die_has_effect_trigger(_die, "on_roll_die")) return 0;
	var _n = ds_list_size(oCombat.action_queue);
	var _slot = { current_action_type: _die.action_type, possible_type: _die.possible_type, bonuses: [], dice_list: undefined };
	var _ctx = {
		previous_slot_action_type: (_n > 0) ? oCombat.action_queue[| _n - 1].current_action_type : "",
		action_type: _die.action_type, min_roll: 1 + _die.min_roll_bonus, max_roll: _die.dice_value,
		_d_amount: 0, _die_struct: _die, _slot: _slot, slot_num: _n, die_index: 0, die: _die,
		read_only: true, on_deal: false, roll_twice: false, repeat_followthrough: false, target: "player", weighting: ""
	};
	try {
		trigger_die_effects_single(_die, "on_roll_die", _ctx);
	} catch (_e) {
		return 0;
	}
	return is_real(_ctx._d_amount) ? _ctx._d_amount : 0;
}

/// @func combat_try_build_slot()
/// @desc Builds a new slot once enough dice on the tile (new_slot_min_dice) reach the threshold. Their "when sacrificed" effects fire now,
///       and they become the slot's first dice for this turn (locked in), so this turn it has their types. Like every
///       slot it's empty and untyped again after End Turn; what it keeps is its place, worth a bonus (slot_set_position_bonus).
function combat_try_build_slot() {
	if (ds_list_size(global.sacrifice_list) < new_slot_min_dice() || new_slot_total() < new_slot_threshold() || !combat_all_slots_have_action()) return;
	if (!new_slot_has_coloured()) return; // only generic dice left on it (the coloured one was taken back): it waits for one

	// it can be taken apart again this turn (combat_unbuild_slot) unless something that can't be undone fires: a die's
	// "when sacrificed" effect, or its "when played" one (builders count as played, F238)
	var _undo_ok = true;
	for (var j = 0; j < ds_list_size(global.sacrifice_list); j++) {
		var _sd = global.sacrifice_list[| j];
		if (die_has_effect_trigger(_sd, "on_sacrifice_die") || die_has_effect_trigger(_sd, "on_dice_played_to_slot")) _undo_ok = false;
	}
	var _bonus_before = dice_allowed_this_turn_bonus; // Shipwright's Draft adds a play: given back if it's taken apart

	combat_trigger_effects("on_new_slot_created", { slot_index: ds_list_size(action_queue) + 1 });

	// "when sacrificed" effects. They expect the die in hand (data.die.struct), so each gets a stand-in at the tile.
	var _tx = is_struct(new_tile_pos) ? new_tile_pos.x + new_tile_pos.w / 2 : gui_w / 2;
	var _ty = is_struct(new_tile_pos) ? new_tile_pos.y : gui_h / 2;
	var sacrifice_data = {};
	for (var j = 0; j < ds_list_size(global.sacrifice_list); j++) {
		var _d = global.sacrifice_list[| j];
		sacrifice_data = {
			die: { struct: _d, x: _tx, y: _ty, can_discard: false },
			_d_struct: _d,
			slot_index: ds_list_size(action_queue),
		};
		trigger_die_effects_single(_d, "on_sacrifice_die", sacrifice_data);
		runmanager_trigger_keepsakes("on_sacrifice_die", sacrifice_data);
		// given up to build the slot (F41): it bursts in its colour and embers rise off the new tile
		particle_emit_later(_tx, _ty + 60, "burst", get_dice_color(_d.possible_type), 14);
		particle_emit_later(_tx, _ty + 60, "rise", global.color_gold, 8);
	}

	screen_shake(3); // the new slot thuds into place
	sfx_play(choose(soRubble1, soRubble2, soRubble3, soRubble4), AUDIO_GROUP.SFX, random_range(0.01, 0.05), 0.35); // with rubble (Jared, 2026-11-23)
	// untyped like every slot (it resets each turn); this turn its types come from the dice in it (slot_recompute_types)
	var _new_slot = combat_new_slot("None");
	slot_set_position_bonus(_new_slot, ds_list_size(action_queue));
	_new_slot.built_turn = turn_count;
	_new_slot.undo_ok = _undo_ok;
	_new_slot.draft_bonus = dice_allowed_this_turn_bonus - _bonus_before;
	var _first_type = "";

	// the dice that built it become its first dice and act this turn (discarded at End Turn like the rest). Taking one
	// back takes the slot apart (combat_unbuild_slot), if nothing irreversible fired. The first coloured one picks its type.
	for (var j = 0; j < ds_list_size(global.sacrifice_list); j++) {
		var _src = global.sacrifice_list[| j];
		var _in = clone_die(_src, (_src.possible_type == "None") ? "temporary" : "base");
		_in.played_turn = turn_count;
		_in.play_locked = !_undo_ok;
		_in.built_slot = true;
		ds_list_add(_new_slot.dice_list, _in);
		if (_first_type == "" && _src.action_type != "None") _first_type = _src.action_type;
	}
	slot_recompute_types(_new_slot);
	if (_first_type != "" && string_pos(_first_type, _new_slot.possible_type) > 0) _new_slot.current_action_type = _first_type;
	ds_list_clear(global.sacrifice_list);
	update_sacrificed_type_array();
	ds_list_add(action_queue, _new_slot);

	// the dice that built it count as played (F238, Jared 2026-11-23): building uses a play, so "when played" effects
	// fire for each, keepsakes and their own (once a turn per die, as for any play). Lead Line fires a die's own once more.
	var _builders = ds_list_size(_new_slot.dice_list);
	var _slot_num = ds_list_size(action_queue) - 1;
	for (var j = 0; j < _builders; j++) {
		var _b = _new_slot.dice_list[| j];
		if (array_contains(played_uids, _b.uid)) continue;
		array_push(played_uids, _b.uid);
		var _bd = {
			_slot: _new_slot,
			_slot_num: _slot_num,
			_d_struct: _b,
			_slot_die: _b,
			dice_object: { struct: _b, x: _tx, y: _ty, can_discard: false }, // a stand-in at the new slot (the die has no instance now)
			duplicate_die: false
		};
		combat_trigger_effects("on_dice_played_to_slot", _bd);
		runmanager_trigger_keepsakes("on_builder_played", _bd); // Lead Line
		run_stat_add("dice_played", 1);
		_b.statistics.times_played_this_combat++;
		if (_bd.duplicate_die) {
			var _copy = clone_die(_b, "temporary");
			_copy.uid = global._die_uid_counter++;
			_copy.built_slot = false;
			_copy.reset_at_end_combat = function(_dice) {
				ds_list_delete(global.dice_bag, ds_list_find_index(global.dice_bag, _dice));
			}
			ds_list_add(_new_slot.dice_list, _copy);
		}
	}

	combat_trigger_effects("after_new_slot_created", sacrifice_data);
	particle_emit(_tx, _ty + 60, "burst", c_white, 30); // the new slot takes the tile's place
}

function update_sacrificed_type_array() {
	type_array = [];
	// Build unique types from global.sacrifice_list (as before)
	for (var s = 0; s < ds_list_size(global.sacrifice_list); s++) {
		var die_struct = global.sacrifice_list[| s];
			
		var poss_types = string_split(die_struct.possible_type, " ");
		var total = array_length(poss_types);
			
		for (var t = 0; t < total; t++) {
			if (!array_contains(type_array, poss_types[t])) {
				array_push(type_array, poss_types[t]);
				//show_debug_message("Possible slot types for last slot: "+string(total));
				//show_debug_message("Possible type size "+string(ds_list_size(global.sacrifice_list)));
				//show_debug_message("Sacrifice list size "+string(ds_list_size(global.sacrifice_list)));
			}
		}
	}
}

/// @func get_slot_stats(_slot, _num)
/// @desc Returns a struct with the live amount and highest value of all dice in this slot.
function get_slot_stats(_slot, _num) {
    var low = 0;
    var high = 0;
    var total_amount = 0;
    var _highest_value = 0;
    var _highest_value_base = 0;
	var different = false;

    for (var i = 0; i < ds_list_size(_slot.dice_list); i++) {
        var die_struct = _slot.dice_list[| i];
		var die_base = die_struct.permanence == "base" ? true : false;
		
		var dice_values = get_dice_output(die_struct, _num, i, true, "player"); // its place in the slot (Repeater Rail counts it)
		
		// rolled dice: a die that has rolled counts its number, so the slot shows an exact total
		var _face = die_face_total(die_struct, dice_values.min_roll, dice_values.max_roll);
		low += ((_face != -1) ? _face : dice_values.min_roll) + dice_values.keepsake_dice_bonus_amount;
		high += ((_face != -1) ? _face : dice_values.max_roll) + dice_values.keepsake_dice_bonus_amount;
		
		total_amount += die_struct.dice_amount; // every die counts, generic ones too (B36: the old "None!" check was always true)
		
		if (i > 0 && _highest_value != die_struct.dice_value) different = true; // set to true if there are different types
        _highest_value = max(_highest_value, die_struct.dice_value);
		
		if (die_base) {
			_highest_value_base = max(_highest_value_base, die_struct.dice_value);
		}
    }

    var _low = low + slot_total_bonus(_slot, total_amount), _high = high + slot_total_bonus(_slot, total_amount);
    // a rotten slot (Rot) shows half its total, as it will deal
    if (instance_exists(oCombat) && _num == oCombat.bound_slot) { _low = floor(_low / 2); _high = floor(_high / 2); }

    return {
        low_roll: _low, // used for displaying the minimum roll of this slot
        high_roll: _high, // used for displaying the maximum roll of this slot
        amount: total_amount, // used for displaying the number of dice in this slot
        highest_value: _highest_value, // used for displaying the highest value dice in this slot -- we need to fix for 1d6 + 1d4, right now it shows as 2d6
		highest_value_base: _highest_value_base,
		differing_types: different
    };
}

/// @func draw_action_type_bars(_x, _y, _width, _types)
/// @desc Draw horizontal color bars for an array/list of action types.
/// @param _x        left coordinate
/// @param _y        top coordinate
/// @param _width    total width available for the bars
/// @param _types    array or ds_list of action type strings (e.g. ["ATK", "HEAL"])

/// @function draw_action_type_bars(_x, _y, _width, _types, _current_type)
/// @desc Draws colored bars for available action types. Highlights the current type.

function draw_action_type_bars(_x, _y, _width, _types, _current_type)
{
    var xx = _x;
    var yy = _y;
    var w = _width;
    var current_type = _current_type;

    // Default bar height
    var base_h = 12;
    var types = _types;

    // --- Detect and convert ds_list safely ---
    if (is_real(types) && ds_safe_exists(types, ds_type_list)) {
        var arr = array_create(ds_list_size(types));
        for (var i = 0; i < ds_list_size(types); i++) {
            arr[i] = types[| i];
        }
        types = arr;
    }

    // --- Safety: handle empty or "None" ---
    if (array_length(types) == 0 || (array_length(types) == 1 && types[0] == "None")) {
        types = ["None"];
    }

    var count = array_length(types);
    var bar_w = w / (count + 1);

    for (var i = 0; i < count; i++) {
        var type = types[i];
		var outline = false;

        // Color by type
        var col = get_dice_color(type);
		var index = 0;
		switch (type) {
			case "ATK": index = 1; break;
			case "BLK": index = 2; break;
			case "HEAL": index = 3; break;
			case "INTEL": index = 4; break;
		}

        // ✅ If this type matches the current slot type, make it taller
        if (type == current_type && current_type != "None") {
            outline = true;
        }

        var bar_x1 = xx + ((i+1) * bar_w);

        draw_set_color(col);
		draw_sprite_ext(sPossibleIcons, index, bar_x1, yy, 1, 1, 0, col, 1);
    }
}


/// @function can_place_dice_in_slot(_die_struct, _slot, _num)
/// @returns {bool} whether the slot highlights as a place this die can go: the same rule placing uses
function can_place_dice_in_slot(_die_struct, _slot, _num) {
	return slot_placement_check(_die_struct, _slot, _num).ok;
}

/// @function win_fight();
function win_fight() {
	
	if (!combat_end_effects_triggered) {
		var combat_end_data = {
		};
	
		combat_trigger_effects("on_combat_end", combat_end_data);
		
		combat_end_effects_triggered = true;
		
		// trigger bounty check
		if (oRunManager.active_bounty != undefined && oWorldManager.current_node_type == NODE_TYPE.ELITE) {
			if (!oRunManager.active_bounty.condition.failed) {
				oRunManager.active_bounty.complete = true;
			}
			
			var active_bounty_index = ds_list_find_index(oWorldManager.elite_list_before_bounty, oRunManager.active_bounty.elite_encounter);
			//show_debug_message("active bounty index: " + string(active_bounty_index));
			ds_list_delete(oWorldManager.elite_list_before_bounty, active_bounty_index);
			ds_list_copy(oWorldManager.possible_elites, oWorldManager.elite_list_before_bounty);
			ds_list_clear(oWorldManager.elite_list_before_bounty);
		}
		
		discard_dice_in_play(true);
		
		// --- Return discarded dice to bag ---
		// dice that went overboard this fight come back (F241)
		for (var i = 0; i < array_length(overboard_dice); i++) ds_list_add(global.dice_bag, overboard_dice[i]);
		overboard_dice = [];
		if (ds_safe_exists(global.discard_pile, ds_type_list)) {
		    for (var i = 0; i < ds_list_size(global.discard_pile); i++) {
		        var discard_die = global.discard_pile[| i];
		        ds_list_add(global.dice_bag, clone_die(discard_die, ""));
		    }
		    ds_list_clear(global.discard_pile);
		}

		// When dice used to stay in slots, we did the below
		// --- Return historically sacrificed dice to bag ---
		//if (ds_safe_exists(global.sacrifice_history, ds_type_list)) {
		//    for (var j = 0; j < ds_list_size(global.sacrifice_history); j++) {
		//        var sac_die = global.sacrifice_history[| j];
		//        ds_list_add(global.dice_bag, clone_die(sac_die, ""));
		//    }
		//    ds_list_clear(global.sacrifice_history);
		//}
		
		// The new method for retrieving die is to eject all repeatedly until there are no dice left, then just return the sacrifice list die back to the bag
		if (ds_safe_exists(global.sacrifice_list, ds_type_list)) {
		    for (var j = 0; j < ds_list_size(global.sacrifice_list); j++) {
		        var sac_die = global.sacrifice_list[| j];
		        ds_list_add(global.dice_bag, clone_die(sac_die, ""));
		    }
		    ds_list_clear(global.sacrifice_list);
		}
	}
			
	if (!show_rewards && combat_end_effects_triggered) {
		combat_purge_junk(); // Seaweed and Embers never outlast the fight
		// once per fight won, for the end-of-voyage summary
		run_stat_add("fights_won", 1);
		if (oWorldManager.current_node_type == NODE_TYPE.ELITE) run_stat_add("elites_won", 1);
		if (oWorldManager.current_node_type == NODE_TYPE.BOSS) run_stat_add("bosses_won", 1);
		balance_fight_end("won"); // F423 testing only

		// pop up rewards screen - dice reward - offered 3 dice, choose 1 to keep and credits
		reward_dice_options = ds_list_create();
		reward_consumable_options = ds_list_create();
		reward_keepsake_options = ds_list_create();
		
		if (oWorldManager.current_node_type == NODE_TYPE.BOSS) {
			generate_dice_rewards(reward_dice_options, global.master_dice_list, 3, "rare"); // a boss always pays in rare dice (Jared, 2026-11-20)
		} else if (oWorldManager.current_node_type != NODE_TYPE.ALIGNMENT) {
			generate_dice_rewards(reward_dice_options, global.master_dice_list, 3 );
		} else {
			generate_dice_rewards(reward_dice_options, global.alignment_dice_list, 2 );
			// the generator shuffles: keep Holy first, Unholy second every time
			if (ds_list_size(reward_dice_options) == 2 && reward_dice_options[| 0].name == "Unholy die") {
				var _first_alignment = reward_dice_options[| 0];
				reward_dice_options[| 0] = reward_dice_options[| 1];
				reward_dice_options[| 1] = _first_alignment;
			}
		}
			
		repeat(3 + all_enemies_spared) ds_list_add(reward_scale, 0.1);

		// items on offer grow with the chapter (Jared, 2026-11-24): chapter 1 choose 1 of 2, chapter 2 choose 2 of 3,
		// chapter 3 choose 2 of 4
		// a chapter's boss pays like the next chapter's fights (Jared, 2026-11-24): from the end of chapter 1, 3 options
		var _item_ch = clamp(oWorldManager.chapter + ((oWorldManager.current_node_type == NODE_TYPE.BOSS) ? 1 : 0), 1, 3);
		reward_item_picks = (_item_ch == 1) ? 1 : 2;
		var _item_n = _item_ch + 1;
				
		if (oWorldManager.current_node_type == NODE_TYPE.ELITE || oWorldManager.current_node_type == NODE_TYPE.BOSS) {
			// bosses pay out from their own keepsake list
			var _keepsake_pool = (oWorldManager.current_node_type == NODE_TYPE.BOSS) ? global.boss_keepsake_list : global.rollable_keepsake_list;
			generate_keepsake_rewards(reward_keepsake_options, _keepsake_pool, 3);
			ds_list_add(reward_list, "keepsakes");
			ds_list_add(reward_list, "dice");
			// a boss's items are rare cores; an elite's, any items
			if (oWorldManager.current_node_type == NODE_TYPE.BOSS) generate_item_rewards(reward_consumable_options, global.master_item_list, _item_n, "core", "rare");
			else generate_item_rewards(reward_consumable_options, global.master_item_list, _item_n);
			ds_list_add(reward_list, "consumables");
		} else {
			// Show dice every combat, show consumables at a 40% chance, gaining 10% chance every time they don't appear, losing 10% when they do.
			ds_list_add(reward_list, "dice");
			
			// Add consumables starting at a chance
			var con_chance = irandom_range(1, 100);

			// Show rewards if we meet the chance, and always show if we have the dutchman event taken, or we spared all enemies
			if (con_chance <= oRunManager.show_consumables_chance || oRunManager.dutchman_taken || all_enemies_spared) {
				generate_item_rewards(reward_consumable_options, global.master_item_list, _item_n);
				ds_list_add(reward_list, "consumables");
				oRunManager.show_consumables_chance = max(10, oRunManager.show_consumables_chance - 30);
			} else {
				// each fight without an item reward makes one likelier: +20%, nudged by luck (B162: this read
				// 20 * round((luck - 50) / 2), which is 0 at normal luck, so after the first item reward none came again)
				oRunManager.show_consumables_chance = min(100, oRunManager.show_consumables_chance + 20 + round((global.player_luck - 50) / 2));
			}
		}
			
		
	}
		
	show_rewards = true;
		
	if (rewards_all_taken) {
		// wait for all rewards to be taken and/or button skipped and then fade transition back to the main room
		room_goto(rmMap);
	}
}

/// @function slot_total_faces(_slot)
/// @desc A slot's faces: every die's dice_value times dice_amount, summed (2d6 = 12, 3d4 = 12, 1d12 = 12).
function slot_total_faces(_slot) {
	var _faces = 0;
	for (var i = 0; i < ds_list_size(_slot.dice_list); i++) {
		var _d = _slot.dice_list[| i];
		_faces += _d.dice_value * _d.dice_amount;
	}
	return _faces;
}

/// @function action_name_tier(_faces, _tiers)
/// @desc The first name in _tiers ([[most faces, name], ...] in rising order) that _faces fits under; past the last tier it
///       keeps the last name, so a huge slot is never left without one.
function action_name_tier(_faces, _tiers) {
	for (var i = 0; i < array_length(_tiers); i++) {
		if (_faces <= _tiers[i][0]) return _tiers[i][1];
	}
	return _tiers[array_length(_tiers) - 1][1];
}

/// @function get_action_name(_slot, _num);
/// @desc The move a slot plays, named from its action and its total faces (slot_total_faces), so 2d6, 3d4 and 1d12 share
///       a tier. Every slot with dice gets a name; the top tier takes everything above it.
function get_action_name(_slot, _num) {
	var action_type = _slot.current_action_type;
	var _faces = slot_total_faces(_slot);
	
	switch (action_type) {
		case "All":
			return "Empty";
		
		case "ATK":
			return action_name_tier(_faces, [
				[4, "Quick Slash"], [6, "Pistol Shot"], [8, "Twin Strike"], [12, "Volley Fire"], [16, "Broadside\nBarrage"],
				[20, "Flurry\nof Blades"], [24, "Cannon\nBombardment"], [32, "Captain's\nWrath"], [40, "Armada\nOnslaught"],
				[52, "Kraken's\nFury"], [68, "Maelstrom"], [9999, "Wrath of\nthe Deep"]
			]);
		
		case "BLK":
			return action_name_tier(_faces, [
				[4, "Sidestep"], [6, "Brace"], [8, "Deflect"], [12, "Hold\nthe Line"], [16, "Iron\nDefense"],
				[20, "Anchor Down"], [24, "Blockade"], [32, "Steel Wall"], [40, "Barricade"],
				[52, "Unbreakable"], [68, "Iron Hull"], [9999, "Fortress\nShip"]
			]);
		
		case "HEAL":
			return action_name_tier(_faces, [
				[4, "Bandage\nWound"], [6, "Swig of Rum"], [8, "Rally\nthe Crew"], [16, "Fair Winds"],
				[32, "Siren's\nSong"], [9999, "Second Wind"]
			]);
		
		case "INTEL":
			return action_name_tier(_faces, [
				[4, "Sleuth"], [6, "Gather ink"], [8, "Build a case"], [16, "Chart\nthe Waters"],
				[32, "Read\nthe Stars"], [9999, "Master\nNavigator"]
			]);
	}
	return "No action";
}

function discard_dice_in_play(_all = false) {
	
	// only when there are dice to leave unused: it runs every Step while the round resolves (B163: Lantern fired every frame)
	if (instance_number(oDice) > 0) runmanager_trigger_keepsakes("on_not_used", {});
	
	with (oDice) {
		if (can_discard || _all) {
		    // Cache everything before we destroy the dice
		    var start_x = x;
		    var start_y = y;
		    var d_struct = struct; // local reference to the die’s struct
		
			if (room == rmCombat) {
				trigger_die_effects_single(d_struct, "on_not_used", {});
				// an Ember left in your hand when the turn ends burns you (scEnemyRules junk dice)
				if (!_all && die_has_keyword(d_struct, "Ember")) {
					global.player_hp = max(0, global.player_hp - 3);
					spawn_floating_number("player", 3, -1, c_red, -1, -1, 0);
					run_stat_add("damage_taken", 3);
					balance_add("taken", 3);
				}
			}

		    // Pick color by action type
		    var col = get_dice_color(d_struct.possible_type);

		    // --- Spawn a particle before destroying the dice instance ---
		    var p = instance_create_layer(start_x, start_y, "Instances", oDiceParticle);

		    // Assign particle data BEFORE destroying the dice
		    p.die_struct = clone_die(d_struct, d_struct.permanence);
		    p.color_main = col;
			if (room == rmCombat) {
			    p.target_x = combat_discard_spot().x;  // the discard pile
			    p.target_y = combat_discard_spot().y - 40;
			} else {
				p.target_x = 60;
				p.target_y = 1040;
			}

		    // Finally destroy the dice instance
		    instance_destroy();
		}
	}
}

/// @func combat_trigger_effects(_event, _ctx, [_filter])
function combat_trigger_effects(_event, _ctx, _filter = "all") { // filter to either "player", a specific enemy, or "all"

    // 1) dice effects	
	if (room == rmCombat) {
		if (!variable_struct_exists(_ctx, "_die_struct")) {
			dice_trigger_effects(_event, _ctx);
		} else {
			trigger_die_effects_single(_ctx._die_struct, _event, _ctx)
		}
	}
   
	if (_filter == "player" || _filter == "all") {
		runmanager_trigger_keepsakes(_event, _ctx);
		
        // When checking player debuffs, the player is the owner
        _ctx.owner = "player"; 
        trigger_debuff_list(global.player_debuffs, _event, _ctx);
    }
		
	if (_filter != "player") {
        if (room == rmCombat) {
            for (var e = 0; e < ds_list_size(oCombat.room_enemies); e++) {
                var enemy = oCombat.room_enemies[| e];
                
                // CRITICAL: Set the owner to the specific enemy instance
                // This allows the debuff to know exactly who it is sitting on.
                _ctx.owner = enemy; 
                _ctx.owner_index = e;
                trigger_debuff_list(enemy.debuffs, _event, _ctx);
            }
        }
    }
	
	// 5) bounty conditions
	trigger_bounty(_event, _ctx);
}

function trigger_debuff_list(_list, _event, _ctx) {
    for (var i = ds_list_size(_list) - 1; i >= 0 ; i--) {
        var inst = _list[| i];
        var debuff = inst.template; 

        for (var e = 0; e < array_length(debuff.effects); e++) {
            var eff = debuff.effects[e];

            if (eff.trigger == _event && is_callable(eff.modify)) {
                // Attach the actual instance to the context
                _ctx.debuff = inst; 
                
                // Directly call the function
                eff.modify(_ctx);
			}
        }
		
		// Count down once per debuff (not once per effect), after its effects have fired
		if (debuff.removal_event == _event && !inst.permanent) {
			
			// Debuffs flagged remove_next_turn skip their first countdown, so they last through the following turn
			if (!inst.remove_next_turn) {
				inst.remaining--;
			}
			
			// Remove any debuffs which duration reaches zero
			if (inst.remaining <= 0) {
				// look the instance up again, an effect above may have added to this list
				var _index = ds_list_find_index(_list, inst);
				if (_index != -1) ds_list_delete(_list, _index);
			}
		}
    }
}

function eject_dice_in_slot(_slot, _slot_pos, _all) {
	
	var j = 0;
	while (j < ds_list_size(_slot.dice_list)) {
		var die = _slot.dice_list[| j];		
		die.rolled_value = -1;

		if (string_pos("temporary", die.permanence) > 0 || (die_has_keyword(die, "Loose")) || _all == true) {
				
			// Clean up sacrifice history
			if (ds_safe_exists(global.sacrifice_history, ds_type_list)) {
				for (var s = ds_list_size(global.sacrifice_history) - 1; s >= 0; s--) {
					var die_struct = global.sacrifice_history[| s];

					if (is_struct(die_struct)) {
						ds_list_delete(global.sacrifice_history, s);
					}
				}
			}
					
			// Use stored GUI coords for particle spawn
			var start_x = _slot_pos.x + (_slot_pos.w / 2);
			var start_y = _slot_pos.y + (_slot_pos.h / 2);

			// Spawn particle
			var p = instance_create_layer(start_x, start_y, "Instances", oDiceParticle);
			p.target_x = combat_discard_spot().x;  // the discard pile
			p.target_y = combat_discard_spot().y - 40;
			p.color_main = die.color;

			// Clone the die struct so the particle has its own independent copy
			p.die_struct = clone_die(die, "");

			// Overboard (F241): when its slot resolves at the end of the round (not when a slot is emptied by an effect,
			// _all), the die goes over the side for the rest of the fight: it sinks off the bottom of the screen with a
			// splash of bubbles instead of going to the discard pile, and comes back to the bag after the fight
			if (!_all && room == rmCombat && instance_exists(oCombat) && die_has_keyword(die, "Overboard")) {
				var _gone = clone_die(die, "");
				die_clear_faces(_gone);
				array_push(oCombat.overboard_dice, _gone);
				p.visual_only = true;
				p.target_x = start_x + irandom_range(-40, 40);
				p.target_y = display_get_gui_height() + 120;
				sfx_play(choose(soBubbles1, soBubbles2, soBubbles3), AUDIO_GROUP.SFX, 0.1, 0.6);
				add_feed_entry(string(die.name) + " went overboard.");
			}
		
			var _context = {
				_ejected_die: die,
				_ejected_slot: _slot,
				_ejected_slot_pos_x: start_x,
				_ejected_slot_pos_y: start_y,
			}
		
			combat_trigger_effects("on_dice_ejected", _context);

			// Remove from slot
			ds_list_delete(_slot.dice_list, j);
		} else {
			j++;
		}
	}
	
	for (var d = 0; d < ds_list_size(_slot.dice_list); d++) {
		var die = _slot.dice_list[| d];
		// (a Twofold die adds its type like any die, so the slot can be switched to it: Jared, 2026-12-03)

		// only add new unique types
		var parts = string_split(die.possible_type, " ");
		var total = array_length(parts);

		for (var p = 0; p < total; p++) {
			if (string_pos(string(parts[p]), _slot.possible_type) > 0) {
			} else {
				if (_slot.possible_type == "") {
					_slot.possible_type = parts[p];
					//show_debug_message(string(i)+" slot, setting possible type to "+string(parts[p]));
				} else {
					_slot.possible_type = string_concat(_slot.possible_type, " ", parts[p]);
					//show_debug_message(string(i)+" slot, adding possible types"+string(parts[p]));
				}
			}
		}	
	}
			
	if (ds_list_size(_slot.dice_list) == 0) {
		_slot.possible_type = "None";
	}
						
	// change the type if this action type isn't contained within the possible type
	if (_slot.possible_type != "") {
		//show_debug_message(string(i)+" slot possible type is not empty");
		if (!string_pos(_slot.current_action_type, _slot.possible_type)) {
			var parts = string_split(_slot.possible_type, " ");
			var total = array_length(parts);
				
			_slot.current_action_type = parts[0];
			//show_debug_message(string(i)+" slot resetting action type to "+string(parts[0]));
		}
	}
}

function add_enemy_to_fight(_enemy) {
	// Every enemy in a fight gets its own copy of its data and moves, so changes made mid-fight
	// (Shiny Scales, Stunned, used-up triggers) never reach other enemies or later fights
	_enemy = enemy_copy_for_fight(_enemy);
	enemy_apply_attack_boost(_enemy);
	// a small random range on health (Jared, 2026-11-28), so a kill turn can't be memorised. The fight's own seed (oCombat Create) keeps a reload the same.
	if (_enemy.max_hp >= 10) {
		_enemy.max_hp += irandom_range(-ENEMY_HP_JITTER, ENEMY_HP_JITTER);
		_enemy.current_hp = _enemy.max_hp;
	}
	// an alignment fight's enemy has at least 30 HP (Jared, 2026-11-24): you choose to spare or kill what's left
	if (instance_exists(oWorldManager) && oWorldManager.current_node_type == NODE_TYPE.ALIGNMENT && _enemy.max_hp < 30) {
		_enemy.max_hp = 30;
		_enemy.current_hp = 30;
	}
	
	var _rand_move = irandom(ds_list_size(_enemy.moves) - 1);
	
	enemy_template = {
		data: _enemy,
		intent: {
			move: _enemy.moves[| _rand_move],
			rolls: [],			// the move's dice, rolled when the intent is set (enemy_set_intent)
alpha: 0,
			start_scale: 0.5625,	// 25% smaller than it was (Jared, 2026-12-02)
			scale: 0.25,	
			text: "",
			color: c_white,
		},
		turns_since_last_block: 1,
		move_number: -1,
move_history: ds_list_create(),
		max_hp: _enemy.max_hp,
		hp: _enemy.current_hp, // debug_mode ? 1 : _enemy.current_hp,
		hp_display: _enemy.current_hp,
		block_amount: _enemy.starting_block,
		alpha: 1.0,
		dead: false,
		looted: false,
		turn_done: false,
		pos_x: global.enemy_x - (gui_w * 0.1) + (enemy_x_offset * ds_list_size(room_enemies)),
		pos_x_start: global.enemy_x - (gui_w * 0.1) + (enemy_x_offset * ds_list_size(room_enemies)),
		pos_y: global.enemy_y + (enemy_y_offset * ds_list_size(room_enemies)),
		pos_y_start: global.enemy_y + (enemy_y_offset * ds_list_size(room_enemies)),
		start_scale: 1.0 - ((enemies_left_this_combat-1) * 0.1),
		target_scale: 1.08 - ((enemies_left_this_combat-1) * 0.1),
		scale: 0.8,
		info_alpha: 1.0,
		bar_scale: 1.0 - ((enemies_left_this_combat-1) * 0.2),
		debuffs: ds_list_create(),
		taken_damage_this_turn: false,
		keep_block_between_turns: false,
		phase_index: 0, // which bar of a phased boss (enemy_try_next_phase)
		alignment_choices_shown: false, // have we shown them their alignment choices yet
		alignment_choice: "", // have they picked to either kill or spare
		alignment_option_btn_1_scale: 1,
		alignment_option_btn_2_scale: 1,
		spared: false,	// for alignment fights
		killed: false,	// for alignment fights
		
	}
	
	if (enemy_template.data.passive != undefined) {
		apply_buff(enemy_template, enemy_template.data.passive, enemy_template.data.passive.duration, enemy_template.data.passive.amount, false, { source: enemy_template, index: -1 }, true );
	}
	
	ds_list_add(room_enemies, enemy_template);
	array_push(fight_enemy_records, enemy_template); // kept for clean up, even after the enemy leaves room_enemies
}


function define_combat_ui_sizes() {
	aq_tile_w = 140; // size of an action queue tile, needed to be declared here to reposition enemies in fights. 140 is the default value

	global.enemy_x = (1600 * global.ui_scale) + (enemies_left_this_combat * (100 * global.ui_scale));
	global.enemy_y = 668 * global.ui_scale; // raised (UI rework), then 30 px back down with the tray (2026-12-03); the queue stays put
	global.player_x = 355 * global.ui_scale - (25 * global.ui_scale);
	global.player_xstart = global.player_x;
	global.player_y = global.enemy_y;

	enemy_x_offset = -460 + (enemies_left_this_combat*80);
	enemy_y_offset = -90;
}

// =====================================================================
// SLOT BONUSES
// A slot's flat bonuses are kept as separate entries, each tagged with where it came from, so keepsakes
// and items can't overwrite or undo each other. A bonus applies to every die in the slot ("each") unless
// its description says otherwise ("first", only the first die, like a slot's place bonus).
// slot.bonus_amount is the "each" total and slot.first_die_bonus the "first" total, kept up to date by
// these functions and read by the rest of the game. Never write them directly.
// =====================================================================

/// @desc Add a bonus to a slot. Bonuses from the same source with the same lifetime stack into one.
/// @param _source  shown to the player in the slot's bonus breakdown, so use the keepsake or item name
/// @param _turns   rounds it lasts (1 = until the end of this round), or -1 for the rest of the fight
/// @param _scope   "each" (every die in the slot) or "first" (only the first die)
function slot_add_bonus(_slot, _source, _amount, _turns, _scope = "each") {
	for (var i = 0; i < array_length(_slot.bonuses); i++) {
		var _bonus = _slot.bonuses[i];
		if (_bonus.source == _source && _bonus.turns == _turns && _bonus.scope == _scope) {
			_bonus.amount += _amount;
			slot_refresh_bonus(_slot);
			return;
		}
	}
	array_push(_slot.bonuses, { source: _source, amount: _amount, turns: _turns, scope: _scope });
	slot_refresh_bonus(_slot);
}

/// @desc Set a source's bonus to exactly this amount, replacing what that source gave before.
///       For bonuses that depend on how the queue looks right now (Single Focus).
function slot_set_bonus(_slot, _source, _amount, _scope = "each") {
	slot_remove_bonus(_slot, _source);
	if (_amount != 0) array_push(_slot.bonuses, { source: _source, amount: _amount, turns: -1, scope: _scope });
	slot_refresh_bonus(_slot);
}

/// @desc Remove every bonus from this source.
function slot_remove_bonus(_slot, _source) {
	for (var i = array_length(_slot.bonuses) - 1; i >= 0; i--) {
		if (_slot.bonuses[i].source == _source) array_delete(_slot.bonuses, i, 1);
	}
	slot_refresh_bonus(_slot);
}

/// @desc End of round: count down timed bonuses and drop the ones that have run out.
function slot_tick_bonuses(_slot) {
	for (var i = array_length(_slot.bonuses) - 1; i >= 0; i--) {
		var _bonus = _slot.bonuses[i];
		if (_bonus.turns == -1) continue;
		_bonus.turns--;
		if (_bonus.turns <= 0) array_delete(_slot.bonuses, i, 1);
	}
	slot_refresh_bonus(_slot);
}

/// @desc Recalculate slot.bonus_amount (every die) and slot.first_die_bonus (first die only) from its bonuses.
function slot_refresh_bonus(_slot) {
	var _each = 0;
	var _first = 0;
	for (var i = 0; i < array_length(_slot.bonuses); i++) {
		if (_slot.bonuses[i].scope == "first") _first += _slot.bonuses[i].amount; else _each += _slot.bonuses[i].amount;
	}
	_slot.bonus_amount = _each;
	_slot.first_die_bonus = _first;
}

/// @desc The slot's bonuses as text for its hover box, one line per source.
function slot_bonus_breakdown(_slot) {
	var _text = "";
	for (var i = 0; i < array_length(_slot.bonuses); i++) {
		var _bonus = _slot.bonuses[i];
		var _sign = _bonus.amount >= 0 ? "+" : "";
		var _is_position = (string_copy(_bonus.source, 1, 5) == "Slot "); // slot_set_position_bonus: once, on the slot's total
		var _line = _bonus.source + ": " + _sign + string(_bonus.amount) + (_is_position ? " to its total" : (_bonus.scope == "first" ? " to the first die" : " to each die"));
		if (_bonus.turns > 0) _line += ", this round";
		_text += (_text == "" ? "" : "\n") + _line;
	}
	return _text;
}

/// @desc The slot's whole flat bonus for a roll of this many dice: every-die bonuses once per die, plus first-die ones once.
function slot_total_bonus(_slot, _dice_count) {
	if (_dice_count <= 0) return 0;
	return _slot.bonus_amount * _dice_count + _slot.first_die_bonus;
}

// =====================================================================
// TUTORIAL (F54 part 2)
// Until the player finishes or skips it (progress.json tutorial_done), the first fight is guided: a Pirate Ruffian
// (get_combat_enemies), a set first hand drawn from the player's own bag (deal_single_die), and logbook margin notes
// that point at one thing at a time. While a step waits for an action, only that action works (tutorial_allows,
// called where dice are dropped and where the turn is ended). A Skip button is always there.
// Runs inside oCombat: tutorial_begin (Create), tutorial_step (Step), tutorial_draw (end of Draw GUI).
// =====================================================================

/// @func tutorial_wanted()
/// @desc Should fights be guided? Until the tutorial has been finished or skipped once.
function tutorial_wanted() {
	return !progress_get("tutorial_done"); // back on: rewritten for rolled dice and ink (F153)
}

/// @func tutorial_active()
function tutorial_active() {
	return variable_global_exists("tut") && is_struct(global.tut) && global.tut.active && room == rmCombat && instance_exists(oCombat);
}

/// @func tutorial_steps()
/// @desc The guided steps, over two turns (F153: rewritten for rolled dice and ink, 2026-11-20). target: what the note
///       points at. allow: the actions that work while it's up ("all" for anything). die_types / slot: which dice and
///       which slot ("newest" = the last slot). done: when it moves on (steps with a button wait for it instead).
///       enter: run once when the step comes up. covers: a one-time tip this step teaches, marked seen once it's passed.
function tutorial_steps() {
	return [
		// turn 1: rolled dice, filling a slot, generic dice, taking back, building a slot, ending the turn
		{
			id: "intent", target: "intent", allow: [], button: "Next",
			text: "Read your enemy first: its tag shows what it will do this turn.",
		},
		{
			id: "rolled", target: "hand", allow: [], button: "Next", covers: "rolled_dice",
			text: "Your dice have rolled. Colour is the action: red attacks, blue blocks, green heals, gold gives ink. White dice are generic.",
		},
		{
			id: "claim", target: "slot0", allow: ["place"], die_types: ["ATK"], slot: 0,
			text: "Drag an Attack die into the empty slot. A slot's first coloured die sets its action.",
			done: function() { return oCombat.action_queue[| 0].current_action_type == "ATK"; },
		},
		{
			id: "stack", target: "slot0", allow: ["place"], die_types: ["ATK"], slot: 0,
			text: "Add your other Attack die to the same slot. A slot adds up its dice.",
			done: function() { return ds_list_size(oCombat.action_queue[| 0].dice_list) >= 2; },
		},
		{
			id: "generic", target: "slot0", allow: ["place"], die_types: ["None"], slot: 0,
			text: "Generic dice can't start a slot, but add to any slot with an action. Add the generic die to your Attack slot.",
			done: function() {
				var _dice = oCombat.action_queue[| 0].dice_list;
				for (var i = 0; i < ds_list_size(_dice); i++) if (_dice[| i].action_type == "None") return true;
				return false;
			},
		},
		{
			id: "take_back", target: "slot0", allow: ["place"], slot: 0,
			text: "Click a die in a slot to take it back. You get the play back too. Try it now.",
			enter: function() { global.tut.took_back = false; },
			done: function() { return global.tut.took_back; },
		},
		{
			id: "build", target: "sacrifice", allow: ["place", "sacrifice"], covers: "new_slot",
			text: "Every slot has an action, so you can build another. Drop dice on the new-slot tile adding up to its pips: your Block die will do. It becomes the new slot's first die.",
			done: function() { return ds_list_size(oCombat.action_queue) >= 2; },
		},
		{
			id: "place_bonus", target: "newest", allow: ["sacrifice"], button: "Next",
			text: "Later slots add more to their total: this one +1, the next +2. The next slot costs more dice.",
		},
		{
			id: "end_turn", target: "end_turn", allow: ["place", "sacrifice", "end_turn"], // sacrifice: a slot taken apart can be built again
			text: "You can play 4 dice a turn; coins are free. At End Turn your slots act left to right, and each enemy acts at its point on the track above them. Block before a hit to stop it. End your turn.",
			done: function() { return oCombat.turn_count >= 2; },
		},
		// turn 2: ink
		{
			id: "inkwell", target: "ink", allow: [], covers: "insight_spend",
			text: "Your ink is ink. Click the inkwell to open it.",
			enter: function() { oCombat.player_intel = max(oCombat.player_intel, 6); }, // enough to try it, whatever turn 1 gave
			done: function() { return oCombat.insight_view; },
		},
		{
			id: "reroll", target: "hand", allow: [],
			text: "Left-click a die to reroll it, or right-click to swap it for a new one. Each costs 3 ink. Try one now.",
			enter: function() { global.tut.inked = false; },
			done: function() { return global.tut.inked || !oCombat.insight_view; }, // closing the log moves on too
		},
		{
			id: "ink_more", target: "intent", allow: [],
			text: "Ink works on the enemy too: click its number to see it exactly (" + string(INSIGHT_COST_REVEAL) + " ink), or its move to make it choose again (" + string(INSIGHT_COST_QUILL) + " ink). Unspent ink carries over. Click Confirm to close the log.",
			done: function() { return !oCombat.insight_view; },
		},
		{
			id: "free", target: "", allow: "all", button: "Set sail",
			text: "The rest is yours, Captain. The inkwell pulses when your ink can help.",
		},
	];
}

/// @func tutorial_begin()
/// @desc oCombat Create: start the guided fight if the tutorial is still wanted.
function tutorial_begin() {
	global.tut = { active: false };
	if (!tutorial_wanted()) return;
	global.tut = {
		active: true,
		step: 0,
		steps: tutorial_steps(),
		// turn 1's hand, drawn from the bag in this order, each landing on a set face so every step works: two Attack dice
		// to fill the slot, a generic die to add, a Block die of 4 to build slot 2 (it needs one die of 3+), and two more
		hand: [{ type: "ATK", face: 3 }, { type: "ATK", face: 2 }, { type: "None", face: 2 }, { type: "BLK", face: 4 }, { type: "INTEL", face: 2 }, { type: "BLK", face: 1 }],
		hand2: [],												// turn 2 is drawn as usual
		switched: false,										// set when a slot's action is switched by right-click
		took_back: false,										// set by combat_take_back (the take-back step)
		inked: false,											// set when a die is rerolled or redrawn with ink
		note_alpha: 0,
	};
}

/// @func tutorial_finish()
/// @desc Finished or skipped: never guided again (unless Settings turns it back on). The one-time tips its passed steps
///       taught (covers) are marked seen, so they don't repeat it in the next fight; ones it didn't reach still show.
function tutorial_finish() {
	if (variable_global_exists("tut") && is_struct(global.tut) && variable_struct_exists(global.tut, "steps")) {
		for (var i = 0; i < min(global.tut.step, array_length(global.tut.steps)); i++) {
			var _st = global.tut.steps[i];
			if (variable_struct_exists(_st, "covers") && !tip_seen(_st.covers)) tip_mark_seen(_st.covers);
		}
	}
	if (variable_global_exists("tut") && is_struct(global.tut)) global.tut.active = false;
	if (!progress_get("tutorial_done")) progress_set("tutorial_done", true);
}

/// @func tutorial_skip()
/// @desc The Skip button: the tutorial is done, and the one-time tips are marked seen too (the player knows the game).
function tutorial_skip() {
	tutorial_finish();
	var _tips = tips_list();
	for (var i = 0; i < array_length(_tips); i++) {
		if (!array_contains(global.progress.tips_seen, _tips[i].id)) array_push(global.progress.tips_seen, _tips[i].id);
	}
	progress_save();
}

/// @func tutorial_current()
function tutorial_current() {
	if (!tutorial_active()) return undefined;
	if (global.tut.step >= array_length(global.tut.steps)) return undefined;
	return global.tut.steps[global.tut.step];
}

/// @func tutorial_next_hand_type()
/// @desc deal_single_die: what the guided first hand wants next, { type, face } (face -1: rolled as usual), or
///       undefined for a normal draw.
function tutorial_next_hand_type() {
	if (!tutorial_active()) return undefined;
	var _hand = (oCombat.turn_count == 1) ? global.tut.hand : ((oCombat.turn_count == 2) ? global.tut.hand2 : []);
	if (array_length(_hand) == 0) return undefined;
	var _next = _hand[0];
	array_delete(_hand, 0, 1); // arrays are shared by reference, so this takes it off global.tut's list
	return is_struct(_next) ? _next : { type: _next, face: -1 };
}

/// @func tutorial_allows(_action, _die_struct, _slot_i)
/// @desc Can the player do this right now? Always true outside the guided steps. _action: "place", "sacrifice",
///       "discard" or "end_turn". When it says no, the player is told what the logbook is waiting for.
function tutorial_allows(_action, _die_struct = undefined, _slot_i = -1) {
	var _s = tutorial_current();
	if (_s == undefined || _s.allow == "all") return true;

	var _ok = array_contains(_s.allow, _action);
	if (_ok && variable_struct_exists(_s, "die_types") && _die_struct != undefined && !array_contains(_s.die_types, _die_struct.action_type)) _ok = false;
	if (_ok && _action == "place") {
		if (variable_struct_exists(_s, "slot")) {
			var _want = (_s.slot == "newest") ? ds_list_size(oCombat.action_queue) - 1 : _s.slot;
			if (_slot_i != _want) _ok = false;
		}
	}
	if (!_ok) throw_error("Not yet", "Follow the logbook: " + _s.text);
	return _ok;
}

/// @func tutorial_step()
/// @desc oCombat Step: move on when the current step's action is done; end with the fight.
function tutorial_step() {
	if (!tutorial_active()) return;

	// the fight ended (won, lost, or left): the tutorial counts as done
	if (oCombat.state == CombatState.PLAYER_DEAD || oCombat.show_rewards) { tutorial_finish(); return; }

	var _s = tutorial_current();
	if (_s == undefined) { tutorial_finish(); return; }
	// a step's setup, once, as it comes up
	if (!variable_struct_exists(_s, "entered")) {
		_s.entered = true;
		if (variable_struct_exists(_s, "enter")) _s.enter();
	}
	if (variable_struct_exists(_s, "done") && _s.done()) {
		global.tut.step++;
		global.tut.note_alpha = 0;
	}
}

/// @func tutorial_target_rect(_target)
/// @desc Where a step points, in GUI pixels { x, y, w, h }, or undefined for nothing.
function tutorial_target_rect(_target) {
	with (oCombat) {
		switch (_target) {
			case "intent":
				if (ds_list_size(room_enemies) == 0) return undefined;
				var _e = room_enemies[| 0];
				if (variable_struct_exists(_e, "intent_rect")) { var _ir = _e.intent_rect; return { x: _ir.x - _ir.w / 2, y: _ir.y - _ir.h / 2, w: _ir.w, h: _ir.h }; } // the tag as drawn
				var _iy = _e.pos_y - 10 - (_e.scale * 180);
				return { x: _e.pos_x - 90, y: _iy - 35, w: 180, h: 70 };
			case "slot0":
				if (ds_list_size(slot_positions) == 0) return undefined;
				return slot_positions[| 0];
			case "hand":
				// round the dice in your hand (not the ones in slots)
				var _hx1 = infinity, _hy1 = infinity, _hx2 = -infinity, _hy2 = -infinity, _hn = 0;
				with (oDice) if (!in_slot && !still) { _hx1 = min(_hx1, x - 45); _hy1 = min(_hy1, y - 45); _hx2 = max(_hx2, x + 45); _hy2 = max(_hy2, y + 45); _hn++; }
				if (_hn == 0) return undefined;
				return { x: _hx1, y: _hy1, w: _hx2 - _hx1, h: _hy2 - _hy1 };
			case "newest":
				if (ds_list_size(slot_positions) == 0) return undefined;
				return slot_positions[| ds_list_size(slot_positions) - 1];
			case "sacrifice":
				return variable_instance_exists(id, "tut_last_tile") ? tut_last_tile : undefined;
			case "end_turn":
				return variable_instance_exists(id, "tut_end_turn") ? tut_end_turn : undefined;
			case "ink":
				var _fk = combat_ink_pot(); return { x: _fk.x1, y: _fk.y1, w: _fk.x2 - _fk.x1, h: _fk.y2 - _fk.y1 };
		}
	}
	return undefined;
}

/// @func tutorial_draw()
/// @desc End of oCombat Draw GUI: the highlight, the margin note with its arrow, Next and Skip. Input is handled here,
///       like the rest of the combat UI.
function tutorial_draw(_over_ink = false) {
	if (!tutorial_active()) return;
	var _s = tutorial_current();
	if (_s == undefined) return;
	if (oCombat.state != CombatState.PLAYER_INPUT || oCombat.show_rewards) return; // nothing to read while dice resolve
	// while the log (ink view) is open it covers the fight, so the note is drawn over it instead (tips_draw calls this)
	if (oCombat.insight_view != _over_ink) return;

	// Skip, top right under the bar
	var _skip = draw_gui_button(display_get_gui_width() - 230, ui_top_bar_h() + 18, 200, 50, 1, "Skip tutorial", global.ui_quiet, ftDefault, true, true, _over_ink ? UI_LAYER.POPUP : UI_LAYER.BASE);
	if (_skip.click) { tutorial_skip(); return; }

	if (tutorial_draw_note(_s.text, tutorial_target_rect(_s.target), variable_struct_exists(_s, "button") ? _s.button : "")) {
		global.tut.step++;
		global.tut.note_alpha = 0;
		if (global.tut.step >= array_length(global.tut.steps)) tutorial_finish();
	}
}

/// @func tutorial_draw_note(_text, _rect, _button)
/// @desc A logbook margin note: parchment with an ink edge, an arrow and a pulsing outline on _rect (or none if
///       undefined), and a button if _button isn't "". Returns true when the button is clicked. Used by the guided
///       fight and the map notes.
function tutorial_draw_note(_text, _r, _button) {
	if (!variable_global_exists("tut_note")) global.tut_note = { pulse: 0, alpha: 0, text: "" };
	var _n = global.tut_note;
	if (_n.text != _text) { _n.text = _text; _n.alpha = 0; } // a new note fades in
	_n.pulse += 0.08;
	_n.alpha = lerp(_n.alpha, 1, 0.15);
	var _a = _n.alpha;
	var _clicked = false;

	var _gw = display_get_gui_width(), _gh = display_get_gui_height();
	var _ink = make_color_rgb(40, 32, 24);
	var _paper = make_color_rgb(240, 228, 196);

	// the note's text and size
	draw_set_font(ftDefault);
	var _note_w = 460;
	var _pad = 18;
	var _text_h = string_height_ext(_text, 26, _note_w - _pad * 2);
	var _btn_h = (_button != "") ? 50 : 0;
	var _note_h = _text_h + _pad * 2 + _btn_h;

	// where it points, and where the note sits: above a target in the lower half, below one in the upper half
	var _nx = _gw / 2 - _note_w / 2, _ny = 100; // with nothing to point at, the note sits at the top, clear of popups
	var _tx = 0, _ty = 0;
	if (_r != undefined) {
		_tx = _r.x + _r.w / 2;
		_ty = _r.y + _r.h / 2;
		_nx = clamp(_tx - _note_w / 2, 20, _gw - _note_w - 20);
		_ny = (_ty > _gh / 2) ? _r.y - _note_h - 70 : _r.y + _r.h + 70;
		_ny = clamp(_ny, 150, _gh - _note_h - 20);

		// pulsing highlight round the target
		var _grow = 8 + 4 * sin(_n.pulse);
		draw_set_alpha(_a * (0.55 + 0.35 * sin(_n.pulse)));
		draw_set_color(global.color_gold);
		for (var _w = 0; _w < 3; _w++) draw_roundrect(_r.x - _grow - _w, _r.y - _grow - _w, _r.x + _r.w + _grow + _w, _r.y + _r.h + _grow + _w, true);

		// arrow from the note's edge to the target's edge
		var _ax = clamp(_tx, _nx + 30, _nx + _note_w - 30);
		var _ay = (_ny < _ty) ? _ny + _note_h : _ny;
		var _bx = _tx;
		var _by = (_ny < _ty) ? _r.y - _grow - 6 : _r.y + _r.h + _grow + 6;
		var _dir = point_direction(_ax, _ay, _bx, _by);
		draw_set_alpha(_a);
		draw_set_color(_ink);
		draw_line_width(_ax, _ay, _bx, _by, 5);
		draw_triangle(_bx, _by, _bx + lengthdir_x(20, _dir + 150), _by + lengthdir_y(20, _dir + 150), _bx + lengthdir_x(20, _dir - 150), _by + lengthdir_y(20, _dir - 150), false);
		draw_set_color(_paper);
		draw_line_width(_ax, _ay, _bx, _by, 2);
	}

	// the margin note: parchment with an ink edge
	draw_set_alpha(_a);
	draw_set_color(_ink);
	draw_roundrect_ext(_nx - 3, _ny - 3, _nx + _note_w + 3, _ny + _note_h + 3, 14, 14, false);
	draw_set_color(_paper);
	draw_roundrect_ext(_nx, _ny, _nx + _note_w, _ny + _note_h, 12, 12, false);
	draw_set_color(_ink);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_text_ext(_nx + _pad, _ny + _pad, _text, 26, _note_w - _pad * 2);

	// a note that waits for the player to read it has a button
	if (_btn_h > 0) {
		var _b = draw_gui_button(_nx + _note_w - 160 - _pad, _ny + _note_h - _btn_h - 8, 160, 42, 1, _button, global.ui_primary, ftDefault, true, true, (instance_exists(oCombat) && oCombat.insight_view) ? UI_LAYER.POPUP : UI_LAYER.BASE); // clickable in the insight phase too
		if (_b.click) _clicked = true;
	}

	draw_set_alpha(1);
	draw_set_color(c_white);
	return _clicked;
}

/// @func tutorial_map_notes()
/// @desc The map's notes for a first voyage, in order. Each is a one-time tip (progress.json tips_seen): shown while
///       its when() is true, marked seen once its done() is.
function tutorial_map_notes() {
	return [
		{
			id: "map_offering", target: "",
			text: "A gift from the quartermaster: a die with a core fitted. A core changes which faces a die rolls most often. Drill cores into dice at the workbench.",
			when: function() { return oRunManager.new_run_offering; },
			done: function() { return !oRunManager.new_run_offering; },
		},
		{
			id: "map_draft", target: "pages",
			text: "Each page is an island of stops, then a sea stop. Choose 2 pages for this leg. Your first choice locks one of the others away.",
			when: function() { return oWorldManager.world_state == WORLD_STATE.DRAFTING && oWorldManager.pages_drafted < 2 && oWorldManager.pages_alpha > 0.5; },
			done: function() { return oWorldManager.pages_drafted >= 2; },
		},
		{
			id: "map_embark", target: "embark",
			text: "Embark to set sail.",
			when: function() { return oWorldManager.world_state == WORLD_STATE.DRAFTING && oWorldManager.pages_drafted >= 2 && !oWorldManager.choices_locked; },
			done: function() { return oWorldManager.choices_locked; },
		},
		{
			id: "map_sail", target: "first_stop",
			text: "Click your first stop to sail there.",
			when: function() { return oWorldManager.world_state == WORLD_STATE.EXPLORING; },
			done: function() { return oWorldManager.node_to_move_to != undefined; },
		},
	];
}

/// @func tips_draw()
/// @desc oRunManager Draw GUI End, every room: the first note still to show, on top of everything. The map notes come
///       first (only while the tutorial is wanted), then the one-time tips (tips_list). One note at a time, never
///       during the guided fight, a cutscene, Settings, the bag view or a popup.
function tips_draw() {
	// the guided fight's note, over the ink view while it's open (tutorial_draw draws it under otherwise)
	if (tutorial_active()) { if (instance_exists(oCombat) && oCombat.insight_view && !global.show_settings) tutorial_draw(true); return; }
	if (global.all_input_disabled || global.show_settings) return;
	if (instance_exists(oRunManager) && (oRunManager.show_bag_contents || oRunManager.paused || oRunManager.run_over != undefined)) return;

	// the map notes of a first voyage
	if (room == rmMap && instance_exists(oWorldManager) && tutorial_wanted()) {
		if (!variable_global_exists("tut_map_notes")) global.tut_map_notes = tutorial_map_notes();
		for (var i = 0; i < array_length(global.tut_map_notes); i++) {
			var _m = global.tut_map_notes[i];
			if (tip_seen(_m.id)) continue;
			if (_m.done()) { tip_mark_seen(_m.id); continue; }
			if (!_m.when()) continue;
			tutorial_draw_note(_m.text, tutorial_map_rect(_m.target), "");
			return;
		}
	}
	if (instance_exists(oRunManager) && oRunManager.new_run_offering) return; // the offering is a popup

	// one-time tips, the first time something comes up
	if (!variable_global_exists("tips")) global.tips = tips_list();
	for (var i = 0; i < array_length(global.tips); i++) {
		var _t = global.tips[i];
		if (_t.room != room || tip_seen(_t.id)) continue;
		if (variable_struct_exists(_t, "done") && _t.done()) { tip_mark_seen(_t.id); continue; }
		if (variable_struct_exists(_t, "when") && !_t.when()) continue;
		if (tutorial_draw_note(_t.text, tips_rect(_t.target), "Got it")) tip_mark_seen(_t.id);
		return;
	}
}

/// @func tips_combat_ready()
/// @desc A combat tip only shows while the player is planning (not while dice resolve or on the rewards screen).
function tips_combat_ready() {
	return instance_exists(oCombat) && oCombat.state == CombatState.PLAYER_INPUT && !oCombat.show_rewards && oCombat.dice_to_deal <= 0;
}

/// @func tips_list()
/// @desc The one-time tips (F54 part 3), shown once each (progress.json tips_seen) with a "Got it" button. room: where
///       it shows. when(): optional, it waits until true. done(): optional, counts as seen without being read
///       (the moment passed). target: what it points at (tips_rect).
function tips_list() {
	return [
		{
			id: "workbench_map", room: rmMap, target: "at_sea",
			text: "Island done. Sail through its sea stop before the next one.",
			when: function() { return instance_exists(oWorldManager) && is_struct(oWorldManager.sea_buoy) && oWorldManager.sea_buoy.active; },
		},
		{
			id: "bounty_intro", room: rmBounty, target: "bounty_contracts",
			text: "A bounty is a contract on an elite: it is the next elite you meet. Win while keeping the contract's rule to get every reward on it. Click one to take it.",
		},
		{
			id: "bounty_house", room: rmBounty, target: "bounty_house",
			text: "A free potion, if you have room for it.",
		},
		{
			id: "bounty_reroll", room: rmBounty, target: "bounty_reroll",
			text: "New contracts, for 10 gold.",
		},
		{
			id: "bounty_bar", room: rmMap, target: "bounty_bar",
			text: "Your contract. Hover it for its rule and target.",
			when: function() { return instance_exists(oRunManager) && oRunManager.active_bounty != undefined && !oRunManager.active_bounty.complete; },
		},
		{
			id: "bounty_fight", room: rmCombat, target: "bounty_banner",
			text: "This fight is your contract's. Keep its rule until the end to collect.",
			when: function() { return tips_combat_ready() && combat_is_bounty_fight(); },
		},
		{
			id: "workbench_bag", room: rmWorkbench, target: "wb_pick",
			text: "Take dice from your bag, as many as you like. The bag works any time here.",
			when: function() { return instance_exists(oWorkbenchManager) && oWorkbenchManager.pick_pending; },
			done: function() { return instance_exists(oWorkbenchManager) && !oWorkbenchManager.pick_pending && oRunManager.dice_selection == false; },
		},
		{
			id: "workbench", room: rmWorkbench, target: "wb_rack",
			text: "Drag a tool onto your dice. Each visit gives 2 actions.",
			when: function() { return instance_exists(oWorkbenchManager) && array_length(oWorkbenchManager.wb_dice) > 0 && oRunManager.dice_selection == false; },
			done: function() { return instance_exists(oWorkbenchManager) && array_length(oWorkbenchManager.tools_used) > 0; },
		},
		{
			id: "workbench_drill", room: rmWorkbench, target: "drill",
			text: "Drag a core from your items into the drill, then drill it into a die.",
			when: function() { return instance_exists(oWorkbenchManager) && workbench_drill_waits() && oRunManager.dice_selection == false; },
			done: function() { return instance_exists(oWorkbenchManager) && !workbench_drill_waits(); },
		},
		{
			id: "spread_done", room: rmMap, target: "",
			text: "Leg done. Sail through this page's sea stop to turn the page.",
			when: function() { return instance_exists(oWorldManager) && oWorldManager.world_state == WORLD_STATE.STRAIT; },
		},
		{
			// the guided fight is off on this branch, so this teaches insight the first time you have some to spend
			id: "insight_spend", room: rmCombat, target: "ink",
			text: "Your ink is ink. Click the inkwell, then reroll or swap a die (" + string(INSIGHT_COST_REROLL) + " each), see an enemy's exact numbers (" + string(INSIGHT_COST_REVEAL) + "), or make it choose again (" + string(INSIGHT_COST_QUILL) + "). Unspent ink carries over.",
			when: function() { return instance_exists(oCombat) && oCombat.ink_pulse > 0 && !oCombat.insight_view; }, // the first time the inkwell pulses
		},
		{
			id: "blotted", room: rmCombat, target: "ink",
			text: "Blotted: your ink is below 0, so enemy intents are hidden.",
			when: function() { return tips_combat_ready() && intel_is_blotted(); },
		},
		{
			// rolled dice prototype: the guided fight is off, so this explains the new rules once
			id: "rolled_dice", room: rmCombat, target: "",
			text: "Drag your dice into your slots, left to right. A slot's first coloured die sets its type. Click a die in a slot to take it back. End Turn discards everything.",
			when: function() { return tips_combat_ready() && oCombat.turn_count == 1; },
		},
		{
			// the second half: once every slot has something in it, building the next one
			id: "new_slot", room: rmCombat, target: "",
			text: "Build another slot: drop dice on the new-slot tile adding up to its pips. Slots reset every turn.",
			when: function() { return tips_combat_ready() && tip_seen("rolled_dice") && combat_all_slots_have_action() && oCombat.state == CombatState.PLAYER_INPUT; },
		},
		{
			id: "multi_enemy", room: rmCombat, target: "target_enemy",
			text: "Your attacks hit your target, marked under its health bar. Click another enemy to change target.",
			when: function() { return tips_combat_ready() && !tutorial_active() && combat_living_enemies() >= 2; },
		},
		{
			id: "alignment_fight", room: rmCombat, target: "",
			text: "A crossroads fight. When the enemy falls, kill it or spare it. Killing lowers your alignment; sparing raises it, for less gold. Rewards are alignment dice.",
			when: function() { return tips_combat_ready() && oWorldManager.current_node_type == NODE_TYPE.ALIGNMENT; },
		},
		{
			id: "kill_or_spare", room: rmCombat, target: "spare_buttons",
			text: "Kill: lose 5 alignment, full gold. Spare: gain 5 alignment, a third of the gold.",
			when: function() { return combat_spare_choice_enemy() != undefined; },
		},
		{
			id: "shop", room: rmShop, target: "",
			text: "Spend gold on dice, keepsakes, items and tools. Keepsakes last the whole voyage.",
		},
		{
			id: "event", room: rmEvent, target: "",
			text: "Hover an option to see what it does.",
		},
		{
			id: "bounty", room: rmBounty, target: "",
			text: "Take a contract to hunt a tougher enemy. Beat it while keeping to its condition to claim the rewards.",
		},
		{
			id: "treasure", room: rmTreasure, target: "",
			text: "Open the chest for a keepsake. It lasts the whole voyage.",
		},
	];
}

/// @func tips_rect(_target)
/// @desc Where a tip points, in GUI pixels, or undefined (the note sits at the top).
function tips_rect(_target) {
	switch (_target) {
		case "at_sea":
			if (!instance_exists(oWorldManager) || !is_struct(oWorldManager.sea_buoy) || !variable_struct_exists(oWorldManager.sea_buoy, "x")) return undefined;
			return { x: oWorldManager.sea_buoy.x - 40, y: oWorldManager.sea_buoy.y - 40, w: 80, h: 100 }; // the buoy
		case "ink":
			var _fk = combat_ink_pot(); return { x: _fk.x1, y: _fk.y1, w: _fk.x2 - _fk.x1, h: _fk.y2 - _fk.y1 };
		case "bounty_contracts":
			var _bw = sprite_get_width(sBountyContract), _bh = sprite_get_height(sBountyContract);
			return { x: 900 - _bw / 2 - 10, y: display_get_gui_height() / 2 - 100 - _bh / 2 - 20, w: 2 * _bw + 50, h: _bh + 40 };
		case "bounty_house":
			return { x: 50, y: 600, w: 400, h: 260 };
		case "bounty_reroll":
			return { x: display_get_gui_width() / 2 + 230 - 90, y: display_get_gui_height() - 250 - 40, w: 180, h: 80 };
		case "bounty_bar":
			return { x: display_get_gui_width() - 360, y: 15, w: 280, h: 60 };
		case "bounty_banner":
			return { x: display_get_gui_width() / 2 - 300, y: 128, w: 600, h: 56 };
		case "wb_pick":
			if (!instance_exists(oWorkbenchManager)) return undefined;
			with (oWorkbenchManager) return { x: (table.x1 + table.x2) / 2 - 260, y: (table.y1 + table.y2) / 2 - 80, w: 520, h: 160 }; // the note on the bench
			break;
		case "wb_rack":
			if (!instance_exists(oWorkbenchManager)) return undefined;
			with (oWorkbenchManager) return { x: rack.x1, y: rack.y1, w: rack.x2 - rack.x1, h: rack.y2 - rack.y1 };
			break;
		case "toolbag":
			// oRunManager Draw GUI draws the toolbag at gui width - 940, in the top bar
			return { x: display_get_gui_width() - 940 - 50, y: 10, w: 100, h: 100 };
		case "target_enemy":
			if (!instance_exists(oCombat) || oCombat.enemy_target_index < 0 || oCombat.enemy_target_index >= ds_list_size(oCombat.room_enemies)) return undefined;
			var _te = oCombat.room_enemies[| oCombat.enemy_target_index];
			return { x: _te.pos_x - 110, y: _te.pos_y - 120, w: 220, h: 260 };
		case "spare_buttons":
			var _se = combat_spare_choice_enemy();
			if (_se == undefined) return undefined;
			return { x: _se.pos_x - 110, y: _se.pos_y + 20, w: 220, h: 60 };
		case "drill":
			if (!instance_exists(oWorkbenchManager)) return undefined;
			with (oWorkbenchManager) {
				var _dt = wb_tool_of(oDrill);
				if (_dt == undefined) return undefined;
				var _db = wb_tool_box(_dt);
				return { x: _db.x1, y: _db.y1, w: _db.x2 - _db.x1, h: _db.y2 - _db.y1 };
			}
			break;
	}
	return undefined;
}

/// @func tutorial_map_rect(_target)
/// @desc Where a map note points, in GUI pixels, or undefined.
function tutorial_map_rect(_target) {
	with (oWorldManager) {
		switch (_target) {
			case "pages":
				var _n = ds_list_size(pages_shown);
				if (_n == 0) return undefined;
				var _pw = DRAFT_CARD_W + 28, _ph = DRAFT_CARD_H + 28; // the drafting cards (code-drawn, DRAFT_CARD_W x H) with room round them (it used the old page sprite size, too narrow)
				var _x1 = 99999, _x2 = -99999, _y1 = 99999, _y2 = -99999;
				for (var p = 0; p < _n; p++) {
					_x1 = min(_x1, page_pos[p].x - _pw / 2); _x2 = max(_x2, page_pos[p].x + _pw / 2);
					_y1 = min(_y1, page_pos[p].y - _ph / 2); _y2 = max(_y2, page_pos[p].y + _ph / 2);
				}
				return { x: _x1, y: _y1, w: _x2 - _x1, h: _y2 - _y1 };
			case "embark":
				var _ew = 300, _eh = 104; // Embark, the map's commit action bottom right (oWorldManager Draw GUI)
				return { x: display_get_gui_width() - 44 - _ew, y: display_get_gui_height() - 40 - _eh, w: _ew, h: _eh };
			case "first_stop":
				// the first stop not yet cleared, in the order the pages were chosen
				for (var p = 0; p < ds_list_size(chosen_pages); p++) {
					var _nodes = chosen_pages[| p].nodes;
					for (var n = 0; n < ds_list_size(_nodes); n++) {
						var _node = _nodes[| n];
						if (_node.cleared || !variable_struct_exists(_node, "x")) continue; // not drawn yet: no position
						var _iw = sprite_get_width(sMapIcon) * _node.scale, _ih = sprite_get_height(sMapIcon) * _node.scale;
						return { x: _node.x - _iw / 2, y: _node.y - _ih / 2, w: _iw, h: _ih };
					}
				}
				return undefined;
			case "boat":
				var _bw = sprite_get_width(sMapShip), _bh = sprite_get_height(sMapShip);
				return { x: boat_data.x - _bw / 2, y: boat_data.y - _bh, w: _bw, h: _bh };
		}
	}
	return undefined;
}

/// @func insight_panel_draw()
/// @desc oRunManager Draw GUI End: while the insight eye is hovered, what your insight buys this turn and what each
///       costs (lit when you can afford it). Drawn after the tutorial notes and tips so it sits on top of them.
function insight_panel_draw() {
	if (!instance_exists(oCombat) || !oCombat.insight_panel_open) return;
	with (oCombat) {
		var _rows = [
			{ what: "See exact enemy intents", how: insight_revealed ? "Bought this turn" : "Click the eye", cost: INSIGHT_COST_REVEAL, done: insight_revealed },
			{ what: "One more reroll", how: "The + token above End Turn", cost: INSIGHT_COST_REROLL, done: false },
			{ what: "One more redraw", how: "The + token above End Turn", cost: INSIGHT_COST_REDRAW, done: false },
			{ what: "One more play", how: "The + token above End Turn", cost: INSIGHT_COST_PLAY, done: false },
			{ what: "Quill: reroll or halve an intent", how: "Click an enemy's intent", cost: INSIGHT_COST_QUILL, done: false },
		];
		var _pad = 16, _w = 440, _row_h = 42, _title_h = 64;
		var _h = _pad + _title_h + _row_h * array_length(_rows) + _pad;
		var _x = global.player_x - _w / 2;
		var _y = global.player_y - 250 - _h;

		draw_set_color(c_black);
		draw_set_alpha(0.8);
		draw_roundrect(_x - 1, _y - 1, _x + _w + 1, _y + _h + 1, false);
		draw_set_color(global.color_bg);
		draw_roundrect(_x, _y, _x + _w, _y + _h, false);
		draw_set_alpha(1);

		// title: your insight, and what it is
		draw_set_font(ftDefault);
		draw_set_valign(fa_middle);
		draw_set_halign(fa_left);
		draw_set_color(c_white);
		draw_text(_x + _pad, _y + _pad + 10, "Ink");
		draw_set_halign(fa_right);
		draw_set_color(player_intel < 0 ? c_red : global.color_intel);
		draw_text(_x + _w - _pad, _y + _pad + 10, string(player_intel));
		draw_set_font(font_tip());
		draw_set_halign(fa_left);
		draw_set_color(make_color_rgb(200, 200, 210));
		draw_text(_x + _pad, _y + _pad + 38, intel_is_blotted() ? "Below 0 the page is smudged: enemy intents are hidden." : "Spend it this turn: it's gone at End Turn.");

		var _ry = _y + _pad + _title_h;
		for (var i = 0; i < array_length(_rows); i++) {
			var _row = _rows[i];
			var _ok = !_row.done && combat_insight_can(_row.cost);
			var _mid = _ry + _row_h / 2;
			// the cost, as a yellow coin
			draw_set_color(c_black);
			draw_circle(_x + _pad + 14, _mid, 15, false);
			draw_set_color(_ok ? global.color_intel : make_color_rgb(110, 100, 70));
			draw_circle(_x + _pad + 14, _mid, 13, false);
			draw_set_font(ftDefault);
			draw_set_halign(fa_center);
			draw_set_color(c_black);
			draw_text(_x + _pad + 14, _mid, string(_row.cost));
			// what, and how
			draw_set_halign(fa_left);
			draw_set_color(_row.done ? make_color_rgb(140, 200, 140) : (_ok ? c_white : make_color_rgb(150, 150, 160)));
			draw_text(_x + _pad + 40, _mid - 9, _row.what);
			draw_set_font(font_tip());
			draw_set_color(make_color_rgb(170, 170, 180));
			draw_text(_x + _pad + 40, _mid + 11, _row.how);
			_ry += _row_h;
		}
		draw_set_alpha(1);
		draw_set_color(c_white);
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
	}
}

/// @func weighted_to_face(_distribution, _weighted, _min_roll)
/// @desc Which face a weighted roll lands on (the same walk process_action does), for showing both rolls of a roll-twice.
function weighted_to_face(_distribution, _weighted, _min_roll) {
	for (var d = 0; d < array_length(_distribution); d++) {
		_weighted -= _distribution[d];
		if (_weighted <= 0) return d + _min_roll;
	}
	return _min_roll + array_length(_distribution) - 1;
}

/// @func roll_popup(_slot_number, _dice_index, _text, _color)
/// @desc A short word over a rolling die when an effect changes its result ("Warrior!", "Rolled 2 and 5, kept 5").
function roll_popup(_slot_number, _dice_index, _text, _color) {
	if (!instance_exists(oCombat)) return;
	if (!is_real(_dice_index)) _dice_index = 0;
	if (!is_real(_slot_number)) _slot_number = -1;
	var _x = global.player_x, _y = global.player_y - 200;
	with (oCombat) {
		if (_slot_number != undefined && _slot_number >= 0 && ds_safe_exists(slot_positions, ds_type_list) && _slot_number < ds_list_size(slot_positions)) {
			_x = slot_positions[| _slot_number].x + global.gui.action_tile_w / 2;
			_y = slot_positions[| _slot_number].y - 60 - _dice_index * 26;
		}
	}
	// the die itself wobbles as its effect fires (F40)
	with (oCombat) {
		if (_slot_number >= 0 && _slot_number < ds_list_size(action_queue)) {
			var _dl = action_queue[| _slot_number].dice_list;
			if (_dice_index >= 0 && _dice_index < ds_list_size(_dl)) die_jiggle(_dl[| _dice_index]);
		}
	}
	var _inst = instance_create_layer(_x, _y, "Instances", oDamageText);
	_inst.txt = _text;
	_inst.amount = 0;
	_inst.color_main = _color;
	_inst.num_sign = 0;
	_inst.size = 0.6;
	return _inst;
}

/// @func combat_carrying_slot_item()
/// @desc Is the player carrying a potion that is used by dropping it on a slot?
function combat_carrying_slot_item() {
	if (!instance_exists(oRunManager)) return false;
	for (var c = 0; c < array_length(oRunManager.items); c++) {
		var _item = oRunManager.items[c];
		if (_item != undefined && _item.type == "consumable" && _item.dragging && is_struct(_item.effects) && variable_struct_exists(_item.effects, "trigger") && _item.effects.trigger == "on_item_played_to_slot") return true;
	}
	return false;
}

/// @func combat_slot_under_mouse()
/// @desc The index of the action slot under the mouse (as last drawn), or -1.
function combat_slot_under_mouse() {
	if (!instance_exists(oCombat) || !ds_safe_exists(oCombat.slot_positions, ds_type_list)) return -1;
	var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
	for (var i = 0; i < min(ds_list_size(oCombat.slot_positions), ds_list_size(oCombat.action_queue)); i++) {
		var _p = oCombat.slot_positions[| i];
		if (point_in_rectangle(_mx, _my, _p.x, _p.y, _p.x + _p.w, _p.y + _p.h)) return i;
	}
	return -1;
}

/// @func combat_item_drop(_item)
/// @desc A potion let go of in a fight: if it is used on a slot and the mouse is over one, use it there. Returns true when
///       used (the caller clears its top-bar slot). Called from oRunManager on release, so draw order doesn't matter.
function combat_item_drop(_item) {
	if (room != rmCombat || !instance_exists(oCombat) || oCombat.show_rewards) return false;
	if (!is_struct(_item.effects) || !variable_struct_exists(_item.effects, "trigger") || _item.effects.trigger != "on_item_played_to_slot") return false;
	var _i = combat_slot_under_mouse();
	if (_i == -1) return false;
	var _context = { _slot: oCombat.action_queue[| _i], _ind: _i };
	if (!_item.effects.flags(_context)) return false;
	trigger_item_effects(_item, "on_item_played_to_slot", _context);
	particle_emit(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "burst", global.color_gold);
	return true;
}

/// @func enemy_layout_update()
/// @desc Where each enemy stands, worked out every step from how many are in the fight now: the group is centred,
///       spread evenly (the first in the list on the right), nudged right as the action queue grows but kept on
///       screen, and staggered back so the left ones stand a little higher. Enemies glide there; sizes follow the
///       count, so the last enemy standing is full size and centred. New enemies snap into place on their first step.
function enemy_layout_update() {
	var _n = ds_list_size(room_enemies);
	if (_n == 0) return;
	var _ui = global.ui_scale;
	var _gw = display_get_gui_width();

	var _centre = 1520 * _ui;
	var _spacing = ((_n == 2) ? 260 : 210) * _ui;
	var _left = _centre - _spacing * (_n - 1) / 2;
	var _right = _centre + _spacing * (_n - 1) / 2;
	// clear of the queue, which is always centred (Jared, 2026-12-03): the group starts past its right end and squeezes
	// together toward the right edge rather than run off screen
	var _min_left = aq_min_right + 130 * _ui;
	if (_left < _min_left) { _right += _min_left - _left; _left = _min_left; }
	var _limit = _gw - 150 * _ui;
	if (_right > _limit) { _right = _limit; _left = min(_left, _right); }

	for (var e = 0; e < _n; e++) {
		var _enemy = room_enemies[| e];
		var _x = (_n == 1) ? _right : lerp(_right, _left, e / (_n - 1));
		var _y = global.enemy_y - 45 * _ui * e;
		_enemy.pos_x_start = _x;
		_enemy.pos_y_start = _y;
		_enemy.start_scale = 1.0 - ((_n - 1) * 0.1);
		_enemy.bar_scale = lerp(_enemy.bar_scale, 1.0 - ((_n - 1) * 0.2), 0.15);

		if (!variable_struct_exists(_enemy, "layout_placed")) {
			_enemy.layout_placed = true;
			_enemy.pos_x = _x;
			_enemy.pos_y = _y;
		} else {
			_enemy.pos_x = lerp(_enemy.pos_x, _x, 0.12);
			_enemy.pos_y = lerp(_enemy.pos_y, _y, 0.12);
		}
	}
}

/// @func combat_living_enemies()
function combat_living_enemies() {
	if (!instance_exists(oCombat)) return 0;
	var _n = 0;
	for (var e = 0; e < ds_list_size(oCombat.room_enemies); e++) if (!oCombat.room_enemies[| e].dead) _n++;
	return _n;
}

/// @func combat_spare_choice_enemy()
/// @desc The enemy showing the Kill / Spare buttons right now, or undefined.
function combat_spare_choice_enemy() {
	if (!instance_exists(oCombat)) return undefined;
	for (var e = 0; e < ds_list_size(oCombat.room_enemies); e++) {
		var _en = oCombat.room_enemies[| e];
		if (variable_struct_exists(_en, "alignment_choices_shown") && _en.alignment_choices_shown) return _en;
	}
	return undefined;
}

/// @func workbench_useful()
/// @desc Is there anything to do at the workbench? The Hammer and Cutters always have work; the Drill only with a core
///       to drill in. With nothing to do, the map doesn't offer the stop.
function workbench_useful() {
	var _drill = false;
	for (var i = 0; i < ds_list_size(oRunManager.tools); i++) {
		var _tool = oRunManager.tools[| i].object;
		if (_tool == oHammer || _tool == oScissors) return true;
		if (oRunManager.tools[| i].name == "The Bin" && ds_list_size(global.dice_bag) > 6) return true;
		if (_tool == oDrill) _drill = true;
	}
	if (!_drill) return false;
	for (var i = 0; i < array_length(oRunManager.items); i++) {
		var _it = oRunManager.items[i];
		if (is_struct(_it) && variable_struct_exists(_it, "type") && _it.type == "core") return true;
	}
	return false;
}

/// @func workbench_take_die(_die)
/// @desc The dice picker's event at the workbench: a chosen die leaves the bag and flies onto the bench (F224), each
///       a moment after the one before.
function workbench_take_die(_die) {
	var _i = ds_list_find_index(global.dice_bag, _die);
	if (_i == -1 || !instance_exists(oWorkbenchManager)) return;
	var _struct = clone_die(_die, "");
	_struct.selected = false;
	ds_list_delete(global.dice_bag, _i);
	with (oWorkbenchManager) {
		var _flying = 0;
		for (var k = 0; k < array_length(wb_dice); k++) if (is_struct(wb_dice[k].fly)) _flying++;
		// dealt as in a fight (Jared, 2026-11-22): out of the bag one after another (0.1 s apart), tumbling, easing
		// in to land on its spot, with the roll sound
		var _spot = wb_free_spot();
		var _d = wb_add_die(_struct, global.gui.bag_x_deal, global.gui.bag_y_deal);
		_d.fly = { kind: "deal", tx: _spot[0], ty: _spot[1], spd: 0, delay: _flying * 6 };
	}
}

/// @func combat_is_bounty_fight()
/// @desc Is this fight your contract's? (an elite while a contract is active: the bounty's elite replaces the elite pool)
function combat_is_bounty_fight() {
	return room == rmCombat && instance_exists(oCombat) && instance_exists(oRunManager) && oRunManager.active_bounty != undefined
		&& !oRunManager.active_bounty.complete && instance_exists(oWorldManager) && oWorldManager.current_node_type == NODE_TYPE.ELITE;
}

/// @func bounty_contract_status(_cond)
/// @desc The contract's rule, live, for the banner in its fight: { text, level } (0 fine, 1 at the limit, 2 broken).
function bounty_contract_status(_cond) {
	if (_cond.failed) return { text: "Broken", level: 2 };
	switch (_cond._id) {
		case "condition_block":
			var _b = oCombat.player_block_amount;
			return { text: "Block: " + string(_b) + "/12", level: (_b >= 10) ? 1 : 0 };
		case "condition_slots":
			var _s = ds_list_size(oCombat.action_queue);
			return { text: "Slots: " + string(_s) + "/4", level: (_s >= 4) ? 1 : 0 };
		case "condition_dice":
			var _m = 0;
			for (var i = 0; i < ds_list_size(oCombat.action_queue); i++) _m = max(_m, ds_list_size(oCombat.action_queue[| i].dice_list));
			return { text: "Most dice in a slot: " + string(_m) + "/3", level: (_m >= 3) ? 1 : 0 };
		case "condition_potion":
			return { text: "No potions", level: 0 };
		case "condition_intel":
			return { text: "No ink after turn 1", level: 0 };
	}
	return { text: "", level: 0 };
}

/// @func workbench_drill_waits()
/// @desc The drill is on the bench, unused and empty, and you have a core in your items to load it with (its tip).
function workbench_drill_waits() {
	if (!instance_exists(oWorkbenchManager)) return false;
	var _t = oWorkbenchManager.wb_tool_of(oDrill);
	if (_t == undefined || oWorkbenchManager.actions_left <= 0 || _t.core != undefined) return false;
	for (var i = 0; i < array_length(oRunManager.items); i++) {
		var _it = oRunManager.items[i];
		if (is_struct(_it) && variable_struct_exists(_it, "type") && _it.type == "core") return true;
	}
	return false;
}

/// @func workbench_tool_used(_object)
/// @desc A tool has crafted: it's used for this visit (it hangs back on the rack with a "Used" tag).
function workbench_tool_used(_object, _cost = 1) {
	if (!instance_exists(oWorkbenchManager)) return;
	if (progress_get("workbench_hints_done") != true) progress_set("workbench_hints_done", true);
	with (oWorkbenchManager) {
		array_push(tools_used, _object);
		actions_left = max(0, actions_left - _cost); // 2026-11-24: actions, not "used" tools; the Hammer and the Bin cost 2
	}
}

/// @func workbench_open_picker()
/// @desc Opens the bag to take dice to the bench, as many as you like (from the note on the bench or the bag icon).
function workbench_open_picker() {
	if (!instance_exists(oWorkbenchManager)) return;
	if (ds_list_size(global.dice_bag) == 0) {
		throw_error("Bag empty", "Every die is on the bench.");
		return;
	}
	oWorkbenchManager.pick_pending = false;
	with (oRunManager) {
		dice_selection = ds_list_size(global.dice_bag);
		dice_selection_up_to = true;
		dice_selection_message = "Take dice to the bench";
		dice_selection_event = function(_die) { workbench_take_die(_die); };
		bag_to_show = global.dice_bag;
		show_bag_contents = true;
	}
}

// =====================================================================
// ROLLED DICE (prototype, docs/design-rolled-dice.md)
// =====================================================================

/// @func slot_set_position_bonus(_slot, _index)
/// @desc A slot's place in the queue is worth a flat bonus to its total, once (not per die): slot 1 +0, slot 2 +1,
///       slot 3 +2... So more slots are worth building, and which die goes where is a choice. Shown with its other
///       bonuses (the badge on its first die, the hover breakdown) and as "+N" on the slot.
function slot_set_position_bonus(_slot, _index) {
	slot_set_bonus(_slot, "Slot " + string(_index + 1), _index, "first");
	_slot.position_bonus = _index;
}

/// @func combat_new_slot(_types)
/// @desc A new, empty action slot. _types is what it was built with: "None" (a starting slot, typed by the first
///       coloured die played into it each turn) or the types of the dice that built it ("ATK BLK").
function combat_new_slot(_types) {
	return {
		dice_list: ds_list_create(),			// all dice currently in the slot
		current_action_type: (_types == "None") ? "None" : string_split(_types, " ")[0], // the slot's selected type
		possible_type: _types,					// allowed types
		defined_type: _types,					// the types it was built with, what it goes back to when empty (slot_recompute_types)
		bonus_amount: 0,						// total of the bonuses below, the "+2" in "1d4+2" (read only, see slot_add_bonus)
		bonuses: [],							// { source, amount, turns, scope } from keepsakes and items
		first_die_bonus: 0,						// total of the bonuses that only apply to the first die (read only)
	};
}

/// @func slot_has_action(_slot)
/// @desc A slot with dice in it and an action to do (generic dice alone have none). Slots fill left to right: a slot can
///       only take dice once every slot before it has one (slot_placement_check).
function slot_has_action(_slot) {
	return ds_list_size(_slot.dice_list) > 0 && (_slot.current_action_type != "None" || _slot.possible_type == "All");
}

/// @func combat_all_slots_have_action()
/// @desc Every slot (but a chained one) has an action: only then can a new slot be built.
function combat_all_slots_have_action() {
	for (var j = 0; j < ds_list_size(oCombat.action_queue); j++) {
		if (slot_is_locked(j)) continue;
		if (!slot_has_action(oCombat.action_queue[| j])) return false;
	}
	return true;
}

/// @func slot_recompute_types(_slot)
/// @desc A slot's types are the ones it was built with plus those of the dice in it. Empty, a starting slot is
///       untyped again. Keeps the selected type if it's still allowed.
function slot_recompute_types(_slot) {
	var _def = variable_struct_exists(_slot, "defined_type") ? _slot.defined_type : "None";
	var _types = [];
	if (_def != "None" && _def != "") _types = string_split(_def, " ");
	// every die adds its types, Twofold too, so the slot can be switched to a Twofold die's action (Jared, 2026-12-03)
	for (var d = 0; d < ds_list_size(_slot.dice_list); d++) {
		var _parts = string_split(_slot.dice_list[| d].possible_type, " ");
		for (var p = 0; p < array_length(_parts); p++) {
			if (_parts[p] != "None" && _parts[p] != "" && !array_contains(_types, _parts[p])) array_push(_types, _parts[p]);
		}
	}
	if (array_length(_types) == 0) {
		_slot.possible_type = "None";
		_slot.current_action_type = "None";
		return;
	}
	if (array_contains(_types, "All")) {
		_slot.possible_type = "All"; // a Multicolor die: any type, right-click picks
		return;
	}
	var _s = "";
	for (var t = 0; t < array_length(_types); t++) _s += ((_s == "") ? "" : " ") + _types[t];
	_slot.possible_type = _s;
	if (!array_contains(_types, _slot.current_action_type)) _slot.current_action_type = _types[0];
}

/// @func die_has_effect_trigger(_die, _trigger)
/// @desc Whether one of the die's own effects fires on _trigger.
function die_has_effect_trigger(_die, _trigger) {
	if (!is_struct(_die) || !variable_struct_exists(_die, "effects") || is_undefined(_die.effects)) return false;
	var _effs = is_array(_die.effects) ? _die.effects : [_die.effects];
	for (var e = 0; e < array_length(_effs); e++) {
		if (is_struct(_effs[e]) && variable_struct_exists(_effs[e], "trigger") && _effs[e].trigger == _trigger) return true;
	}
	return false;
}

/// @func die_can_take_back(_die)
/// @desc A die in a slot (or on the new-slot tile) that was played this turn and has no "when played" effect of its own.
function die_can_take_back(_die) {
	if (!is_struct(_die) || !instance_exists(oCombat)) return false;
	if (!variable_struct_exists(_die, "played_turn") || _die.played_turn != oCombat.turn_count) return false;
	if (variable_struct_exists(_die, "built_slot") && _die.built_slot) return combat_built_die_can_return(_die);
	return !(variable_struct_exists(_die, "play_locked") && _die.play_locked);
}

/// @func die_play_cost(_die)
/// @desc How many plays a die uses: a coin none, a Carronade (heavy_play) two, the rest one (F242).
function die_play_cost(_die) {
	if (!is_struct(_die)) return 1;
	if (die_has_keyword(_die, "coin")) return 0;
	if (variable_struct_exists(_die, "heavy_play") && _die.heavy_play) return 2;
	return 1;
}

/// @func deck_size()
/// @desc Every die you have this fight: the draw bag, the discard pile, your hand, the slots, the new-slot tile and any
///       gone overboard (Iron Grip, War Drum). Outside a fight, the bag.
function deck_size() {
	var _n = ds_list_size(global.dice_bag);
	if (room == rmCombat && instance_exists(oCombat)) {
		if (ds_safe_exists(global.discard_pile, ds_type_list)) _n += ds_list_size(global.discard_pile);
		if (ds_safe_exists(global.sacrifice_list, ds_type_list)) _n += ds_list_size(global.sacrifice_list);
		_n += instance_number(oDice);
		with (oCombat) {
			for (var i = 0; i < ds_list_size(action_queue); i++) _n += ds_list_size(action_queue[| i].dice_list);
			_n += array_length(overboard_dice);
		}
	}
	return _n;
}

/// @func die_face_middle(_face, _min, _max)
/// @desc Is this face one of the middle faces of the range (3-4 on a d6, 2-3 on a d4)? (Plumb Line, Spirit Level)
function die_face_middle(_face, _min, _max) {
	return _max - _min >= 2 && abs(_face - (_min + _max) / 2) <= 0.5;
}

/// @func combat_no_die_dragged()
function combat_no_die_dragged() {
	var _none = true;
	with (oDice) if (is_dragging) _none = false;
	return _none;
}

/// @func runmanager_has_keepsake_id(_id)
/// @desc Whether you own the keepsake with this _id.
function runmanager_has_keepsake_id(_id) {
	if (!instance_exists(oRunManager) || !ds_safe_exists(oRunManager.keepsakes, ds_type_list)) return false;
	for (var i = 0; i < ds_list_size(oRunManager.keepsakes); i++) if (oRunManager.keepsakes[| i]._id == _id) return true;
	return false;
}

/// @func combat_built_die_can_return(_die)
/// @desc A die that built its slot can come back (taking the slot apart) when that slot is the newest, was built this
///       turn, and nothing irreversible fired when it was built (undo_ok).
function combat_built_die_can_return(_die) {
	with (oCombat) {
		var _n = ds_list_size(action_queue);
		if (_n == 0) return false;
		var _last = action_queue[| _n - 1];
		if (ds_list_find_index(_last.dice_list, _die) == -1) return false;
		return variable_struct_exists(_last, "built_turn") && _last.built_turn == turn_count && variable_struct_exists(_last, "undo_ok") && _last.undo_ok;
	}
	return false;
}

/// @func combat_die_to_hand(_die, _sx, _sy)
/// @desc A die (struct) from a slot or the tile goes back to the hand with the same roll, flying from _sx, _sy, and
///       gives its play back (not a coin's).
function combat_die_to_hand(_die, _sx, _sy) {
	var _inst = instance_create_layer(_sx, _sy, "Instances", oDice);
	_inst.struct = clone_die(_die, "");
	_inst.struct.played_turn = -1;
	_inst.struct.built_slot = false;
	_inst.action_type = _inst.struct.action_type;
	_inst.dice_amount = _inst.struct.dice_amount;
	_inst.dice_value = _inst.struct.dice_value;
	_inst.possible_type = _inst.struct.possible_type;
	_inst.can_discard = true;
	_inst.no_tumble = true; // same roll as before: no tumble on the way back
	var _target = generate_valid_targets(1, 100)[0];
	_inst.target_x = _target[0];
	_inst.target_y = _target[1];
	dice_played = max(0, dice_played - die_play_cost(_die));
	if (die_has_keyword(_die, "coin")) coins_played_this_turn = max(0, coins_played_this_turn - 1); // Purser's die
}

/// @func combat_unbuild_slot(_slot_i, _index)
/// @desc Takes apart the newest slot (built this turn): the die at _index goes back to your hand, the other dice that
///       built it go back onto the new-slot tile (still played), any dice played into it since go back to your hand, and
///       a Shipwright's Draft play is taken back. The slot is gone; the tile is where it was.
function combat_unbuild_slot(_slot_i, _index) {
	var _slot = action_queue[| _slot_i];
	var _ink_out = (_index >= 0 && _index < ds_list_size(_slot.dice_list)) && _slot.dice_list[| _index].action_type == "INTEL";
	var _pos = (_slot_i < ds_list_size(slot_positions)) ? slot_positions[| _slot_i] : undefined;
	var _sx = is_struct(_pos) ? _pos.x + _pos.w / 2 : display_get_gui_width() / 2;
	var _sy = is_struct(_pos) ? _pos.y : display_get_gui_height() / 2;
	for (var d = 0; d < ds_list_size(_slot.dice_list); d++) {
		var _die = _slot.dice_list[| d];
		var _built = variable_struct_exists(_die, "built_slot") && _die.built_slot;
		if (_built && d != _index) {
			var _back = clone_die(_die, "temporary");
			_back.played_turn = turn_count;
			_back.play_locked = false;
			_back.built_slot = false;
			ds_list_add(global.sacrifice_list, _back);
		} else {
			combat_die_to_hand(_die, _sx, _sy);
		}
	}
	dice_allowed_this_turn_bonus -= variable_struct_exists(_slot, "draft_bonus") ? _slot.draft_bonus : 0;
	// (Bind holds a place, not a slot: taking the slot apart doesn't free it, 2026-11-24)
	ds_list_destroy(_slot.dice_list);
	ds_list_delete(action_queue, _slot_i);
	update_sacrificed_type_array();
	particle_emit(_sx, _sy + 60, "burst", c_white, 20);
	dice_played_scale = 1.2;
	dice_played_color = c_green;
	if (_ink_out) sfx_play(soInk2, AUDIO_GROUP.SFX, random_range(0.01, 0.05), 0.8);
	else sfx_play(choose(soRubble1, soRubble2, soRubble3, soRubble4), AUDIO_GROUP.SFX, random_range(0.01, 0.05), 0.2);
	add_feed_entry("You took the new slot apart.");
	runmanager_trigger_keepsakes("after_change_current_action", {});
}

/// @func combat_take_back_blocked(_slot_i, _index)
/// @desc Why a die can't come back out of slot _slot_i, or "". Slots fill left to right: a slot can't lose its action
///       while a later slot has dice. A slot keeps its action if other coloured dice stay in it, or if it's a built slot
///       with its own type (defined_type), so neither case blocks.
function combat_take_back_blocked(_slot_i, _index) {
	if (_slot_i < 0 || _slot_i >= ds_list_size(action_queue)) return "";
	var _slot = action_queue[| _slot_i];
	var _def = variable_struct_exists(_slot, "defined_type") ? _slot.defined_type : "None";
	if (_def != "None" && _def != "") return "";
	var _list = _slot.dice_list;
	for (var k = 0; k < ds_list_size(_list); k++) if (k != _index && _list[| k].possible_type != "None") return "";
	for (var j = _slot_i + 1; j < ds_list_size(action_queue); j++) {
		if (!slot_is_locked(j) && ds_list_size(action_queue[| j].dice_list) > 0) return "Take back later slots' dice first, or slot " + string(_slot_i + 1) + " loses its action.";
	}
	return "";
}

/// @func combat_take_back(_slot_i, _index)
/// @desc Takes a die played this turn out of a slot (or off the new-slot tile, _slot_i -1) and back to the hand with the
///       same roll, giving its play back. Its "when played" effects don't fire again if it's replayed (played_uids).
function combat_take_back(_slot_i, _index) {
	var _slot = undefined;
	var _list = global.sacrifice_list;
	var _pos = new_tile_pos;
	if (_slot_i >= 0) {
		if (_slot_i >= ds_list_size(action_queue)) return;
		_slot = action_queue[| _slot_i];
		_list = _slot.dice_list;
		_pos = (_slot_i < ds_list_size(slot_positions)) ? slot_positions[| _slot_i] : undefined;
	}
	if (!ds_safe_exists(_list, ds_type_list) || _index < 0 || _index >= ds_list_size(_list)) return;
	var _die = _list[| _index];
	if (!die_can_take_back(_die)) return;
	if (tutorial_active()) global.tut.took_back = true; // the guided fight's take-back step
	// a die that built its slot: the slot comes apart (combat_unbuild_slot)
	if (_slot != undefined && variable_struct_exists(_die, "built_slot") && _die.built_slot) {
		combat_unbuild_slot(_slot_i, _index);
		return;
	}

	// slots fill left to right: a slot can't lose its action while a later slot has dice in it (combat_take_back_blocked)
	if (_slot != undefined && combat_take_back_blocked(_slot_i, _index) != "") {
		throw_error("Take back later dice first", combat_take_back_blocked(_slot_i, _index));
		return;
	}
	ds_list_delete(_list, _index);

	// back in hand, flying from where it was
	var _sx = is_struct(_pos) ? _pos.x + _pos.w / 2 : display_get_gui_width() / 2;
	var _sy = is_struct(_pos) ? _pos.y : display_get_gui_height() / 2;
	combat_die_to_hand(_die, _sx, _sy);
	dice_played_scale = 1.2;
	dice_played_color = c_green;
	if (_die.action_type == "INTEL") sfx_play(soInk2, AUDIO_GROUP.SFX, random_range(0.01, 0.05), 0.8);
	else sfx_play(choose(soClack1, soClack2, soClack3, soClack4), AUDIO_GROUP.SFX, random_range(0.01, 0.05), 0.6); // the same clack as playing a die (rubble is for slots made and destroyed)

	if (_slot != undefined) {
		slot_recompute_types(_slot);
		// a starting slot left with only neutral dice has no type: they come back too
		if (_slot.possible_type == "None") {
			for (var d = ds_list_size(_slot.dice_list) - 1; d >= 0; d--) {
				if (d < ds_list_size(_slot.dice_list) && die_can_take_back(_slot.dice_list[| d])) combat_take_back(_slot_i, d);
			}
		}
	} else {
		update_sacrificed_type_array();
	}

	// keepsakes that read the queue (Single Focus) work it out again
	runmanager_trigger_keepsakes("after_change_current_action", {});
}

/// @func combat_rerolls_total()
/// @desc Rerolls this turn: only the ones bought with insight.
function combat_rerolls_total() {
	return oCombat.rerolls_bought;
}

/// @func combat_redraws_total()
/// @desc Redraws this turn: only the ones bought with insight.
function combat_redraws_total() {
	return oCombat.redraws_bought;
}

/// @func combat_insight_can(_cost)
/// @desc Can you spend this much insight now? (your turn, enough of it, not Blotted)
function combat_insight_can(_cost) {
	return oCombat.state == CombatState.PLAYER_INPUT && !oCombat.show_rewards && !intel_is_blotted() && oCombat.player_intel >= _cost;
}

/// @func combat_insight_spend(_cost)
/// @desc Spends insight if you have it (a "-N" floats off the eye); otherwise says why not. True if spent.
function combat_insight_spend(_cost) {
	with (oCombat) {
		if (state != CombatState.PLAYER_INPUT || show_rewards) return false;
		if (intel_is_blotted() || player_intel < _cost) {
			throw_error("Not enough ink", "That costs " + string(_cost) + " ink. You have " + string(max(0, player_intel)) + ".");
			return false;
		}
		player_intel -= _cost;
		ink_actions_this_turn += 1; // Calligrapher's die: one per ink action, not per ink (Jared, 2026-11-24)
		var _num = spawn_floating_number("player", _cost, -1, global.text_intel, -1, -1, 0);
		_num.x += 20;
		_num.y -= 20;
		sfx_play(choose(soPaper1, soPaper2, soPaper3, soPaper4), AUDIO_GROUP.SFX, 0.05, 1); // ink spent: a rustle of paper
		sfx_play(choose(soInk1, soInk2), AUDIO_GROUP.SFX, 0.05, 0.8); // and the ink itself (Jared, 2026-12-03)
		return true;
	}
	return false;
}

/// @func combat_reveal_cost()
/// @desc Seeing one enemy's exact values: always 1 ink (INSIGHT_COST_REVEAL).
function combat_reveal_cost() {
	return INSIGHT_COST_REVEAL;
}

/// @func enemy_intent_revealed(_enemy)
/// @desc Have you paid to see this enemy's exact values this turn?
function enemy_intent_revealed(_enemy) {
	return is_struct(_enemy) && variable_struct_exists(_enemy, "revealed") && _enemy.revealed;
}

/// @func combat_reveal_enemy(_enemy)
/// @desc Pays combat_reveal_cost to see this enemy's exact values this turn.
function combat_reveal_enemy(_enemy) {
	if (enemy_intent_revealed(_enemy)) return;
	with (oCombat) {
		if (combat_insight_spend(combat_reveal_cost())) {
			_enemy.revealed = true;
			insight_revealed = true; // someone's revealed: the eye opens wide
			intel_level = INTEL_LEGIBLE;
		}
	}
}

/// @func combat_buy(_what)
/// @desc Spend insight on: "reveal" (exact enemy intents this turn), "reroll", "redraw" or "play" (one more of each).
function combat_buy(_what) {
	with (oCombat) {
		switch (_what) {
			case "reveal":
				if (insight_revealed) return;
				if (combat_insight_spend(INSIGHT_COST_REVEAL)) {
					insight_revealed = true;
					intel_level = INTEL_LEGIBLE;
					add_feed_entry("You read the enemies' intent exactly.");
				}
			break;
			case "reroll": if (combat_insight_spend(INSIGHT_COST_REROLL)) rerolls_bought++; break;
			case "redraw": if (combat_insight_spend(INSIGHT_COST_REDRAW)) redraws_bought++; break;
			case "play":   if (combat_insight_spend(INSIGHT_COST_PLAY)) plays_bought++; break;
		}
	}
}

/// @func combat_reroll_die(_inst)
/// @desc Right-click a die in hand: for 3 insight it rolls again.
function combat_reroll_die(_inst) {
	if (state != CombatState.PLAYER_INPUT || show_rewards || !instance_exists(_inst) || !die_has_faces(_inst.struct)) return;
	// a reroll costs 3 insight, paid as you right-click
	if (!combat_insight_can(INSIGHT_COST_REROLL)) {
		throw_error("Not enough ink", "Rerolling a die costs " + string(INSIGHT_COST_REROLL) + " ink. You have " + string(max(0, player_intel)) + ".");
		return;
	}
	if (!combat_insight_spend(INSIGHT_COST_REROLL)) return;
	rerolls_used++;
	if (tutorial_active()) global.tut.inked = true;
	var _was = die_face_total(_inst.struct);
	var _blind = die_is_hidden(_inst.struct); // Mist: the new number isn't shown either
	combat_seed_next();
	die_roll_faces(_inst.struct, true);
	balance_add("rerolls", 1);
	balance_add("reroll_gain", die_face_total(_inst.struct) - _was);
	float_text(_inst.x, _inst.y - 70, _blind ? "Rerolled" : "Rerolled to " + string(die_face_total(_inst.struct)), c_white); // what changed (Jared, 2026-12-08)
	trigger_die_effects_single(_inst.struct, "on_die_inked", { _die_struct: _inst.struct, redrawn: false });
	_inst.roll_anim = 18; // it tumbles in place, then lands on the new roll
	particle_emit(_inst.x, _inst.y, "burst", get_dice_color(_inst.struct.possible_type), 20);
	sfx_play(choose(soRubble1, soRubble2, soRubble3, soRubble4), AUDIO_GROUP.SFX, random_range(0.01, 0.05), 0.2);
}

/// @func combat_discard_and_redraw(_inst)
/// @desc A die dropped on the discard pile in your turn: for 3 insight it's discarded and a new one is drawn. Without
///       the insight it's refused (it goes back to your hand) and says why.
function combat_discard_and_redraw(_inst) {
	if (state != CombatState.PLAYER_INPUT) return;
	if (!combat_insight_can(INSIGHT_COST_REDRAW)) {
		throw_error("Not enough ink", "Redrawing a die costs " + string(INSIGHT_COST_REDRAW) + " ink. You have " + string(max(0, player_intel)) + ".");
		return;
	}
	if (!combat_insight_spend(INSIGHT_COST_REDRAW)) return;
	discard_dice(_inst);
	dice_to_deal += 1;
	is_dealing_dice = true;
}

/// @func combat_discard_slot_building()
/// @desc End of turn: dice left on the new-slot tile (the slot wasn't built) go to the discard pile.
function combat_discard_slot_building() {
	if (!ds_safe_exists(global.sacrifice_list, ds_type_list)) return;
	for (var j = 0; j < ds_list_size(global.sacrifice_list); j++) {
		var _p = instance_create_layer(is_struct(new_tile_pos) ? new_tile_pos.x + new_tile_pos.w / 2 : gui_w / 2, is_struct(new_tile_pos) ? new_tile_pos.y : gui_h / 2, "Instances", oDiceParticle);
		_p.die_struct = clone_die(global.sacrifice_list[| j], "");
		_p.color_main = get_dice_color(_p.die_struct.possible_type);
		_p.target_x = combat_discard_spot().x;
		_p.target_y = combat_discard_spot().y - 40;
	}
	ds_list_clear(global.sacrifice_list);
	update_sacrificed_type_array();
}

/// @func enemy_is_leader(_enemy)
/// @desc An elite, or the boss in a boss fight (its biggest enemy). When one falls the others flee (combat_enemies_flee).
function enemy_is_leader(_enemy) {
	if (!is_struct(_enemy) || !variable_struct_exists(_enemy, "data")) return false;
	if (variable_struct_exists(_enemy.data, "elite") && _enemy.data.elite) return true;
	if (instance_exists(oWorldManager) && oWorldManager.current_node_type == NODE_TYPE.BOSS) {
		for (var e = 0; e < ds_list_size(oCombat.room_enemies); e++) {
			if (oCombat.room_enemies[| e].max_hp > _enemy.max_hp) return false;
		}
		return true;
	}
	return false;
}

/// @func combat_enemies_flee(_leader)
/// @desc Every other enemy still standing flees: it counts as gone (the fight can be won), fades out, and gives no gold.
function combat_enemies_flee(_leader) {
	var _any = false;
	for (var e = 0; e < ds_list_size(room_enemies); e++) {
		var _en = room_enemies[| e];
		if (_en == _leader || _en.dead) continue;
		_en.dead = true;
		_en.fled = true;
		_en.looted = true; // no bounty
		if (!_en.turn_done) enemy_turns_remaining--;
		enemies_left_this_combat--;
		enemies_to_fade_out += 1;
		ds_list_clear(_en.debuffs);
		particle_emit(_en.pos_x, _en.pos_y, "rise", c_white);
		_any = true;
	}
	if (_any) add_feed_entry("With their leader down, the rest flee!");
}

/// @func combat_turn_tokens_draw(_cx, _right_max, _y, _view)
/// @desc Your plays this turn, above End Turn, centred on _cx but never past _right_max (the slots): "N plays left",
///       then a brass token per play (dark once used; yellow if bought with insight), then a faded yellow pip for each
///       more play your insight could buy (4 each): click one to buy it. Out of plays with 4+ insight, a callout above
///       says so. Playing (or failing to) makes the tokens pulse green (or red). (_view is unused now.)
function combat_turn_tokens_draw(_cx, _right_max, _y, _view = false) {
	var _total = max(dice_allowed_per_turn, dice_played);
	var _left = max(0, dice_allowed_per_turn - dice_played);
	var _my_turn = (state == CombatState.PLAYER_INPUT && !show_rewards);
	var _buyable = 0; // plays can't be bought any more (insight rewrites the log, it doesn't add plays)
	var _r = 11, _gap = 5;
	var _dark = make_color_rgb(42, 29, 18);
	var _brass = make_color_rgb(232, 196, 106);
	var _spent = make_color_rgb(90, 69, 53);
	// extra plays just for this turn (a stowaway, a keepsake...) are green, at the end of the row, so they're used first
	// and you can see which ones won't come back (playtest, Jared 2026-11-22)
	var _extra = clamp(dice_allowed_per_turn - plays_bought - dice_allowed_per_turn_original, 0, _total);
	var _green = merge_colour(global.ui_col.bonus_ink, c_white, 0.25);

	var _n = _total + _buyable;
	var _w = _n * (_r * 2) + max(0, _n - 1) * _gap + ((_buyable > 0) ? 8 : 0); // a little space before the buyable ones
	var _x0 = min(_cx - _w / 2, _right_max - _w);

	// "N plays left", as it was
	draw_set_font(ftDefault);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_outline_text((_left == 1) ? "1 play left" : string(_left) + " plays left", c_black, dice_played_color, 2, _x0 + _w / 2, _y - 30, 1, 1, 0);

	var _hover = mouse_hovering(_x0 - 4, _y - _r - 4, _total * (_r * 2 + _gap) + 8, _r * 2 + 8, false);
	var _s = dice_played_scale;
	var _ring = merge_colour(_dark, dice_played_color, clamp((dice_played_scale - 1) * 2.5, 0, 1));
	for (var t = 0; t < _total; t++) {
		var _tx = _x0 + _r + t * (_r * 2 + _gap);
		var _on = (t < _left);
		var _paid = (t >= _total - plays_bought); // bought with insight: the last ones
		var _bonus_play = !_paid && t >= dice_allowed_per_turn - plays_bought - _extra && t < dice_allowed_per_turn - plays_bought;
		var _fill = _on ? (_paid ? global.color_intel : (_bonus_play ? _green : _brass)) : _spent;
		var _rr = _r * _s * (_hover ? 1.1 : 1);
		draw_set_color(_ring);
		draw_circle(_tx, _y, _rr + 3, false);
		draw_set_color(_fill);
		draw_circle(_tx, _y, _rr, false);
		draw_set_color(_on ? merge_colour(_fill, c_white, 0.35) : merge_colour(_fill, c_white, 0.1));
		draw_circle(_tx, _y - _rr * 0.35, _rr * 0.45, false);
		draw_set_color(_fill);
		draw_circle(_tx, _y - _rr * 0.15, _rr * 0.55, false);
	}
	if (_hover && !show_rewards) queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Plays", string(_left) + " left this turn. Coins are free." + ((_extra > 0) ? "\nGreen ones are extra." : ""));

	// the plays your insight could buy: faded yellow pips, click to buy one
	for (var b = 0; b < _buyable; b++) {
		var _bx = _x0 + 8 + _r + (_total + b) * (_r * 2 + _gap);
		var _bhover = mouse_hovering(_bx - _r - 3, _y - _r - 3, _r * 2 + 6, _r * 2 + 6, false);
		var _br = _r * (_bhover ? 1.2 : 1);
		draw_set_alpha(_bhover ? 0.95 : 0.5);
		draw_set_color(_dark);
		draw_circle(_bx, _y, _br + 3, false);
		draw_set_color(_bhover ? make_color_rgb(150, 145, 130) : make_color_rgb(110, 105, 95)); // faded grey until bought (then a yellow token)
		draw_circle(_bx, _y, _br, false);
		draw_set_alpha(1);
		draw_set_color(global.color_intel);
		for (var k = 0; k < 8; k++) draw_arc_thick_deg(_bx, _y, _br + 1, _br + 3, k * 45, k * 45 + 25, 4); // a dashed edge: not yours yet
		if (_bhover) {
			queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Buy a play", "Play one more die this turn.", undefined, 0, undefined, INSIGHT_COST_PLAY, "ink");
			if (mouse_check_button_pressed(mb_left) && global.ui_layer == UI_LAYER.BASE && combat_no_die_dragged()) combat_buy("play");
		}
	}

	// out of plays, but insight could buy more: say so above the row
	if (_left == 0 && _buyable > 0) {
		var _name = "Out of plays";
		var _desc = "Click a yellow pip to buy another play.";
		var _sz = draw_tooltip_box(0, 0, _name, _desc, undefined, 0, undefined, false, true);
		var _bx0 = clamp(_x0 + _w / 2 - _sz.w / 2, 10, display_get_gui_width() - _sz.w - 10);
		var _by0 = _y - 52 - _sz.h;
		draw_tooltip_box(_bx0, _by0, _name, _desc, undefined, 0, undefined, false, false);
		tooltip_cost_badge(_bx0 + _sz.w, _by0, INSIGHT_COST_PLAY, "ink");
	}
	draw_set_color(c_white);
	draw_set_alpha(1);
}

/// @func combat_token_symbol(_group, _x, _y, _r, _col)
/// @desc The symbol on a reroll token (a circling arrow) or a redraw token (an arrow up out of a line); plays have none.
function combat_token_symbol(_group, _x, _y, _r, _col) {
	draw_set_color(_col);
	if (_group == 1) {
		draw_arc_thick_deg(_x, _y, _r * 0.42, _r * 0.62, 50, 320, 20);
		var _hx = _x + lengthdir_x(_r * 0.52, 50), _hy = _y + lengthdir_y(_r * 0.52, 50);
		draw_triangle(_hx - _r * 0.38, _hy - _r * 0.05, _hx + _r * 0.3, _hy - _r * 0.22, _hx + _r * 0.02, _hy + _r * 0.42, false);
	} else if (_group == 2) {
		draw_line_width(_x, _y + _r * 0.35, _x, _y - _r * 0.25, max(2, _r * 0.18));
		draw_triangle(_x - _r * 0.36, _y - _r * 0.15, _x + _r * 0.36, _y - _r * 0.15, _x, _y - _r * 0.6, false);
		draw_line_width(_x - _r * 0.45, _y + _r * 0.5, _x + _r * 0.45, _y + _r * 0.5, max(2, _r * 0.16));
	}
}

// =====================================================================
// INSIGHT VIEW: the eye opens it; everything dims except what insight can buy
// =====================================================================

/// @func intent_verbs(_move)
/// @desc What an enemy's move does, in words for a sentence: "attack", "attack and block", "heal"...
function intent_verbs(_move) {
	var _parts = string_split(_move.action_type, "/");
	var _out = "";
	for (var i = 0; i < array_length(_parts); i++) {
		var _w = string_lower(_parts[i]);
		switch (_parts[i]) {
			case "ATK": _w = "attack"; break;
			case "BLK": _w = "block"; break;
			case "HEAL": _w = "heal"; break;
			case "BUFF": _w = "buff"; break;
			case "DEBUFF": _w = "debuff"; break;
		}
		_out += ((i == 0) ? "" : ((i == array_length(_parts) - 1) ? " and " : ", ")) + _w;
	}
	return _out;
}

/// @func combat_queue_holes_draw()
/// @desc Inside the log's overlay surface (subtract blend, white): cuts out just the queue's pieces, each to its own shape,
///       so they stay in full colour and nothing between them lights up: every slot to its sprite's outline (its dot
///       included) and the dice above it, the new-slot
///       tile, the End Turn button (reading Confirm; its own sprite, so the hole is exactly its outline) and the token row.
function combat_queue_holes_draw() {
	if (!instance_exists(oCombat)) return;
	with (oCombat) {
		for (var q = 0; q < ds_list_size(slot_positions); q++) {
			var _p = slot_positions[| q];
			var _has_dice = (q < ds_list_size(action_queue)) && ds_list_size(action_queue[| q].dice_list) > 0;
			// the slot's own sprite (it includes the dot under it), so the hole is its outline; the dice above it as a strip
			draw_roundrect_ext(_p.x - 8, _p.y - 8, _p.x + _p.w + 8, _p.y + _p.h + 44, 12, 12, false); // the ticket and its type marks below
			if (_has_dice) draw_roundrect_ext(_p.x - 5, _p.y - 44, _p.x + _p.w + 5, _p.y + 6, 10, 10, false);
		}
		if (is_struct(new_tile_pos)) {
			var _hd = ds_list_size(global.sacrifice_list) > 0;
			draw_roundrect_ext(new_tile_pos.x - 8, new_tile_pos.y - 8, new_tile_pos.x + new_tile_pos.w + 8, new_tile_pos.y + new_tile_pos.h + 44, 12, 12, false);
			if (_hd) draw_roundrect_ext(new_tile_pos.x - 5, new_tile_pos.y - 44, new_tile_pos.x + new_tile_pos.w + 5, new_tile_pos.y + 6, 10, 10, false);
		}
		if (variable_instance_exists(id, "end_turn_draw")) {
			var _et = end_turn_draw;
			draw_roundrect_ext(_et.x1 - 10, _et.y1 - 10, _et.x2 + 10, _et.y2 + 10, 20, 20, false); // End Turn (reading Confirm)
		}
	}
}

/// @func combat_insight_phase_worth()
/// @desc Is there anything your ink could do right now? (the cheapest: a reveal, or a reroll or redraw at 3)
function combat_insight_phase_worth() {
	return combat_insight_can(min(combat_reveal_cost(), INSIGHT_COST_REROLL, INSIGHT_COST_REDRAW));
}

/// @func combat_redraw_die(_inst)
/// @desc In the insight phase: for 3 ink, a die in hand is discarded and a new one dealt (it rolls as it comes).
function combat_redraw_die(_inst) {
	if (!instance_exists(_inst) || !combat_insight_spend(INSIGHT_COST_REDRAW)) return;
	float_text(_inst.x, _inst.y - 70, "Redrawn", c_white); // what changed
	if (tutorial_active()) global.tut.inked = true;
	trigger_die_effects_single(_inst.struct, "on_die_inked", { _die_struct: _inst.struct, redrawn: true });
	discard_dice(_inst);
	dice_to_deal += 1;
	is_dealing_dice = true;
}

/// @func reward_pick_pips(_cx, _y, _picks, _taken, [_lost])
/// @desc How many you may take on a reward page, as pips under its "Choose..." line (Jared, 2026-11-24): a brass pip per
///       pick, filled once taken; _lost grey crossed pips for what the picks cost you (the cards you won't get).
function reward_pick_pips(_cx, _y, _picks, _taken, _lost = 0) {
	var _gap = 30, _n = _picks + _lost;
	var _x0 = _cx - (_n - 1) * _gap / 2;
	for (var i = 0; i < _n; i++) {
		var _x = _x0 + i * _gap;
		draw_set_color(global.ui_col.ink);
		draw_circle(_x, _y, 12, false);
		if (i < _picks) {
			draw_set_color(global.ui_col.brass);
			draw_circle(_x, _y, 10, false);
			if (i >= _taken) { draw_set_color(global.ui_col.ink); draw_circle(_x, _y, 6.5, false); } // still to take: hollow
		} else {
			draw_set_color(make_color_rgb(90, 86, 80));
			draw_circle(_x, _y, 10, false);
			draw_set_color(global.ui_col.ink);
			draw_line_width(_x - 6, _y + 6, _x + 6, _y - 6, 2.5);
		}
	}
	draw_set_color(c_white);
}

/// @func combat_seed_next()
/// @desc The fight's random numbers, made repeatable (2026-11-24): oCombat.fight_seed comes from the node (saved with
///       it), and at every point where the fight rolls something that matters (the start, each turn's enemy moves, each die
///       dealt, each reroll or rewrite, each action resolving) the generator is restarted from that seed plus a running
///       count. Cosmetic randomness (particles, sound pitch) can't then shift what the game rolls, so a reloaded fight, and
///       the same choices in it, come out the same.
function combat_seed_next() {
	if (room != rmCombat || !instance_exists(oCombat) || !variable_instance_exists(oCombat, "fight_seed")) return;
	oCombat.seed_n++;
	random_set_seed((oCombat.fight_seed + oCombat.seed_n * 7919) mod 2147483647);
}

/// @func combat_insight_view_set(_open)
/// @desc Opens or closes the insight phase. While it's open the rest of the screen ignores the mouse (UI_LAYER.POPUP).
function combat_insight_view_set(_open) {
	with (oCombat) {
		if (insight_view == _open) return;
		insight_view = _open;
		insight_view_age = 0; // frames open (oCombat Step): the click that opened it can't also close it
		ink_strokes = []; // doodles are only on the log while it's open
		ink_drag_enemy = undefined;
		ink_drawing = false;
		global.ui_layer = _open ? UI_LAYER.POPUP : UI_LAYER.BASE;
		if (_open) sfx_play(soQuillStart, AUDIO_GROUP.UI, 0.05, 0.8); // the quill takes up the log
		else sfx_play(soQuill, AUDIO_GROUP.UI, 0.1, 0.5);
		ink_writing_snd = sfx_loop(ink_writing_snd, false, soWriting, AUDIO_GROUP.SFX);
	}
}

/// @func combat_insight_part_draw(_x1, _y1, _x2, _y2, _afford, _hover, _pulse, _cost, _label, _coin_left)
/// @desc One half of an intent in insight view: a yellow outline (grey if you can't afford it) and its cost on a coin at
///       its top corner (left or right). _label is unused (the hover says what it does).
function combat_insight_part_draw(_x1, _y1, _x2, _y2, _afford, _hover, _pulse, _cost, _label, _coin_left) {
	var _col = _afford ? global.color_intel : make_color_rgb(120, 110, 80);
	var _grow = _afford ? (_hover ? 4 : _pulse * 2) : 0;
	draw_set_color(_col);
	for (var k = 0; k < (_hover ? 4 : 2); k++) draw_roundrect_ext(_x1 - k - _grow, _y1 - k - _grow, _x2 + k + _grow, _y2 + k + _grow, 16, 16, true);
	var _cx = _coin_left ? _x1 : _x2, _cy = _y1;
	draw_set_color(c_black);
	draw_circle(_cx, _cy, 17, false);
	draw_set_color(_col);
	draw_circle(_cx, _cy, 14, false);
	draw_set_font(ftDefault);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_black);
	draw_text(_cx, _cy, string(_cost));
	// (no "Reroll" / "Exact" labels: the coins and the hovers say it)
}

/// @func draw_ink_drop(_x, _y, _size)
/// @desc A drop of ink (gold-edged, dark blue-black) centred on _x, _y: marks a die that does something when inked.
function draw_ink_drop(_x, _y, _size) {
	var _tip = _y - _size * 1.5;
	// gold edge, then the ink inside it
	draw_set_color(global.color_intel);
	draw_circle(_x, _y, _size + 3, false);
	draw_triangle(_x - (_size + 3) * 0.75, _y - _size * 0.55, _x + (_size + 3) * 0.75, _y - _size * 0.55, _x, _tip - 5, false);
	draw_set_color(make_color_rgb(22, 26, 48));
	draw_circle(_x, _y, _size, false);
	draw_triangle(_x - _size * 0.72, _y - _size * 0.6, _x + _size * 0.72, _y - _size * 0.6, _x, _tip, false);
	// a glint
	draw_set_color(make_color_rgb(120, 140, 200));
	draw_circle(_x - _size * 0.35, _y - _size * 0.1, max(2, _size * 0.22), false);
	draw_set_color(c_white);
}

/// @func combat_insight_view_draw()
/// @desc The insight phase, drawn first in oRunManager Draw GUI End (so the dice dim too): the screen darkens except
///       the enemy intents and the dice in your hand, which your quill can rewrite. Each intent is split in two: its
///       move (left) rerolled for 6, its numbers (right) shown exactly for 2 (1 each with several enemies). Each die
///       in hand is drawn again on top, edged in yellow: left-click rerolls it (3), right-click redraws it (3). Every
///       one has a tooltip with its cost tag; the cursor is a quill (cursor_draw). End Turn reads "Confirm"
///       (drawn in its place, the queue left in full colour); it, the inkwell or Enter closes the log, and the inkwell
///       opens it any time on your turn. The cursor is always the quill; what it can act on grows and gets a thick ink
///       outline when hovered (ink_hover_outline_circle / _rect, 2026-12-03).
function combat_insight_view_draw() {
	if (!instance_exists(oCombat) || !oCombat.insight_view) return;
	with (oCombat) {
		var _gw = display_get_gui_width(), _gh = display_get_gui_height();
		var _top = ui_top_bar_h();
		var _pad = 14;

		// the overlay: dark, with the intents and your hand cut out of it (subtract blend), so they show at full colour
		if (!surface_exists(insight_surf)) insight_surf = surface_create(_gw, _gh);
		surface_set_target(insight_surf);
		draw_clear_alpha(c_black, 0.72);
		gpu_set_blendmode(bm_subtract);
		draw_set_color(c_white);
		for (var e = 0; e < ds_list_size(room_enemies); e++) {
			var _en = room_enemies[| e];
			if (_en.dead || !variable_struct_exists(_en, "intent_rect")) continue;
			// only what your ink can afford stays in colour (Jared, 2026-11-22); the rest is drawn in ink with the page
			var _rc = !enemy_intent_revealed(_en) && intent_has_numbers(_en.intent.move) && combat_insight_can(combat_reveal_cost());
			var _wc = enemy_can_rewrite_intent(_en) && combat_insight_can(INSIGHT_COST_QUILL);
			if (!_rc && !_wc) continue;
			var _ir = _en.intent_rect;
			draw_roundrect_ext(_ir.x - _ir.w / 2 - _pad, _ir.y - _ir.h / 2 - _pad, _ir.x + _ir.w / 2 + _pad, _ir.y + _ir.h / 2 + _pad, 18, 18, false);
		}
		// the action queue's pieces stay in full colour, each cut to its own shape (combat_queue_holes_draw)
		combat_queue_holes_draw();
		gpu_set_blendmode(bm_normal);
		surface_reset_target();
		if (oRunManager.ink_capturing && surface_exists(oRunManager.ink_scene)) {
			// the ink look (F118): the frame (oRunManager Draw GUI Begin) redrawn as ink on parchment by shInk, the holes
			// above (insight_surf's clear parts) left in colour; the top bar drawn as it is
			shader_set(shInk);
			shader_set_uniform_f(shader_get_uniform(shInk, "u_texel"), 1 / surface_get_width(oRunManager.ink_scene), 1 / surface_get_height(oRunManager.ink_scene));
			shader_set_uniform_f(shader_get_uniform(shInk, "u_time"), (current_time / 1000) mod 100); // kept small: shader floats lose precision
			shader_set_uniform_f(shader_get_uniform(shInk, "u_mask_a"), 0.72);
			texture_set_stage(shader_get_sampler_index(shInk, "u_mask"), surface_get_texture(insight_surf));
			gpu_set_blendenable(false);
			draw_surface(oRunManager.ink_scene, 0, 0);
			shader_reset();
			draw_surface_part(oRunManager.ink_scene, 0, 0, _gw, _top, 0, 0);
			gpu_set_blendenable(true);
		} else {
			// no shader (or the log opened this frame): the dark overlay
			draw_surface_part(insight_surf, 0, _top, _gw, _gh - _top, 0, _top); // the top bar stays as it is
		}

		// your doodles, on the page under everything you can click (ink_doodle_step, below)
		ink_doodles_draw();

		// the inkwell: clicking it closes the log (a toggle, like Done). It's drawn last (below), so a hovered
		// action can show what it would spend
		ink_preview = 0;
		wet_shapes = []; // what gets the wet edge this frame (wet_ink_draw, below)
		ink_costs = []; // costs, drawn over it (ink_costs_draw)
		var _fk = combat_ink_pot();
		var _ink_hov = mouse_hovering(_fk.x1, _fk.y1, _fk.x2 - _fk.x1, _fk.y2 - _fk.y1, false, noone, noone, true, UI_LAYER.POPUP);
		if (_ink_hov) {
			var _tip_was_active = global.tooltip_active;
			queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Put your ink away", "Back to your dice.");
			if (!_tip_was_active) global.tooltip_keywords = []; // no glossary box under the inkwell's tip
		}
		var _ink_click = _ink_hov && mouse_check_button_pressed(mb_left);

		// done writing: End Turn reads "Done" while the log is open (oCombat Draw GUI draws it in its place); the click is
		// taken here, on the log's layer
		var _seal_click = false;
		quill_over = false; // set below when the mouse is over something the quill can change (cursor_draw)
		if (variable_instance_exists(id, "end_turn_draw")) {
			var _et = end_turn_draw;
			var _seal_hov = mouse_hovering(_et.x1, _et.y1, _et.x2 - _et.x1, _et.y2 - _et.y1, false, soSlotHover, noone, true, UI_LAYER.POPUP);
			if (_seal_hov) queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Done", "Put your ink away. Unspent ink carries over.");
			_seal_click = _seal_hov && mouse_check_button_pressed(mb_left);
			if (_seal_hov) ink_hover_outline_rect(_et.x1, _et.y1, _et.x2, _et.y2); // the quill is over it
		}
		if (_ink_hov || _seal_hov) quill_over = true; // clickable (doodling stays off)

		// each intent: icon buttons under its tag (Jared, 2026-11-22: icons, like the dice's): Rewrite (a quill: it picks a
		// different move) on the left and Reveal (an eye: its exact number) on the right (Jared, 2026-11-24)
		for (var e = 0; e < ds_list_size(room_enemies); e++) {
			var _en = room_enemies[| e];
			if (_en.dead || !variable_struct_exists(_en, "intent_rect")) continue;
			var _ir = _en.intent_rect;
			var _by = _ir.y + _ir.h / 2 + 10; // overlapping the tag's bottom edge a little (Jared, 2026-11-22)
			var _can_reveal = !enemy_intent_revealed(_en) && intent_has_numbers(_en.intent.move);
			var _can_rewrite = enemy_can_rewrite_intent(_en);
			var _n = (_can_reveal ? 1 : 0) + (_can_rewrite ? 1 : 0);
			var _rcost = combat_reveal_cost();
			var _bx = _ir.x - ((_n > 1) ? 30 : 0);
			var _rb_hov = false, _wb_hov = false, _do_reveal = false, _do_rewrite = false;
			if (_can_rewrite) {
				var _wb = ink_icon_button(_bx, _by, "rewrite", INSIGHT_COST_QUILL, combat_insight_can(INSIGHT_COST_QUILL));
				_wb_hov = _wb.hover;
				if (_wb.hover) queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Rewrite", string(_en.data.name) + " picks a different move.\nOr right-click the intent.", undefined, 0, undefined, INSIGHT_COST_QUILL, "ink");
				if (_wb.click) _do_rewrite = true;
				_bx += 60;
			}
			if (_can_reveal) {
				var _rb = ink_icon_button(_bx, _by, "reveal", _rcost, combat_insight_can(_rcost));
				_rb_hov = _rb.hover;
				if (_rb.hover) queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Reveal", "See exactly how much " + string(_en.data.name) + " will " + intent_verbs(_en.intent.move) + ".\nOr left-click the intent.", undefined, 0, undefined, _rcost, "ink");
				if (_rb.click) _do_reveal = true;
			}
			// the intent itself: left-click reveals, right-click rewrites, as a die's left and right clicks reroll and redraw
			var _ihov = !_rb_hov && !_wb_hov && _n > 0 && mouse_hovering(_ir.x, _ir.y, _ir.w, _ir.h, true, noone, noone, true, UI_LAYER.POPUP);
			if (_ihov) {
				quill_over = true;
				ink_hover_outline_rect(_ir.x - _ir.w / 2, _ir.y - _ir.h / 2, _ir.x + _ir.w / 2, _ir.y + _ir.h / 2); // the quill is over it
				if (mouse_check_button_pressed(mb_left) && _can_reveal) {
					if (combat_insight_can(_rcost)) _do_reveal = true;
					else throw_error("Not enough ink", "This costs " + string(_rcost) + " ink.");
				}
				if (mouse_check_button_pressed(mb_right) && _can_rewrite) {
					if (combat_insight_can(INSIGHT_COST_QUILL)) _do_rewrite = true;
					else throw_error("Not enough ink", "This costs " + string(INSIGHT_COST_QUILL) + " ink.");
				}
			}
			if (_do_reveal) {
				combat_reveal_enemy(_en);
				_en.intent.scale = _en.intent.start_scale * 1.4; // pop, so the change is noticed
				float_text(_ir.x, _ir.y - _ir.h / 2 - 20, "Exact values revealed", c_white);
			}
			if (_can_rewrite) {
				if (_do_rewrite) {
					if (combat_insight_spend(INSIGHT_COST_QUILL) && enemy_rewrite_intent(_en)) {
						_en.intent.scale = _en.intent.start_scale * 1.4;
						add_feed_entry("You rewrote " + string(_en.data.name) + "'s intent: " + string(_en.intent.move.move_name));
						float_text(_ir.x, _ir.y - _ir.h / 2 - 20, "Enemy intent rewritten", c_white); // what changed (Jared, 2026-12-08)
					}
				}
			}
		}

		// your dice in hand, lit above the log, each with two labelled buttons over it: Reroll and Redraw. (Left- and
		// right-clicking the die still work.) Not while it's still rolling in.
		var _rr_can = combat_insight_can(INSIGHT_COST_REROLL), _rd_can = combat_insight_can(INSIGHT_COST_REDRAW);
		var _rv_can = combat_insight_can(INSIGHT_COST_REVEAL); // Mist: turn a hidden die face up
		var _clicked = noone, _clicked_what = "";
		combat_hand_row(); // the hand in its even row (it always is now), so each die's buttons have room
		with (oDice) {
			if (still || in_slot) continue;
			var _r = 36 * scale * (1 + 0.22 * land_pop);
			var _face = tumbling ? flick_face : (die_has_faces(struct) ? die_face_total(struct) : -1);
			var _hid = !tumbling && die_has_faces(struct) && die_is_hidden(struct); // Mist
			if (_hid) _face = -2;
			var _ready = !is_dragging && !tumbling && die_has_faces(struct);
			var _hov = _ready && mouse_hovering(x, y, 84, 84, true, noone, noone, true, UI_LAYER.POPUP);
			// a die made for ink (Deepdiver: does something when rerolled or redrawn) gets a wide halo that breathes
			// faster, and an ink drop on its corner (Jared, 2026-11-20)
			var _inky = !tumbling && die_has_trigger(struct, "on_die_inked");
			var _ring_k = die_is_special(struct) ? 1.2 : 1; // edges sit outside its rarity ring
			var _lit = _rr_can || _rd_can || (_hid && _rv_can); // can't afford either: left in ink with the page (the frame under, through shInk)
			if (_lit) {
			if (_inky) {
				var _ip = 0.5 + 0.5 * sin(current_time / 110);
				draw_die_shape(x, y, _r * _ring_k * (1.36 + 0.08 * _ip), dice_value, c_white, tumble_angle, 0.3 + 0.4 * _ip);
			}
			// an ink edge, then the die itself, on top of the log. Hovered (the quill over it): it grows and the edge turns
			// into a thick dark ink outline, so you can tell a click will do something (Jared, 2026-12-03)
			var _glow = (_rr_can || _rd_can) ? (_hov ? 1 : 0.7) : 0.3;
			if (_hov && (_rr_can || _rd_can)) draw_die_shape(x, y, _r * _ring_k * 1.38, dice_value, global.ui_col.ink, tumble_angle, 0.95);
			draw_die_shape(x, y, _r * _ring_k * (_hov ? 1.28 : 1.16), dice_value, global.color_intel, tumble_angle, _glow);
			if (_rr_can || _rd_can) wet_ink_die(x, y, _r * _ring_k * (_hov ? 1.28 : 1.16), dice_value, tumble_angle); // the edge sloshes
			draw_die(x, y, _r * (_hov ? 1.14 : 1), dice_value, _face, die_colours(struct.possible_type), tumble_angle, 1, struct);
			// its keyword icons over the redrawn die, as in hand (oDice Draw GUI): they were hidden under it (Jared, 2026-11-24)
			if (!tumbling) draw_dice_keywords(struct, x, y + die_bottom_edge(dice_value, _r), 1.15 * scale, 1, "hand");
			if (_inky) draw_ink_drop(x + _r * 0.85, y - _r * 0.85, 14 * scale);
			if (!tumbling && die_is_mocked(struct)) draw_mock_mark(x, y - _r - 6, scale); // lit with it, so you see it before rerolling (B133)
			}
			var _btn_hov = false;
			if (_ready) {
				// one button over the die, redraw (Jared, 2026-12-03: clicking the die rerolls, so its button went); a
				// face-down die (Mist) also has reveal, to its left
				var _top_y = y - _r * _ring_k - 30;
				var _b2 = ink_icon_button(x + (_hid ? 30 : 0), _top_y, "redraw", INSIGHT_COST_REDRAW, _rd_can);
				if (_hid) {
					var _b3 = ink_icon_button(x - 30, _top_y, "reveal", INSIGHT_COST_REVEAL, _rv_can);
					if (_b3.hover) queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Reveal", "Turn this die face up.\nMist: dice are face down this turn.", undefined, 0, undefined, INSIGHT_COST_REVEAL, "ink");
					if (_b3.click) { _clicked = id; _clicked_what = "reveal"; }
					_btn_hov = _b3.hover;
				}
				if (_b2.hover) queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Redraw", "Discard this die and draw a new one." + (_inky ? "\n" + struct.name + ": " + struct.description : ""), undefined, 0, undefined, INSIGHT_COST_REDRAW, "ink");
				if (_b2.click) { _clicked = id; _clicked_what = "redraw"; }
				_btn_hov = _btn_hov || _b2.hover;
			}
			if (_hov && !_btn_hov) {
				// the die itself: left-click rerolls, right-click redraws
				queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Reroll or redraw", "Left-click to reroll.\nRight-click to redraw." + (die_is_mocked(struct) ? "\nMocked: it still rolls 1." : "") + (_inky ? "\n" + struct.name + ": " + struct.description : ""), undefined, 0, undefined, INSIGHT_COST_REROLL, "ink");
			}
			if (_hov) {
				other.quill_over = true;
				if (mouse_check_button_pressed(mb_left) && _rr_can) { _clicked = id; _clicked_what = "reroll"; }
				if (mouse_check_button_pressed(mb_right) && _rd_can) { _clicked = id; _clicked_what = "redraw"; }
			}
		}
		if (_clicked != noone) {
			if (_clicked_what == "reroll") combat_reroll_die(_clicked);
			else if (_clicked_what == "reveal") combat_reveal_die(_clicked);
			else combat_redraw_die(_clicked);
		}

		// the timeline track, over the log too, with its ink arrows (Earlier, Later)
		combat_timeline_draw(true);

		// the wet edge round every ink thing drawn above (shWetInk), then the costs over it, so they always read
		wet_ink_draw();
		ink_costs_draw();

		// your ink in its inkwell; what a hovered action would spend flickers
		draw_ink_pot(_ink_hov ? 1.08 : 1, ink_preview, 0, 0, false); // over its sketch on the page, no glow, no quill (the quill is your cursor); hovered, it grows

		// drawing on the page: a left click on nothing starts a stroke (Jared, 2026-11-22)
		ink_doodle_step(quill_over || _ink_hov || _seal_hov || ink_preview > 0);

		// closing: "Confirm", the inkwell (a toggle), or Enter (End Turn's key: oCombat Step). Right-click doesn't.
		if (insight_view_age > 0 && (_seal_click || _ink_click)) combat_insight_view_set(false);

		draw_set_color(c_white);
		draw_set_alpha(1);
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
	}
}

/// @func ink_button(_cx, _cy, _w, _h, _label, _cost, _ok)
/// @desc A labelled ink action in the log (Jared, 2026-11-22: label everything): a parchment pill with an ink edge, its
///       name on the left and its cost on the right as an ink drop and a number. Grows under the mouse (and its cost shows
///       on the pips, ink_preview); faded when you can't afford it. Returns { hover, click }.
/// @func ink_button_w(_label, _cost, _min_w)
/// @desc How wide ink_button draws: never narrower than its words, the drop and the number.
function ink_button_w(_label, _cost, _min_w) {
	draw_set_font(font_tip());
	return max(_min_w, string_width(_label) + string_width(string(_cost)) + 58);
}

function ink_button(_cx, _cy, _w, _h, _label, _cost, _ok) {
	_w = ink_button_w(_label, _cost, _w); // they overlapped the drop when fixed width
	draw_set_font(font_tip());
	var _hov = mouse_hovering(_cx, _cy, _w, _h, true, soSlotHover, noone, true, UI_LAYER.POPUP);
	var _s = (_hov && _ok) ? 1.08 : 1;
	var _w2 = _w * _s / 2, _h2 = _h * _s / 2;
	if (_ok) wet_ink_rect(_cx - _w2 - 2, _cy - _h2 - 2, _cx + _w2 + 2, _cy + _h2 + 2, _h / 2); // only what you can afford is wet
	var _a = _ok ? 1 : 0.5;
	draw_set_alpha(_a);
	draw_set_color(global.color_intel);
	draw_roundrect_ext(_cx - _w2 - 2, _cy - _h2 - 2, _cx + _w2 + 2, _cy + _h2 + 2, _h, _h, false);
	draw_set_color(_hov && _ok ? global.ui_col.paper_hi : global.ui_col.paper);
	draw_roundrect_ext(_cx - _w2, _cy - _h2, _cx + _w2, _cy + _h2, _h - 2, _h - 2, false);
	draw_set_font(font_tip());
	draw_set_valign(fa_middle);
	draw_set_halign(fa_left);
	draw_set_color(global.color_intel);
	draw_text(_cx - _w2 + 12, _cy + 1, _label);
	// the cost: an ink drop and its number
	var _nw = string_width(string(_cost));
	var _dx = _cx + _w2 - 14 - _nw - 12; // the drop, then the number, at the right end
	draw_circle(_dx, _cy + 3, 5, false);
	draw_triangle(_dx - 4.5, _cy + 1, _dx + 4.5, _cy + 1, _dx, _cy - 8, false);
	draw_set_halign(fa_right);
	draw_text(_cx + _w2 - 12, _cy + 1, string(_cost));
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	if (_hov) {
		oCombat.quill_over = true;
		oCombat.ink_preview = _cost;
	}
	var _click = _hov && _ok && mouse_check_button_pressed(mb_left);
	if (_hov && !_ok && mouse_check_button_pressed(mb_left)) throw_error("Not enough ink", "This costs " + string(_cost) + " ink.");
	return { hover: _hov, click: _click };
}

/// @func ink_rr_halfw(_w, _h, _rc, _dy)
/// @desc Half the width of a rounded rectangle (w by h, corner radius rc, exactly) at _dy from its middle.
function ink_rr_halfw(_w, _h, _rc, _dy) {
	var _edge = _h / 2 - _rc, _ad = abs(_dy);
	if (_ad <= _edge) return _w / 2;
	return _w / 2 - _rc + sqrt(max(0, _rc * _rc - (_ad - _edge) * (_ad - _edge)));
}

/// @func ink_rr_fill(_cx, _cy, _w, _h, _rc)
/// @desc A filled rounded rectangle with exact corner radius, in the current colour and alpha.
function ink_rr_fill(_cx, _cy, _w, _h, _rc) {
	for (var dy = -_h / 2; dy < _h / 2; dy += 1) {
		var _hw = ink_rr_halfw(_w, _h, _rc, dy + 0.5);
		draw_rectangle(_cx - _hw, _cy + dy, _cx + _hw, _cy + dy + 1, false);
	}
}

/// @func ink_rr_outline(_cx, _cy, _w, _h, _rc, _lw)
/// @desc A rounded rectangle's outline, corners true quarter circles, in the current colour and alpha.
function ink_rr_outline(_cx, _cy, _w, _h, _rc, _lw) {
	var _pts = [];
	// each corner's centre and where its quarter circle starts (angles 0 right, 90 up, as lengthdir): right-bottom, right-top, left-top, left-bottom
	var _corners = [[1, 1, 270], [1, -1, 0], [-1, -1, 90], [-1, 1, 180]];
	for (var c = 0; c < 4; c++) {
		var _ccx = _cx + _corners[c][0] * (_w / 2 - _rc), _ccy = _cy + _corners[c][1] * (_h / 2 - _rc);
		for (var k = 0; k <= 6; k++) {
			var _ang = _corners[c][2] + k * 15;
			array_push(_pts, [_ccx + lengthdir_x(_rc, _ang), _ccy + lengthdir_y(_rc, _ang)]);
		}
	}
	var _n = array_length(_pts);
	for (var i = 0; i < _n; i++) draw_line_width(_pts[i][0], _pts[i][1], _pts[(i + 1) mod _n][0], _pts[(i + 1) mod _n][1], _lw);
}

/// @func draw_ink_pot(_scale, _preview, _glow, _lift, _quill)
/// @desc Your ink in the inkwell (F403): draw_inkwell's pot shape, bigger, in clear glass with a dark rim, so the only
///       blue is the ink (Jared, 2026-12-03). The quill behind it, then the glass (body and neck, a dark rim) and the ink
///       through shInkLiquid, then your ink as a number over the bottom of the pot ("6/12", with a black stroke). The level
///       follows oCombat's ink_bar_x (it eases after your ink and lands exactly on it); ink_slosh tips and ripples the
///       surface while it moves. _preview: ink a hovered action would spend, which flickers at the top of the ink.
///       _glow 0..1: the start-of-turn pulse's halo. _lift 0..1: the quill rises out of the pot and stands up straighter
///       (hovered, ready to pick up). _quill false: no quill (the ink view, where the quill is your cursor). Below 0
///       (Blotted): draw_inkwell's spilt pot and a red number.
function draw_ink_pot(_scale = 1, _preview = 0, _glow = 0, _lift = 0, _quill = true) {
	var _p = combat_ink_pot();
	var _x = _p.cx, _y = _p.cy, _s = _p.s * _scale;
	var _amount = instance_exists(oCombat) ? oCombat.player_intel : 0;
	var _have = instance_exists(oCombat) && variable_instance_exists(oCombat, "ink_bar_x");
	var _level = _have ? clamp(oCombat.ink_bar_x, 0, INSIGHT_MAX) : clamp(_amount, 0, INSIGHT_MAX);
	var _slosh = _have ? oCombat.ink_slosh : 0;
	var _ny = _y + 22 * _s + 4; // the number, over the bottom of the pot
	if (_amount < 0) {
		draw_inkwell(_x, _y, _s, 0, true);
		ink_pot_numeral(string(_amount), _x, _ny, 30 * _scale, global.text_attack, fa_center);
		return;
	}
	// the start-of-turn pulse's halo
	if (_glow > 0) {
		draw_set_alpha(0.3 * _glow);
		draw_set_color(global.text_intel);
		draw_circle(_x, _y + 4 * _s, 34 * _s + 8 * _glow, false);
		draw_set_alpha(1);
	}
	// the quill, behind the glass: hovered, it rises out of the pot and leans less (62 degrees to 82)
	if (_quill && _amount > 0) draw_quill(_x + 2 * _s, _y - (2 + 14 * _lift) * _s, 44 * _s, 62 + 20 * _lift);
	// the glass and the ink in it
	var _sh = shInkLiquid;
	var _blink = 0.35 + 0.65 * (0.5 + 0.5 * sin(current_time / 90));
	shader_set(_sh);
	shader_set_uniform_f(shader_get_uniform(_sh, "u_cx"), _x);
	shader_set_uniform_f(shader_get_uniform(_sh, "u_cy"), _y);
	shader_set_uniform_f(shader_get_uniform(_sh, "u_s"), _s);
	shader_set_uniform_f(shader_get_uniform(_sh, "u_max"), INSIGHT_MAX);
	shader_set_uniform_f(shader_get_uniform(_sh, "u_fill"), _level);
	shader_set_uniform_f(shader_get_uniform(_sh, "u_slosh"), _slosh);
	shader_set_uniform_f(shader_get_uniform(_sh, "u_time"), (current_time / 1000) mod 100); // kept small: shader floats lose precision
	shader_set_uniform_f(shader_get_uniform(_sh, "u_amount"), _amount);
	shader_set_uniform_f(shader_get_uniform(_sh, "u_preview"), _preview);
	shader_set_uniform_f(shader_get_uniform(_sh, "u_blink"), _blink);
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_rectangle(_x - 28 * _s, _y - 23 * _s, _x + 28 * _s, _y + 27 * _s, false);
	shader_reset();
	// the number: your ink, then the most you can hold, smaller
	var _txt = string(_amount), _max_txt = "/" + string(INSIGHT_MAX);
	var _bsz = 30 * _scale, _ssz = 18 * _scale;
	var _big = ui_numeral_font(_bsz), _small = ui_numeral_font(_ssz);
	draw_set_font(_big.font);
	var _bw = string_width(_txt) * _big.scale;
	draw_set_font(_small.font);
	var _smw = string_width(_max_txt) * _small.scale;
	var _x0 = _x - (_bw + _smw) / 2;
	ink_pot_numeral(_txt, _x0, _ny, _bsz, c_white, fa_left);
	ink_pot_numeral(_max_txt, _x0 + _bw + 2, _ny + 6 * _scale, _ssz, make_color_rgb(226, 220, 238), fa_left);
	draw_set_color(c_white);
}

/// @func ink_pot_numeral(_text, _x, _y, _size, _col, _halign)
/// @desc A numeral with a black stroke round it (eight offset copies under it), so it reads over glass, ink and sand.
function ink_pot_numeral(_text, _x, _y, _size, _col, _halign) {
	var _w = max(2, _size / 14);
	for (var k = 0; k < 8; k++) ui_numeral(_text, _x + lengthdir_x(_w, k * 45), _y + lengthdir_y(_w, k * 45), _size, c_black, 1, _halign);
	ui_numeral(_text, _x, _y, _size, _col, 1, _halign);
}

/// @func float_text(_x, _y, _text, _col)
/// @desc A word or two rising from a point and fading (what an ink action changed: "2 to 5", "Exact: 7").
function float_text(_x, _y, _text, _col) {
	var _inst = instance_create_layer(_x, _y, "Instances", oDamageText);
	_inst.txt = _text;
	_inst.amount = 0;
	_inst.color_main = _col;
	_inst.num_sign = 0;
	return _inst;
}

/// @func combat_hand_row()
/// @desc The hand is one even row across the middle of the tray (Jared, 2026-11-22; first only in the ink view): the dice
///       in hand, in their left-to-right order, get evenly spaced spots and slide there. Runs every frame in a fight
///       (oCombat Step), so dealt, drawn and dropped dice all join the row; dealt dice fly straight to their spot
///       (combat_hand_row_pos).
function combat_hand_row() {
	var _dice = [];
	with (oDice) if (!still && !in_slot && !is_dragging) array_push(_dice, id); // dice flying in too: they keep their spot
	var _coming = (instance_exists(oCombat) && oCombat.is_dealing_dice) ? oCombat.dice_to_deal : 0; // spots kept for the rest of the deal
	var _n = array_length(_dice) + _coming;
	if (array_length(_dice) == 0) return;
	array_sort(_dice, function(_a, _b) { return _a.target_x - _b.target_x; });
	for (var i = 0; i < array_length(_dice); i++) {
		var _d = _dice[i];
		var _spot = combat_hand_row_pos(i, _n);
		_d.target_x = _spot.x; _d.target_y = _spot.y; // where it rests (the hand only snaps dice back from outside its area)
		if (!_d.has_rolled) continue; // still flying: it steers there itself (oDice Step)
		_d.x = lerp(_d.x, _d.target_x, 0.35); // slides there
		_d.y = lerp(_d.y, _d.target_y, 0.35);
	}
}

/// @func combat_hand_row_pos(_i, _n)
/// @desc Spot _i of _n in the hand's row: centred, up to 150 px apart, across at most half the screen, on a gentle arc
///       (Jared, 2026-11-22): the two ends level, the middle highest, rising up to 32 px as the hand grows.
function combat_hand_row_pos(_i, _n) {
	var _gw = display_get_gui_width();
	var _space = min(150, (_gw * 0.5) / max(1, _n - 1));
	var _t = (_n > 1) ? (_i - (_n - 1) / 2) / ((_n - 1) / 2) : 0; // -1 at the left end, 0 in the middle, 1 at the right
	var _h = min(32, (_n - 1) * 8);
	return { x: _gw / 2 - (_n - 1) * _space / 2 + _i * _space, y: (global.dice_safe_area_y1 + global.dice_safe_area_y2) / 2 - 15 + _h * (_t * _t) - _h / 2 };
}

// =====================================================================
// THE TIMELINE (F193, Jared 2026-11-22): every enemy move happens after one of your slots. intent.after_slot is set when
// the intent is (enemy_move_point); resolving runs your slots left to right and, before slot N+1, every move set after
// slot N (combat_enemy_due, combat_enemy_act); the rest happen after your last slot. A track over the queue shows it
// (combat_timeline_draw). The queue resets each turn (combat_queue_reset_built).
// =====================================================================

/// @func combat_enemy_due(_k)
/// @desc The first enemy whose move is set after your slot _k and hasn't happened (not dead, not done), or -1.
function combat_enemy_due(_k) {
	with (oCombat) {
		for (var e = 0; e < ds_list_size(room_enemies); e++) {
			var _en = room_enemies[| e];
			if (_en.dead || _en.turn_done) continue;
			if (variable_struct_exists(_en.intent, "after_slot") && _en.intent.after_slot == _k) return e;
		}
	}
	return -1;
}

/// @func combat_enemy_hits_tick()
/// @desc The later dice of an enemy's multi-die attack hit you one at a time (F384, Jared 2026-12-02): while any wait, the round
///       doesn't move on (oCombat Step, RESOLVE_ROUND). Returns true while it is busy. Hits of an enemy that has died or left
///       are dropped, and all of them if you've gone down.
function combat_enemy_hits_tick() {
	with (oCombat) {
		if (array_length(enemy_hits_pending) == 0) return false;
		if (global.player_hp <= 0) { enemy_hits_pending = []; return false; }
		if (enemy_hit_timer > 0) { enemy_hit_timer--; return true; }
		var _h = enemy_hits_pending[0];
		array_delete(enemy_hits_pending, 0, 1);
		var _idx = ds_list_find_index(room_enemies, _h.enemy);
		if (_idx != -1 && !_h.enemy.dead) {
			combat_seed_next();
			process_action("player", 1, _h.move.dice_value, 0, _h.enemy, _idx, "ATK", -1, undefined, _h.k, _h.k);
		}
		enemy_hit_timer = dice_delay * 0.7;
		return true;
	}
	return false;
}

/// @func combat_enemy_act(_e)
/// @desc Enemy _e does its move now (what the old enemy turn did for each enemy, one at a time). Returns true if it acted.
function combat_enemy_act(_e) {
	with (oCombat) {
		var e = _e;
		var enemy = room_enemies[| e];
		// its block lasts until it acts again, then goes; a new Block replaces it rather than stacking (Jared, 2026-11-22)
		if (!enemy.turn_done && !enemy.keep_block_between_turns) enemy.block_amount = 0;
		combat_trigger_effects("on_enemy_turn_start", { stunned_enemy: enemy });
		if (enemy.turn_done || enemy.dead) return false;
		var intent_array = string_split(enemy.intent.move.action_type, "/");
		for (var i = 0; i < array_length(intent_array); i++) {
			var _source = enemy;
			var _target = "player";
			if (intent_array[i] == "MIMIC") intent_array[i] = player_last_action_type;
			if (variable_struct_exists(enemy.intent.move, "target")) _target = enemy.intent.move.target;
			if (_target == "other") {
				// pick a living ally, or ourselves if there are none (include_self: any living enemy, himself too)
				var _others = [];
				var _self_ok = variable_struct_exists(enemy.intent.move, "include_self") && enemy.intent.move.include_self;
				for (var o = 0; o < ds_list_size(room_enemies); o++) if ((o != e || _self_ok) && !room_enemies[| o].dead) array_push(_others, o);
				var _target_index = e;
				if (array_length(_others) > 0) _target_index = _others[irandom(array_length(_others) - 1)];
				_target = room_enemies[| _target_index];
			} else if (intent_array[i] == "BLK" || intent_array[i] == "HEAL" || intent_array[i] == "BUFF") {
				_target = _source;
			}
			ds_list_add(enemy.move_history, enemy.intent.move);
			if (intent_array[i] == "EXIT") {
				ds_list_delete(room_enemies, e);
				particle_emit(enemy.pos_x, enemy.pos_y, "rise", make_color_rgb(20, 20, 20));
				enemies_left_this_combat--;
				for (var d = ds_list_size(enemy.debuffs) - 1; d >= 0; d--) ds_list_delete(enemy.debuffs, d);
				if (enemy_target_index == e) enemy_target_index = irandom(max(0, ds_list_size(room_enemies) - 1));
				else if (enemy_target_index > e) enemy_target_index--; // the list shifted down, keep pointing at the same enemy
			} else {
				combat_seed_next();
				var _mv = enemy.intent.move;
				if (intent_array[i] == "ATK" && _target == "player" && _mv.dice_amount > 1 && !intent_is_halved(enemy)) {
					// its dice hit one at a time (F384): the first now, the rest as combat_enemy_hits_tick plays them out
					process_action(_target, 1, _mv.dice_value, _mv.bonus_amount, _source, e, "ATK", -1, undefined, 0, 0);
					for (var _k = 1; _k < _mv.dice_amount; _k++) array_push(enemy_hits_pending, { enemy: enemy, move: _mv, k: _k });
					enemy_hit_timer = dice_delay * 0.7;
				} else {
					process_action(_target, _mv.dice_amount, _mv.dice_value, _mv.bonus_amount, _source, e, intent_array[i]);
				}
			}
			action_timer = action_delay;
			enemy.turn_done = true;
		}
		enemy_turns_remaining--;
		combat_trigger_effects("on_enemy_turn_end", { target: enemy });
		return true;
	}
	return false;
}

/// @func combat_queue_reset_built()
/// @desc End of round: the slots you built go (the queue resets every turn), keeping the first, and any slot a Sticky die
///       still holds. Their place bonuses are set again for where they now sit.
function combat_queue_reset_built() {
	with (oCombat) {
		for (var i = ds_list_size(action_queue) - 1; i >= 1; i--) {
			var _slot = action_queue[| i];
			if (ds_list_size(_slot.dice_list) > 0) continue; // a Sticky die keeps it
			ds_list_destroy(_slot.dice_list);
			ds_list_delete(action_queue, i);
		}
		for (var i = 0; i < ds_list_size(action_queue); i++) slot_set_position_bonus(action_queue[| i], i);
	}
}

/// @func combat_enemy_colour(_enemy)
/// @desc An enemy's colour on the timeline, from its letter (enemy.mark).
function combat_enemy_colour(_enemy) {
	var _cols = [make_color_rgb(217, 83, 79), make_color_rgb(62, 142, 208), make_color_rgb(224, 164, 58), make_color_rgb(106, 180, 90), make_color_rgb(160, 110, 200)];
	var _m = variable_struct_exists(_enemy, "mark") ? _enemy.mark : 0;
	return _cols[_m mod array_length(_cols)];
}

/// @func combat_enemy_badge(_x, _y, _enemy, _scale, _alpha)
/// @desc An enemy's letter in a circle of its colour (A, B, C...): on its intent tag and its timeline marker.
function combat_enemy_badge(_x, _y, _enemy, _scale = 1, _alpha = 1) {
	var _m = variable_struct_exists(_enemy, "mark") ? _enemy.mark : 0;
	var _font = draw_get_font(), _ha = draw_get_halign(), _va = draw_get_valign(); // put back after: callers draw on in theirs
	draw_set_alpha(_alpha);
	draw_set_color(global.ui_col.ink);
	draw_circle(_x, _y, 12 * _scale, false);
	draw_set_color(combat_enemy_colour(_enemy));
	draw_circle(_x, _y, 10 * _scale, false);
	draw_set_font(font_tip());
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_white);
	draw_text_transformed(_x, _y + 1, chr(ord("A") + (_m mod 26)), _scale, _scale, 0);
	draw_set_alpha(1);
	draw_set_font(_font);
	draw_set_halign(_ha);
	draw_set_valign(_va);
}

/// @func combat_point_x(_k)
/// @desc Where the gap after your slot _k is on screen (past your slots it carries on at the same spacing).
function combat_point_x(_k) {
	return oCombat.aq_x0 + _k * oCombat.aq_step - (oCombat.aq_step - oCombat.aq_tile_w) / 2;
}

/// @func combat_timeline_draw([_ink])
/// @desc The track over the queue (option C of docs/mockups/queue-timeline.html): a line with a numbered notch over each
///       slot and the new-slot tile, and each enemy's marker riding it at the gap where its move happens: its letter, its
///       move's icon and number, a line down to the gap. With four places always in view every marker sits at its own
///       gap, and a move that comes last sits at the end of the track, past every place (Jared, 2026-11-23); a point
///       past the last place in view would show there, its notch reading "N+". Moves in one gap stack. Done moves dim; a dead or
///       Stunned enemy's greys. Hover a marker for what and when. _ink (the ink view): drag a marker to another gap
///       for INK_COST_MOVE; hovered or held, an arrow shows either side of it.
function combat_timeline_draw(_ink = false) {
	with (oCombat) {
		if (!variable_instance_exists(id, "aq_step")) return;
		var _layer = _ink ? UI_LAYER.POPUP : UI_LAYER.BASE;
		var _n = ds_list_size(action_queue);
		var _last = max(_n + 1, aq_vis); // the last place in view (four at least): the furthest the track goes
		var _beyond = false;
		for (var e = 0; e < ds_list_size(room_enemies); e++) {
			var _en = room_enemies[| e];
			if (variable_struct_exists(_en.intent, "after_slot") && _en.intent.after_slot > _last && _en.intent.after_slot < ENEMY_POINT_LAST) _beyond = true;
		}
		// a hovered slot grows: the track lifts with it so it never covers the line
		var _lift = max(0, last_action_scale - 1);
		for (var i = 0; i < ds_list_size(tile_scale); i++) _lift = max(_lift, tile_scale[| i] - 1);
		_lift *= aq_tile_w / 2;
		var _ty = aq_y0 - 44 - _lift;
		var _row_h = 42;
		var _x_end = combat_point_x(_last) + 12;
		// the line
		draw_set_alpha(0.9);
		draw_set_color(global.ui_col.paper_hi);
		draw_line_width(aq_x0 - 6, _ty, _x_end, _ty, 4);
		// a notch and number over each slot and the tile
		draw_set_font(font_tip());
		draw_set_halign(fa_center);
		draw_set_valign(fa_bottom);
		for (var k = 1; k <= _last; k++) {
			var _cx = aq_x0 + (k - 1) * aq_step + aq_tile_w / 2;
			var _built = (k <= _n);
			draw_set_alpha(_built ? 1 : 0.5);
			draw_set_color(global.ui_col.paper_hi);
			draw_circle(_cx, _ty, 5, false);
			var _lbl = string(k) + ((k == _last && _beyond) ? "+" : "");
			var _bound = slot_is_locked(k - 1) && !show_rewards;
			var _rot = (bound_slot == k - 1) && !show_rewards;
			draw_outline_text(_lbl, global.ui_col.ink, _bound ? global.text_attack : (_rot ? global.text_heal : global.ui_col.paper_hi), 2, _cx, _ty - 8, 1, (_built || _bound || _rot) ? 1 : 0.6, 0);
			// Rot: its place's number is green all turn; the ooze itself is drawn on the slot or the tile (oCombat Draw GUI)
			if (_rot) {
				if (mouse_hovering(_cx, _ty - 12, 40, 44, true, noone, noone, true, _layer)) queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Rot", "Slot " + string(k) + " comes to half its total this turn.");
			}
			// Bind: its place's number is red all turn; the chain is drawn on the slot or the tile, built or not (oCombat Draw GUI)
			if (_bound) {
				if (mouse_hovering(_cx, _ty - 12, 40, 44, true, noone, noone, true, _layer)) queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Bind", "Slot " + string(k) + " doesn't act this turn.");
			}
		}
		draw_set_alpha(1);
		// the markers, grouped by gap: where each sits first, then drawn top row first, so a lower marker covers the lines
		// coming down from the ones stacked over it (Jared, 2026-11-22)
		var _stack = array_create(_last + 2, 0);
		var _rows = array_create(ds_list_size(room_enemies), -1);
		var _top = 0;
		for (var e = 0; e < ds_list_size(room_enemies); e++) {
			var _en = room_enemies[| e];
			if (!variable_struct_exists(_en.intent, "after_slot") || _en.intent.alpha < 0.05) continue;
			var _p = _en.intent.after_slot;
			var _gap = (_p >= ENEMY_POINT_LAST) ? _last : min(_p, _last); // "last" sits at the end of the track (Jared, 2026-11-23)
			_rows[e] = _stack[_gap]; _stack[_gap]++;
			_top = max(_top, _rows[e]);
		}
		for (var _draw_row = _top; _draw_row >= 0; _draw_row--)
		for (var e = 0; e < ds_list_size(room_enemies); e++) {
			if (_rows[e] != _draw_row) continue;
			var _en = room_enemies[| e];
			var _p = _en.intent.after_slot;
			var _gap = (_p >= ENEMY_POINT_LAST) ? _last : min(_p, _last); // "last" sits at the end of the track (Jared, 2026-11-23)
			var _gx = combat_point_x(_gap);
			var _row = _rows[e];
			var _my = _ty - 40 - _row * _row_h;
			var _grey = _en.dead || (_en.intent.move.move_name == "Stunned");
			var _a = (_grey ? 0.35 : (_en.turn_done ? 0.55 : 1)) * _en.intent.alpha;
			var _col = combat_enemy_colour(_en);
			// ink: the marker itself is dragged along the track (Jared, 2026-11-22: a grip at its right end, not a handle
			// under it, which made stacks tall). It follows the mouse and snaps to the nearest gap; let go there to move
			// the move for INK_COST_MOVE
			var _movable = _ink && !_en.dead && !_en.turn_done;
			var _can = _movable && combat_insight_can(INK_COST_MOVE);
			var _dragging = _movable && ink_drag_enemy == _en;
			var _eff = (_p >= ENEMY_POINT_LAST) ? _last : _p;
			var _k = _eff;
			if (_dragging) {
				var _mx = device_mouse_x_to_gui(0);
				_k = clamp(round((_mx - aq_x0 + (aq_step - aq_tile_w) / 2) / aq_step), 1, _last);
				_gx = clamp(_mx, combat_point_x(1), combat_point_x(_last));
				quill_over = true;
				ink_preview = (_k != _eff) ? INK_COST_MOVE : 0;
			}
			if (_ink && !_can && !_dragging) {
				// nothing your ink can do with it: left as the log draws it (the frame under, through shInk), so only what
				// you can afford stays in colour (Jared, 2026-11-22). It still says what it is
				draw_set_font(font_tip());
				var _num0 = intent_has_numbers(_en.intent.move) ? intent_number_text(_en, enemy_intent_revealed(_en) ? INTEL_LEGIBLE : INTEL_FADED) : "";
				var _w0 = 62 + 24 * (min(2, array_length(string_split(_en.intent.move.action_type, "/"))) - 1) + ((_num0 != "") ? intent_text_width(_num0) + 14 : 0); // a touch more room after the number (2026-12-03)
				if (ink_drag_enemy == undefined && mouse_hovering(_gx, _my, _w0, 34, true, noone, noone, true, _layer)) {
					queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), string(_en.data.name) + ": " + string(_en.intent.move.move_name), intent_hover_text(_en, enemy_intent_revealed(_en) ? INTEL_LEGIBLE : INTEL_FADED) + "\n" + enemy_point_text(_en));
					if (_movable && mouse_check_button_pressed(mb_left)) throw_error("Not enough ink", "Moving it costs " + string(INK_COST_MOVE) + " ink.");
				}
				continue;
			}
			// the line down from the marker to the gap (while dragged: from the track at the gap it would land in)
			draw_set_alpha(_dragging ? 0.7 : _a);
			draw_set_color(_col);
			if (_dragging) {
				draw_line_width(combat_point_x(_k), _ty - 6, combat_point_x(_k), aq_y0 - 4 - _lift, 3);
				draw_circle(combat_point_x(_k), _ty, 8, false);
				draw_set_alpha(_a);
			} else draw_line_width(_gx, _my + 17, _gx, aq_y0 - 4 - _lift, 3);
			// the marker: dark, edged in its colour; letter, icon, number
			var _num = intent_has_numbers(_en.intent.move) ? intent_number_text(_en, enemy_intent_revealed(_en) ? INTEL_LEGIBLE : INTEL_FADED) : "";
			draw_set_font(font_tip());
			var _parts = string_split(_en.intent.move.action_type, "/"); // a move that attacks and blocks shows both icons (Jared, 2026-11-28)
			var _np = min(2, array_length(_parts));
			var _w = 62 + 24 * (_np - 1) + ((_num != "") ? intent_text_width(_num) + 14 : 0) + (_movable ? 26 : 0); // room after the number (2026-12-03) and for the grip
			// hovering this enemy's intent banner pulses its marker here, so the two read as one (Jared, 2026-12-03)
			if (variable_instance_exists(id, "intent_pulse_enemy") && intent_pulse_enemy == _en && current_time < intent_pulse_until) {
				var _pp = 0.5 + 0.5 * sin(current_time / 90);
				draw_set_alpha(_a * (0.3 + 0.45 * _pp));
				draw_set_color(c_white);
				draw_roundrect_ext(_gx - _w / 2 - 8 - 4 * _pp, _my - 25 - 4 * _pp, _gx + _w / 2 + 8 + 4 * _pp, _my + 25 + 4 * _pp, 16, 16, false);
				draw_set_alpha(_a);
			}
			if (_can) wet_ink_rect(_gx - _w / 2 - 3, _my - 20, _gx + _w / 2 + 3, _my + 20, 12); // the edge sloshes: it can be moved
			draw_set_color(_col);
			draw_roundrect_ext(_gx - _w / 2 - 3, _my - 17 - 3, _gx + _w / 2 + 3, _my + 17 + 3, 12, 12, false);
			draw_set_color(make_color_rgb(42, 32, 26));
			draw_roundrect_ext(_gx - _w / 2, _my - 17, _gx + _w / 2, _my + 17, 10, 10, false);
			combat_enemy_badge(_gx - _w / 2 + 16, _my, _en, 0.9, _a);
			for (var _pi = 0; _pi < _np; _pi++) {
				var _type = _parts[_pi];
				// sIntentIcons frames: 0 attack, 1 block, 2 heal, 3 other (X), 4 unknown (?), 5 exit (smoke), 6 attack + block (not drawn yet)
			var _ix = 3, _icol = c_white;
				switch (_type) {
					case "ATK": _ix = 0; _icol = global.color_attack; break;
					case "BLK": _ix = 1; _icol = global.color_block; break;
					case "HEAL": _ix = 2; _icol = global.color_heal; break;
					case "EXIT": _ix = 5; _icol = c_orange; break;
					case "MIMIC": _ix = 0; _icol = global.color_attack; break; // the echo: the red sword
				}
				var _icx = _gx - _w / 2 + 42 + 24 * _pi;
				if (_type == "DRAIN") ui_drain_icon(_icx, _my, 0.5, _a); // the red ink pot
				else draw_sprite_ext(sIntentIcons, _ix, _icx, _my, (_np > 1) ? 0.3 : 0.36, (_np > 1) ? 0.3 : 0.36, 0, _icol, _a);
			}
			if (_num != "") {
				draw_set_halign(fa_left);
				draw_set_valign(fa_middle);
				draw_set_alpha(_a);
				draw_set_color(global.ui_col.paper_hi);
				if (intent_text_is_hits(_num)) draw_intent_text(_num, _gx - _w / 2 + 58 + 24 * (_np - 1), _my + 1, 1, global.ui_col.paper_hi, global.ui_col.paper_hi, 0, _a);
				else draw_text(_gx - _w / 2 + 58 + 24 * (_np - 1), _my + 1, _num);
			}
			if (_movable) {
				// the grip: two pale arrows pointing apart at its right end, and the cost on its corner
				var _gpx = _gx + _w / 2 - 14;
				draw_set_color(global.ui_col.paper_hi);
				draw_line_width(_gpx - 5, _my, _gpx + 5, _my, 2);
				draw_triangle(_gpx - 10, _my, _gpx - 4, _my - 5, _gpx - 4, _my + 5, false);
				draw_triangle(_gpx + 10, _my, _gpx + 4, _my - 5, _gpx + 4, _my + 5, false);
				ink_cost_pip(_gx + _w / 2, _my - 17, INK_COST_MOVE, _can);
			}
			draw_set_alpha(1);
			var _mhov = !_dragging && (ink_drag_enemy == undefined || !_ink) && mouse_hovering(_gx, _my, _w, 34, true, _movable ? soSlotHover : noone, noone, true, _layer);
			// hovered or held: an ink arrow either side, nudging outward, so it reads as something that slides (Jared, 2026-12-08)
			if (_can && (_mhov || _dragging)) {
				var _ax = _w / 2 + 12 + 3 * (0.5 + 0.5 * sin(current_time / 140));
				draw_set_color(make_color_rgb(42, 32, 26));
				draw_triangle(_gx - _ax - 10, _my, _gx - _ax, _my - 8, _gx - _ax, _my + 8, false);
				draw_triangle(_gx + _ax + 10, _my, _gx + _ax, _my - 8, _gx + _ax, _my + 8, false);
			}
			if (_mhov) {
				var _tip = intent_hover_text(_en, enemy_intent_revealed(_en) ? INTEL_LEGIBLE : INTEL_FADED) + "\n" + enemy_point_text(_en);
				if (_movable) {
					quill_over = true;
					ink_preview = INK_COST_MOVE;
					// the tip sits clear of the arrows either side (Jared, 2026-12-08)
					if (variable_global_exists("hover_rect") && is_struct(global.hover_rect)) { global.hover_rect.x1 -= 26; global.hover_rect.x2 += 26; }
					queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), string(_en.data.name) + ": " + string(_en.intent.move.move_name), "Spend " + string(INK_COST_MOVE) + " ink to drag it after a different slot.", undefined, 0, undefined, INK_COST_MOVE, "ink");
					if (mouse_check_button_pressed(mb_left)) {
						if (_can) ink_drag_enemy = _en;
						else throw_error("Not enough ink", "This costs " + string(INK_COST_MOVE) + " ink.");
					}
				} else queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), string(_en.data.name) + ": " + string(_en.intent.move.move_name), _tip);
			}
			// let go: it moves to the gap it was over (nothing spent if that's where it was)
			if (_dragging && !mouse_check_button(mb_left)) {
				ink_drag_enemy = undefined;
				if (_k != _eff && combat_insight_spend(INK_COST_MOVE)) {
					_en.intent.after_slot = _k;
					float_text(combat_point_x(_k), _my - 30, "Enemy intent moved", c_white); // what changed
				}
			}
		}
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
		draw_set_color(c_white);
	}
}

/// @func slot_is_locked(_i)
/// @desc A place that doesn't act this turn: Bind's (locked_slot) or one a Bilge-Purge Flask switched off (disabled_slots).
function slot_is_locked(_i) {
	if (!instance_exists(oCombat)) return false;
	return _i == oCombat.locked_slot || array_contains(oCombat.disabled_slots, _i);
}

/// @func combat_bind_pick()
/// @desc Which place Bind chains (or Rot rots) this turn, picked as the turn starts so it shows while you plan: slot 1 or
///       slot 2, evenly (Jared, 2026-11-24). It holds that place whether or not the slot gets built.
function combat_bind_pick() {
	return irandom(1);
}

/// @func combat_pick_debuffed_slots()
/// @desc As your turn ends, Bind (locked_slot) and Rot (bound_slot) pick a random slot with dice in it, if they're
///       waiting to (SLOT_PICK_AT_RESOLVE). Picking at turn start always hit slot 1, the only one then (the timeline resets
///       the queue each turn).
#macro SLOT_PICK_AT_RESOLVE -2
function combat_pick_debuffed_slots() {
	with (oCombat) {
		var _full = [];
		for (var i = 0; i < ds_list_size(action_queue); i++) if (ds_list_size(action_queue[| i].dice_list) > 0) array_push(_full, i);
		var _pick = function(_full) { return (array_length(_full) > 0) ? _full[irandom(array_length(_full) - 1)] : -1; };
		if (locked_slot == SLOT_PICK_AT_RESOLVE) locked_slot = _pick(_full);
		if (bound_slot == SLOT_PICK_AT_RESOLVE) {
			bound_slot = _pick(_full);
			if (bound_slot >= 0 && bound_slot < ds_list_size(slot_positions)) {
				var _sp = slot_positions[| bound_slot];
				particle_emit(_sp.x + _sp.w / 2, _sp.y + _sp.h / 2, "burst", c_green);
			}
		}
	}
}

// =====================================================================
// THE WET EDGE (Jared, 2026-11-22; docs/mockups/wet-ink-edge.html): in the ink view the edge of everything you can spend
// ink on sloshes like liquid in a container. Its shapes are collected as they're drawn (wet_ink_rect, wet_ink_circle:
// ink_button, the track's arrows), then wet_ink_draw paints them white into a mask and draws it through shWetInk, which
// moves a thin band of ink round each edge. Ink dice slosh too, but that's drawn with the die (die_style_ink, scDice).
// =====================================================================

/// @func wet_ink_rect(_x1, _y1, _x2, _y2, _r)
/// @desc Gives this rounded rect a wet ink edge this frame (the ink view only).
function wet_ink_rect(_x1, _y1, _x2, _y2, _r) {
	if (!instance_exists(oCombat) || !oCombat.insight_view) return;
	array_push(oCombat.wet_shapes, { k: 0, x1: _x1, y1: _y1, x2: _x2, y2: _y2, r: _r });
}

/// @func wet_ink_circle(_x, _y, _r)
/// @desc Gives this circle a wet ink edge this frame (the ink view only).
function wet_ink_circle(_x, _y, _r) {
	if (!instance_exists(oCombat) || !oCombat.insight_view) return;
	array_push(oCombat.wet_shapes, { k: 1, x: _x, y: _y, r: _r });
}

/// @func wet_ink_draw()
/// @desc The wet edge on this frame's shapes (above): their own edges slosh (shWetInk).
function wet_ink_draw() {
	with (oCombat) {
		if (array_length(wet_shapes) == 0) return;
		var _gw = display_get_gui_width(), _gh = display_get_gui_height();
		var _sw = max(1, _gw), _sh = max(1, _gh); // full size: the band is a few pixels thin
		if (surface_exists(wet_surf) && (surface_get_width(wet_surf) != _sw || surface_get_height(wet_surf) != _sh)) surface_free(wet_surf);
		if (!surface_exists(wet_surf)) wet_surf = surface_create(_sw, _sh);
		surface_set_target(wet_surf);
		draw_clear_alpha(c_black, 0);
		draw_set_alpha(1);
		gpu_set_blendmode(bm_add);
		var _chan = [c_red, c_lime, c_blue]; // each shape in the next channel, so the shader keeps neighbours' edges apart
		for (var i = 0; i < array_length(wet_shapes); i++) {
			var _s = wet_shapes[i];
			draw_set_color(_chan[i mod 3]);
			if (_s.k == 0) draw_roundrect_ext(_s.x1, _s.y1, _s.x2, _s.y2, _s.r, _s.r, false);
			else if (_s.k == 1) draw_circle(_s.x, _s.y, _s.r, false);
			else {
				var _p = _s.pts, _n = array_length(_p), _cx = 0, _cy = 0;
				for (var j = 0; j < _n; j++) { _cx += _p[j][0] / _n; _cy += _p[j][1] / _n; }
				draw_primitive_begin(pr_trianglelist);
				for (var j = 0; j < _n; j++) { draw_vertex(_cx, _cy); draw_vertex(_p[j][0], _p[j][1]); draw_vertex(_p[(j + 1) mod _n][0], _p[(j + 1) mod _n][1]); }
				draw_primitive_end();
			}
		}
		gpu_set_blendmode(bm_normal);
		draw_set_color(c_white);
		surface_reset_target();
		shader_set(shWetInk);
		shader_set_uniform_f(shader_get_uniform(shWetInk, "u_texel"), 1 / _sw, 1 / _sh);
		shader_set_uniform_f(shader_get_uniform(shWetInk, "u_time"), (current_time / 1000) mod 100);
		shader_set_uniform_f(shader_get_uniform(shWetInk, "u_reach"), 7);
		shader_set_uniform_f(shader_get_uniform(shWetInk, "u_col"), colour_get_red(global.color_intel) / 255, colour_get_green(global.color_intel) / 255, colour_get_blue(global.color_intel) / 255);
		draw_surface_ext(wet_surf, 0, 0, _gw / _sw, _gh / _sh, 0, c_white, 1);
		shader_reset();
	}
}

/// @func wet_ink_poly(_pts)
/// @desc Gives this polygon ([[x, y]...], convex) a wet ink edge this frame (the ink view only).
function wet_ink_poly(_pts) {
	if (!instance_exists(oCombat) || !oCombat.insight_view) return;
	array_push(oCombat.wet_shapes, { k: 2, pts: _pts });
}

/// @func wet_ink_die(_x, _y, _r, _sides, _angle)
/// @desc A die's ink edge in the ink view sloshes: its shape (die_shape_points, turned) into the wet edge's mask.
function wet_ink_die(_x, _y, _r, _sides, _angle) {
	if (_sides <= 2) { wet_ink_circle(_x, _y, _r); return; }
	var _pts = die_shape_points(_sides, _r);
	for (var i = 0; i < array_length(_pts); i++) _pts[i] = [die_rot_x(_x, _pts[i][0], _pts[i][1], _angle), die_rot_y(_y, _pts[i][0], _pts[i][1], _angle)];
	wet_ink_poly(_pts);
}

// =====================================================================
// DOODLES (Jared, 2026-11-22): in the ink view, left-drag on anything that isn't a button draws in ink on the log. Each
// stroke stays INK_DOODLE_LIFE ms (6 s) after it's finished, fading over the last 2 s; closing the log wipes them.
// =====================================================================
#macro INK_DOODLE_LIFE 6000 // Jared, 2026-11-22: a few seconds less

/// @func ink_doodle_step(_over_something)
/// @desc Called last in the ink view, after every button: starts, extends and ends strokes; drops old ones.
function ink_doodle_step(_over_something) {
	with (oCombat) {
		var _mx = device_mouse_x_to_gui(0), _my = device_mouse_y_to_gui(0);
		if (!ink_drawing && mouse_check_button_pressed(mb_left) && !_over_something && insight_view_age > 0 && _my > ui_top_bar_h()) {
			array_push(ink_strokes, { pts: [[_mx, _my, 4]], t: current_time });
			ink_drawing = true;
		}
		if (ink_drawing) {
			var _s = ink_strokes[array_length(ink_strokes) - 1];
			if (mouse_check_button(mb_left)) {
				var _l = _s.pts[array_length(_s.pts) - 1];
				var _d = point_distance(_l[0], _l[1], _mx, _my);
				if (_d >= 3 && array_length(_s.pts) < 2000) {
					var _w = lerp(_l[2], clamp(5.5 - _d * 0.12, 2, 5.5), 0.35); // a nib: thinner when quick
					array_push(_s.pts, [_mx, _my, _w]);
				}
				_s.t = current_time;
				quill_over = true; // the quill cursor while you draw
			} else {
				ink_drawing = false;
				ink_egg_check(); // a stroke finished: is it the drawing?
			}
		}
		// the quill scratches while the pen moves (soWriting, looped), and goes quiet when it stops
		if (ink_drawing && point_distance(_mx, _my, ink_pen_last[0], ink_pen_last[1]) > 1) ink_pen_still = 0;
		else ink_pen_still++;
		ink_pen_last = [_mx, _my];
		ink_writing_snd = sfx_loop(ink_writing_snd, ink_drawing && ink_pen_still < 6, soWriting, AUDIO_GROUP.SFX, 0.7);
		for (var i = array_length(ink_strokes) - 1; i >= 0; i--) {
			if (!(ink_drawing && i == array_length(ink_strokes) - 1) && current_time - ink_strokes[i].t > INK_DOODLE_LIFE) array_delete(ink_strokes, i, 1);
		}
	}
}

/// @func ink_egg_check()
/// @desc A stroke was finished in the ink view: the drawing easter eggs, each once a run (Jared, 2026-11-22): a d4
///       showing 4 (ink_egg_drawn_die), "+1" (an extra play this turn, ink_egg_plus_one) and "neow" (100 gold,
///       ink_egg_neow).
function ink_egg_check() {
	ink_egg_drawn_die();
	ink_egg_plus_one();
	ink_egg_neow();
}

/// @func ink_egg_drawn_die()
/// @desc Draw a triangle in one stroke with four pips inside it (dots or small circles: a d4 showing 4) and the drawing
///       comes off the page as a generic d4 that always rolls 4 (into your bag).
function ink_egg_drawn_die() {
	with (oCombat) {
		if (oRunManager.ink_egg_found) return;
		var _n = array_length(ink_strokes);
		for (var i = 0; i < _n; i++) {
			var _tri = ink_stroke_triangle(ink_strokes[i].pts);
			if (!is_array(_tri)) continue;
			var _dots = 0;
			var _tb = ink_stroke_bbox(ink_strokes[i].pts);
			for (var j = 0; j < _n; j++) {
				if (j == i) continue;
				var _b = ink_stroke_bbox(ink_strokes[j].pts);
				if (!ink_stroke_pip(ink_strokes[j].pts, max(_tb.w, _tb.h))) continue; // a dot or a small circle, not a line
				if (point_in_triangle(_b.cx, _b.cy, _tri[0][0], _tri[0][1], _tri[1][0], _tri[1][1], _tri[2][0], _tri[2][1])) _dots++;
			}
			if (_dots != 4) continue;
			oRunManager.ink_egg_found = true;
			var _cx = (_tri[0][0] + _tri[1][0] + _tri[2][0]) / 3, _cy = (_tri[0][1] + _tri[1][1] + _tri[2][1]) / 3;
			var _die = clone_die(global.dice_d4_none, "");
			_die.uid = global._die_uid_counter++;
			_die.min_roll_bonus = 3; // always a 4
			_die.name = "Drawn die";
			_die.description = "Always rolls 4.";
			pending_reward_die = { x: _cx, y: _cy, tx: draw_bag_centre().x, ty: draw_bag_centre().y, die: _die }; // made next Step (B108)
			ink_strokes = []; // the drawing lifts off the page as the die
			ink_drawing = false;
			particle_emit_later(_cx, _cy, "burst", global.color_intel, 30);
			particle_emit_later(_cx, _cy, "rise", global.color_gold, 12);
			sfx_play(soCoins, AUDIO_GROUP.SFX, 0.05, 0.9);
			float_text(_cx, _cy - 60, "Well drawn", c_white);
			add_feed_entry("Your drawing became a die.");
			return;
		}
	}
}

/// @func ink_stroke_bbox(_pts)
/// @desc A stroke's box: { w, h, cx, cy }.
function ink_stroke_bbox(_pts) {
	var _x1 = infinity, _y1 = infinity, _x2 = -infinity, _y2 = -infinity;
	for (var i = 0; i < array_length(_pts); i++) {
		_x1 = min(_x1, _pts[i][0]); _x2 = max(_x2, _pts[i][0]);
		_y1 = min(_y1, _pts[i][1]); _y2 = max(_y2, _pts[i][1]);
	}
	return { w: _x2 - _x1, h: _y2 - _y1, cx: (_x1 + _x2) / 2, cy: (_y1 + _y2) / 2 };
}

/// @func ink_stroke_triangle(_pts)
/// @desc If a stroke is a closed triangle, its three corners [[x, y] x3]; otherwise undefined. Corners: the point farthest
///       from the middle, the point farthest from that, then the point farthest from the line between them. It counts if
///       the ends meet, the triangle isn't thin, and every point lies close to one of its sides (a circle or a square
///       doesn't).
function ink_stroke_triangle(_pts) {
	var _c = array_length(_pts);
	if (_c < 12) return undefined;
	var _b = ink_stroke_bbox(_pts);
	var _s = max(_b.w, _b.h);
	if (_s < 60) return undefined;
	if (point_distance(_pts[0][0], _pts[0][1], _pts[_c - 1][0], _pts[_c - 1][1]) > _s * 0.3) return undefined; // not closed
	var _ia = 0, _ib = 0, _ic = 0, _best = -1;
	for (var i = 0; i < _c; i++) { var _d = point_distance(_b.cx, _b.cy, _pts[i][0], _pts[i][1]); if (_d > _best) { _best = _d; _ia = i; } }
	_best = -1;
	for (var i = 0; i < _c; i++) { var _d = point_distance(_pts[_ia][0], _pts[_ia][1], _pts[i][0], _pts[i][1]); if (_d > _best) { _best = _d; _ib = i; } }
	var _ax = _pts[_ia][0], _ay = _pts[_ia][1], _bx = _pts[_ib][0], _by = _pts[_ib][1];
	_best = -1;
	for (var i = 0; i < _c; i++) { var _d = abs((_bx - _ax) * (_pts[i][1] - _ay) - (_by - _ay) * (_pts[i][0] - _ax)); if (_d > _best) { _best = _d; _ic = i; } }
	var _cx = _pts[_ic][0], _cy = _pts[_ic][1];
	if (abs((_bx - _ax) * (_cy - _ay) - (_by - _ay) * (_cx - _ax)) / 2 < _s * _s * 0.2) return undefined; // too thin
	var _sum = 0, _max = 0;
	for (var i = 0; i < _c; i++) {
		var _px = _pts[i][0], _py = _pts[i][1];
		var _d = min(ink_seg_dist(_px, _py, _ax, _ay, _bx, _by), ink_seg_dist(_px, _py, _bx, _by, _cx, _cy), ink_seg_dist(_px, _py, _cx, _cy, _ax, _ay));
		_sum += _d;
		_max = max(_max, _d);
	}
	if (_sum / _c > _s * 0.07 || _max > _s * 0.2) return undefined;
	return [[_ax, _ay], [_bx, _by], [_cx, _cy]];
}

/// @func ink_stroke_pip(_pts, _size)
/// @desc Is a stroke a pip, inside a drawing _size across? A dot (18 px or less), or a small closed, roundish loop
///       (Jared, 2026-11-22: big circles count too).
function ink_stroke_pip(_pts, _size) {
	var _b = ink_stroke_bbox(_pts);
	var _m = max(_b.w, _b.h);
	if (_m <= 18) return true;
	if (_m > min(55, _size * 0.32)) return false;
	var _c = array_length(_pts);
	var _closed = point_distance(_pts[0][0], _pts[0][1], _pts[_c - 1][0], _pts[_c - 1][1]) <= _m * 0.5;
	var _round = _b.w >= _b.h * 0.5 && _b.h >= _b.w * 0.5;
	return _closed && _round;
}

/// @func ink_stroke_line(_pts)
/// @desc A stroke as a straight line: { dir ("h", "v" or "" if it isn't straight), len, w, h, cx, cy, x1, y1, x2, y2 }.
function ink_stroke_line(_pts) {
	var _c = array_length(_pts);
	var _b = ink_stroke_bbox(_pts);
	var _len = 0;
	for (var i = 1; i < _c; i++) _len += point_distance(_pts[i - 1][0], _pts[i - 1][1], _pts[i][0], _pts[i][1]);
	var _dx = _pts[_c - 1][0] - _pts[0][0], _dy = _pts[_c - 1][1] - _pts[0][1];
	var _dir = "";
	if (_len >= 20 && point_distance(0, 0, _dx, _dy) >= _len * 0.8) {
		if (abs(_dy) <= abs(_dx) * 0.36) _dir = "h";
		else if (abs(_dx) <= abs(_dy) * 0.36) _dir = "v";
	}
	return { dir: _dir, len: _len, w: _b.w, h: _b.h, cx: _b.cx, cy: _b.cy, x1: _b.cx - _b.w / 2, y1: _b.cy - _b.h / 2, x2: _b.cx + _b.w / 2, y2: _b.cy + _b.h / 2 };
}

/// @func ink_egg_plus_one()
/// @desc Write "+1": a horizontal and a vertical line crossing in the middle (the plus), and a tall upright stroke to
///       its right (the one). Once a run, it's an extra play this turn.
function ink_egg_plus_one() {
	with (oCombat) {
		if (oRunManager.ink_plus_found || state != CombatState.PLAYER_INPUT) return;
		var _n = array_length(ink_strokes);
		var _lines = [];
		for (var i = 0; i < _n; i++) _lines[i] = ink_stroke_line(ink_strokes[i].pts);
		for (var a = 0; a < _n; a++) {
			var _h = _lines[a];
			if (_h.dir != "h") continue;
			for (var b = 0; b < _n; b++) {
				var _v = _lines[b];
				if (b == a || _v.dir != "v") continue;
				if (abs(_h.cx - _v.cx) > _h.w * 0.3 || abs(_v.cy - _h.cy) > _v.h * 0.3) continue; // they cross near the middle
				if (_h.w < _v.h * 0.5 || _h.w > _v.h * 2) continue;
				var _s = max(_h.w, _v.h), _pcx = _v.cx, _pcy = _h.cy;
				for (var k = 0; k < _n; k++) {
					if (k == a || k == b) continue;
					var _o = _lines[k];
					if (_o.cx < _pcx + _s * 0.4 || _o.cx > _pcx + _s * 2.5) continue; // to the right
					if (_o.h < _s * 0.7 || _o.w > _o.h * 0.7) continue; // tall and upright
					if (_o.y1 > _pcy || _o.y2 < _pcy) continue; // level with the plus
					oRunManager.ink_plus_found = true;
					dice_allowed_this_turn_bonus += 1;
					var _cx = (_pcx + _o.cx) / 2, _cy = _pcy;
					ink_egg_lift(_cx, _cy, "+1 play", "Your +1 became a play.");
					return;
				}
			}
		}
	}
}

/// @func ink_egg_neow()
/// @desc Write "neow" (in print or joined up). Once a run, 100 gold. Matched as a point cloud ($P recognizer,
///       ink_pdollar_*), whole and a letter at a time; the writing must be wide (3 to 9
///       times as wide as tall; ink_neow_reads). The last 1 to 8 strokes are tried, so older doodles don't spoil it.
function ink_egg_neow() {
	with (oCombat) {
		if (oRunManager.ink_neow_found) return;
		var _n = array_length(ink_strokes);
		for (var _take = 1; _take <= min(8, _n); _take++) {
			var _strokes = [];
			var _x1 = infinity, _y1 = infinity, _x2 = -infinity, _y2 = -infinity;
			for (var i = _n - _take; i < _n; i++) {
				array_push(_strokes, ink_strokes[i].pts);
				var _b = ink_stroke_bbox(ink_strokes[i].pts);
				_x1 = min(_x1, _b.cx - _b.w / 2); _x2 = max(_x2, _b.cx + _b.w / 2);
				_y1 = min(_y1, _b.cy - _b.h / 2); _y2 = max(_y2, _b.cy + _b.h / 2);
			}
			var _w = _x2 - _x1, _hh = max(1, _y2 - _y1);
			if (_w < 120 || _w / _hh < 2.6 || _w / _hh > 9) continue; // a capital N makes it taller
			if (!ink_neow_reads(_strokes)) continue;
			oRunManager.ink_neow_found = true;
			oRunManager.credits += 100;
			ink_egg_lift((_x1 + _x2) / 2, (_y1 + _y2) / 2, "+100 gold", "Neow. 100 gold.");
			return;
		}
	}
}

/// @func ink_egg_lift(_x, _y, _float, _feed)
/// @desc An ink egg paid out: the writing lifts off the page in a burst, with a word over it.
function ink_egg_lift(_x, _y, _float, _feed) {
	with (oCombat) {
		ink_strokes = [];
		ink_drawing = false;
		particle_emit_later(_x, _y, "burst", global.color_intel, 30);
		particle_emit_later(_x, _y, "rise", global.color_gold, 12);
		sfx_play(soCoins, AUDIO_GROUP.SFX, 0.05, 0.9);
		float_text(_x, _y - 60, _float, c_white);
		add_feed_entry(_feed);
	}
}

// ---- $P point-cloud recognizer (Vatavu, Anthony, Wobbrock 2012), for written words in the ink view ----
#macro INK_PDOLLAR_N 32
#macro INK_NEOW_MAX 0.95 // how close the whole writing must be to a "neow" template ($P distance)

/// @func ink_pdollar_cloud(_strokes)
/// @desc Strokes (arrays of [x, y, ...]) as a normalized cloud of INK_PDOLLAR_N points [x, y]: resampled evenly along
///       the strokes, scaled to a unit box (keeping its shape), centred on its middle.
function ink_pdollar_cloud(_strokes) {
	var _pts = [];
	for (var s = 0; s < array_length(_strokes); s++) for (var i = 0; i < array_length(_strokes[s]); i++) array_push(_pts, [_strokes[s][i][0], _strokes[s][i][1], s]);
	var _len = 0;
	for (var i = 1; i < array_length(_pts); i++) if (_pts[i][2] == _pts[i - 1][2]) _len += point_distance(_pts[i - 1][0], _pts[i - 1][1], _pts[i][0], _pts[i][1]);
	var _step = _len / (INK_PDOLLAR_N - 1);
	var _out = [[_pts[0][0], _pts[0][1]]];
	var _acc = 0;
	var i = 1;
	while (i < array_length(_pts) && _step > 0) {
		if (_pts[i][2] == _pts[i - 1][2]) {
			var _d = point_distance(_pts[i - 1][0], _pts[i - 1][1], _pts[i][0], _pts[i][1]);
			if (_acc + _d >= _step && _d > 0) {
				var _qx = _pts[i - 1][0] + ((_step - _acc) / _d) * (_pts[i][0] - _pts[i - 1][0]);
				var _qy = _pts[i - 1][1] + ((_step - _acc) / _d) * (_pts[i][1] - _pts[i - 1][1]);
				array_push(_out, [_qx, _qy]);
				array_insert(_pts, i, [_qx, _qy, _pts[i][2]]);
				_acc = 0;
			} else _acc += _d;
		}
		i++;
	}
	while (array_length(_out) < INK_PDOLLAR_N) array_push(_out, [_pts[array_length(_pts) - 1][0], _pts[array_length(_pts) - 1][1]]);
	if (array_length(_out) > INK_PDOLLAR_N) array_resize(_out, INK_PDOLLAR_N);
	var _x1 = infinity, _y1 = infinity, _x2 = -infinity, _y2 = -infinity;
	for (var k = 0; k < INK_PDOLLAR_N; k++) { _x1 = min(_x1, _out[k][0]); _x2 = max(_x2, _out[k][0]); _y1 = min(_y1, _out[k][1]); _y2 = max(_y2, _out[k][1]); }
	var _size = max(1, max(_x2 - _x1, _y2 - _y1));
	var _mx = 0, _my = 0;
	for (var k = 0; k < INK_PDOLLAR_N; k++) { _out[k][0] = (_out[k][0] - _x1) / _size; _out[k][1] = (_out[k][1] - _y1) / _size; _mx += _out[k][0]; _my += _out[k][1]; }
	_mx /= INK_PDOLLAR_N; _my /= INK_PDOLLAR_N;
	for (var k = 0; k < INK_PDOLLAR_N; k++) { _out[k][0] -= _mx; _out[k][1] -= _my; }
	return _out;
}

/// @func ink_pdollar_distance(_a, _b, _start, _limit)
/// @desc $P's cloud distance: each point of _a, from _start round, takes its nearest unmatched point of _b; earlier
///       matches weigh more. Gives up as soon as it passes _limit (it can't win then): writing "neow" froze the game
///       for a moment without this (Jared, 2026-11-23).
function ink_pdollar_distance(_a, _b, _start, _limit = infinity) {
	var _n = INK_PDOLLAR_N;
	var _used = array_create(_n, false);
	var _sum = 0;
	var i = _start;
	do {
		var _best = -1, _bd = infinity;
		for (var j = 0; j < _n; j++) {
			if (_used[j]) continue;
			var _d = point_distance(_a[i][0], _a[i][1], _b[j][0], _b[j][1]);
			if (_d < _bd) { _bd = _d; _best = j; }
		}
		_used[_best] = true;
		_sum += (1 - ((i - _start + _n) mod _n) / _n) * _bd;
		if (_sum >= _limit) return _sum;
		i = (i + 1) mod _n;
	} until (i == _start);
	return _sum;
}

/// @func ink_pdollar_match(_a, _b, _limit)
/// @desc $P's greedy match between two clouds: the smallest distance over a spread of starting points, both ways.
///       Each try gives up once it's no better than the best so far (or _limit).
function ink_pdollar_match(_a, _b, _limit = infinity) {
	var _step = floor(power(INK_PDOLLAR_N, 0.5));
	var _min = _limit;
	for (var i = 0; i < INK_PDOLLAR_N; i += _step) {
		_min = min(_min, ink_pdollar_distance(_a, _b, i, _min));
		_min = min(_min, ink_pdollar_distance(_b, _a, i, _min));
	}
	return _min;
}

/// @func ink_pdollar_templates()
/// @desc The shapes it knows, built once from letter strokes (x-height 1, letters 1 wide, 1.3 apart): "neow" in print
///       and joined up (words), and single letters for reading a word one quarter at a time (letters: n e o w, and
///       lookalikes l v c u). { words: [clouds], letters: [{ ch, cloud }] }.
function ink_pdollar_templates() {
	if (variable_global_exists("ink_pdollar_tpl")) return global.ink_pdollar_tpl;
	var _arc = function(_cx, _cy, _r, _a0, _a1, _ox) {
		var _s = [];
		for (var k = 0; k <= 12; k++) { var _a = lerp(_a0, _a1, k / 12); array_push(_s, [_ox + _cx + lengthdir_x(_r, _a), _cy + lengthdir_y(_r, _a)]); }
		return _s;
	};
	var _n = function(_ox) { return [[[_ox, 0], [_ox, 1]], [[_ox, 0.4], [_ox + 0.2, 0.05], [_ox + 0.5, 0], [_ox + 0.8, 0.05], [_ox + 1, 0.4], [_ox + 1, 1]]]; };
	var _e = method({ arc: _arc }, function(_ox) { var _c = arc(0.5, 0.5, 0.5, 0, 315, _ox); array_insert(_c, 0, [_ox, 0.5]); return [_c]; });
	var _o = method({ arc: _arc }, function(_ox) { return [arc(0.5, 0.5, 0.5, 0, 360, _ox)]; });
	var _w = function(_ox) { return [[[_ox, 0], [_ox + 0.25, 1], [_ox + 0.5, 0.3], [_ox + 0.75, 1], [_ox + 1, 0]]]; };
	var _N = function(_ox) { return [[[_ox, 1], [_ox, -0.5], [_ox + 1, 1], [_ox + 1, -0.5]]]; }; // a capital: taller than the rest
	var _n1 = function(_ox) { return [[[_ox, 0], [_ox, 1], [_ox, 0.45], [_ox + 0.2, 0.08], [_ox + 0.5, 0], [_ox + 0.8, 0.08], [_ox + 1, 0.45], [_ox + 1, 1]]]; }; // an n in one stroke: down, back up, over
	var _word = function(_parts) {
		var _all = [];
		for (var p = 0; p < array_length(_parts); p++) for (var q = 0; q < array_length(_parts[p]); q++) array_push(_all, _parts[p][q]);
		return _all;
	};
	global.ink_pdollar_tpl = {
		words: [
			ink_pdollar_cloud(_word([_n(0), _e(1.3), _o(2.6), _w(3.9)])),
			ink_pdollar_cloud(_word([_n(0), [[[1, 1], [1.3, 0.5]]], _e(1.3), [[[2.15, 0.85], [2.6, 0.5]]], _o(2.6), [[[3.6, 0.5], [3.9, 0]]], _w(3.9)])),
			ink_pdollar_cloud(_word([_N(0), _e(1.3), _o(2.6), _w(3.9)])), // "Neow" (Jared, 2026-11-22)
			ink_pdollar_cloud(_word([_n1(0), _e(1.3), _o(2.6), _w(3.9)])), // a one-stroke n (Jared, 2026-11-23: lowercase didn't read well)
			ink_pdollar_cloud(_word([_N(0), [[[1, -0.5], [1.3, 0.5]]], _e(1.3), [[[2.15, 0.85], [2.6, 0.5]]], _o(2.6), [[[3.6, 0.5], [3.9, 0]]], _w(3.9)])),
		],
		letters: [
			{ ch: "n", cloud: ink_pdollar_cloud(_n(0)) },
			{ ch: "n", cloud: ink_pdollar_cloud(_n1(0)) },
			{ ch: "e", cloud: ink_pdollar_cloud(_e(0)) },
			{ ch: "o", cloud: ink_pdollar_cloud(_o(0)) },
			{ ch: "w", cloud: ink_pdollar_cloud(_w(0)) },
			{ ch: "l", cloud: ink_pdollar_cloud([[[0, 0], [0, 1]]]) },
			{ ch: "v", cloud: ink_pdollar_cloud([[[0, 0], [0.5, 1], [1, 0]]]) },
			{ ch: "c", cloud: ink_pdollar_cloud([_arc(0.5, 0.5, 0.5, 45, 315, 0)]) },
			{ ch: "u", cloud: ink_pdollar_cloud([[[0, 0], [0, 0.6], [0.2, 0.95], [0.5, 1], [0.8, 0.95], [1, 0.6], [1, 0]]]) },
			{ ch: "N", cloud: ink_pdollar_cloud(_N(0)) },
			{ ch: "M", cloud: ink_pdollar_cloud([[[0, 1], [0, -0.5], [0.5, 0.5], [1, -0.5], [1, 1]]]) }, // so "Meow" doesn't count
			{ ch: "m", cloud: ink_pdollar_cloud([[[0, 0], [0, 1]], [[0, 0.4], [0.25, 0], [0.5, 0.4], [0.5, 1]], [[0.5, 0.4], [0.75, 0], [1, 0.4], [1, 1]]]) },
		],
	};
	return global.ink_pdollar_tpl;
}

/// @func ink_pdollar_letters(_strokes, _b1, _b2, _b3)
/// @desc Reads writing as four letters, split at fractions _b1, _b2, _b3 of its width (each part's pieces of stroke
///       matched against the letter templates). "?" for an empty part.
function ink_pdollar_letters(_strokes, _b1 = 0.25, _b2 = 0.5, _b3 = 0.75) {
	var _x1 = infinity, _x2 = -infinity;
	for (var s = 0; s < array_length(_strokes); s++) for (var i = 0; i < array_length(_strokes[s]); i++) { _x1 = min(_x1, _strokes[s][i][0]); _x2 = max(_x2, _strokes[s][i][0]); }
	var _qw = max(1, (_x2 - _x1) / 4);
	var _cols = [[], [], [], []];
	for (var s = 0; s < array_length(_strokes); s++) {
		var _cur = [], _ci = -1;
		for (var i = 0; i < array_length(_strokes[s]); i++) {
			var _p = _strokes[s][i];
			var _f = (_p[0] - _x1) / (_qw * 4);
			var _c = (_f > _b3) ? 3 : ((_f > _b2) ? 2 : ((_f > _b1) ? 1 : 0));
			if (_c != _ci) {
				if (array_length(_cur) > 0) array_push(_cols[_ci], _cur);
				_cur = [];
				_ci = _c;
			}
			array_push(_cur, _p);
		}
		if (array_length(_cur) > 0) array_push(_cols[_ci], _cur);
	}
	var _tpl = ink_pdollar_templates().letters;
	var _out = "";
	for (var c = 0; c < 4; c++) {
		if (array_length(_cols[c]) == 0) { _out += "?"; continue; }
		var _cloud = ink_pdollar_cloud(_cols[c]);
		var _best = "?", _bd = infinity;
		for (var t = 0; t < array_length(_tpl); t++) {
			var _d = ink_pdollar_match(_cloud, _tpl[t].cloud, _bd);
			if (_d < _bd) { _bd = _d; _best = _tpl[t].ch; }
		}
		_out += _best;
	}
	return _out;
}

/// @func ink_neow_reads(_strokes)
/// @desc Do these strokes say "neow" (or "Neow")? The whole looks like the word (its $P distance to a "neow" template under 0.95),
///       and read a quarter at a time it's n or N, then e or o (or c), twice, then w (or v). Calibrated on simulated
///       handwriting (2026-11-22): "now", "new", "wow", "meow", "neon", zigzags and loops don't pass.
function ink_neow_reads(_strokes) {
	var _cloud = ink_pdollar_cloud(_strokes);
	var _words = ink_pdollar_templates().words;
	var _bd = infinity;
	for (var t = 0; t < array_length(_words); t++) _bd = min(_bd, ink_pdollar_match(_cloud, _words[t], min(_bd, INK_NEOW_MAX)));
	if (_bd >= INK_NEOW_MAX) return false; // the letters are only read when the whole already looks like the word
	// read in equal quarters, and again with a wider last part (a big w)
	var _splits = [[0.25, 0.5, 0.75], [0.2, 0.4, 0.6]];
	for (var s = 0; s < 2; s++) {
		var _l = ink_pdollar_letters(_strokes, _splits[s][0], _splits[s][1], _splits[s][2]);
		if ((string_char_at(_l, 1) == "n" || string_char_at(_l, 1) == "N") && string_pos(string_char_at(_l, 2), "eoc") > 0 && string_pos(string_char_at(_l, 3), "eoc") > 0 && string_pos(string_char_at(_l, 4), "wv") > 0) return true;
	}
	return false;
}

/// @func ink_seg_dist(_px, _py, _ax, _ay, _bx, _by)
/// @desc How far a point is from the line segment a-b.
function ink_seg_dist(_px, _py, _ax, _ay, _bx, _by) {
	var _dx = _bx - _ax, _dy = _by - _ay, _l = _dx * _dx + _dy * _dy;
	var _t = (_l > 0) ? clamp(((_px - _ax) * _dx + (_py - _ay) * _dy) / _l, 0, 1) : 0;
	return point_distance(_px, _py, _ax + _t * _dx, _ay + _t * _dy);
}

/// @func ink_doodles_draw()
/// @desc The strokes, in the log's own ink, round-ended, fading out over their last 2 s.
function ink_doodles_draw() {
	with (oCombat) {
		draw_set_color(make_color_rgb(43, 28, 18));
		for (var i = 0; i < array_length(ink_strokes); i++) {
			var _s = ink_strokes[i], _p = _s.pts;
			var _age = current_time - _s.t;
			draw_set_alpha(clamp((INK_DOODLE_LIFE - _age) / 2000, 0, 1) * 0.9);
			draw_circle(_p[0][0], _p[0][1], _p[0][2] / 2, false);
			for (var j = 1; j < array_length(_p); j++) {
				draw_line_width(_p[j - 1][0], _p[j - 1][1], _p[j][0], _p[j][1], _p[j][2]);
				draw_circle(_p[j][0], _p[j][1], _p[j][2] / 2, false);
			}
		}
		draw_set_alpha(1);
		draw_set_color(c_white);
	}
}

/// @func ink_hover_outline_circle(_cx, _cy, _r)
/// @desc In the ink view, what the quill is over and can act on gets a thick dark ink outline (Jared, 2026-12-03: the
///       cursor is always the quill, so clickable things need their own feedback). A ring round a circle of radius _r.
function ink_hover_outline_circle(_cx, _cy, _r) {
	draw_set_color(global.ui_col.ink);
	for (var k = 0; k < 24; k++) draw_line_width(_cx + lengthdir_x(_r + 2, k * 15), _cy + lengthdir_y(_r + 2, k * 15), _cx + lengthdir_x(_r + 2, (k + 1) * 15), _cy + lengthdir_y(_r + 2, (k + 1) * 15), 5);
	draw_set_color(c_white);
}

/// @func ink_hover_outline_rect(_x1, _y1, _x2, _y2)
/// @desc The same thick ink outline round a rectangle (an intent tag), with rounded corners.
function ink_hover_outline_rect(_x1, _y1, _x2, _y2) {
	draw_set_color(global.ui_col.ink);
	for (var k = 0; k < 5; k++) draw_roundrect_ext(_x1 - 3 - k, _y1 - 3 - k, _x2 + 3 + k, _y2 + 3 + k, 10, 10, true);
	draw_set_color(c_white);
}

/// @func ink_icon_button(_cx, _cy, _icon, _cost, _ok)
/// @desc A round ink button with an icon, its cost as a pip at its lower right (ink_cost_pip): "reroll" (a die in a turning
///       arrow), "redraw" (a die between two swap arrows), "reveal" (an eye) or "rewrite" (a quill). Like ink_button: the pips it costs flicker on hover, faded
///       when you can't afford it, its edge sloshes (wet_ink_circle). Returns { hover, click }.
function ink_icon_button(_cx, _cy, _icon, _cost, _ok, _size = 1) {
	var _hov = mouse_hovering(_cx, _cy, 44 * _size, 44 * _size, true, soSlotHover, noone, true, UI_LAYER.POPUP);
	var _r = 20 * _size * ((_hov && _ok) ? 1.18 : 1);
	if (_ok) wet_ink_circle(_cx, _cy, _r + 2);
	if (_hov && _ok) ink_hover_outline_circle(_cx, _cy, _r + 3); // the quill is over it: a thick ink outline (2026-12-03)
	if (_hov) oCombat.quill_over = true;
	// a solid ink disc with a pale icon, black-rimmed with a shadow, so it stands out over paper and enemy art (Jared,
	// 2026-11-22: pale ones got lost under the intents). One you can't afford is grey.
	// One you can't afford is drawn like the inked page around it: parchment, an ink rim and an ink icon (Jared,
	// 2026-11-22: only what you can afford in colour)
	var _disc = _ok ? (_hov ? merge_color(global.color_intel, c_white, 0.15) : global.color_intel) : global.ui_col.paper;
	var _pale = _ok ? global.ui_col.paper_hi : global.color_intel;
	if (_ok) {
		draw_set_alpha(0.35);
		draw_set_color(c_black);
		draw_circle(_cx + 2, _cy + 3, _r + 3, false);
		draw_set_alpha(1);
		draw_circle(_cx, _cy, _r + 3, false);
	} else {
		draw_set_alpha(0.8);
		draw_set_color(global.color_intel);
		draw_circle(_cx, _cy, _r + 2, false);
	}
	draw_set_color(_disc);
	draw_circle(_cx, _cy, _r, false);
	var _ink = _disc; // the icon's cut-outs are disc coloured
	// the icon, pale on the disc
	draw_set_color(_pale);
	var _k = _r / 20;
	if (_icon == "reroll") {
		// a die, and an arrow turning round it
		draw_roundrect_ext(_cx - 5 * _k, _cy - 5 * _k, _cx + 5 * _k, _cy + 5 * _k, 3, 3, false);
		var _ar = 12 * _k, _a0 = 60, _a1 = 330;
		for (var a = _a0; a < _a1; a += 15) draw_line_width(_cx + lengthdir_x(_ar, a), _cy + lengthdir_y(_ar, a), _cx + lengthdir_x(_ar, a + 15), _cy + lengthdir_y(_ar, a + 15), 2.5 * _k);
		var _hx = _cx + lengthdir_x(_ar, _a1), _hy = _cy + lengthdir_y(_ar, _a1);
		draw_triangle(_hx + lengthdir_x(5 * _k, _a1), _hy + lengthdir_y(5 * _k, _a1), _hx - lengthdir_x(5 * _k, _a1), _hy - lengthdir_y(5 * _k, _a1), _hx + lengthdir_x(7 * _k, _a1 + 90), _hy + lengthdir_y(7 * _k, _a1 + 90), false); // the head, pointing on round
	} else if (_icon == "reveal") {
		// an eye
		draw_set_color(_pale);
		draw_ellipse(_cx - 12 * _k, _cy - 7 * _k, _cx + 12 * _k, _cy + 7 * _k, false);
		draw_set_color(_ink);
		draw_circle(_cx, _cy, 4.5 * _k, false);
		draw_set_color(_pale);
		draw_circle(_cx - 1.5 * _k, _cy - 1.5 * _k, 1.5 * _k, false); // a catch-light
	} else if (_icon == "move") {
		// two arrows pointing apart: drag it either way
		draw_line_width(_cx - 8 * _k, _cy, _cx + 8 * _k, _cy, 3 * _k);
		draw_triangle(_cx - 14 * _k, _cy, _cx - 6 * _k, _cy - 7 * _k, _cx - 6 * _k, _cy + 7 * _k, false);
		draw_triangle(_cx + 14 * _k, _cy, _cx + 6 * _k, _cy - 7 * _k, _cx + 6 * _k, _cy + 7 * _k, false);
	} else if (_icon == "rewrite") {
		// a quill, nib at the lower left
		draw_quill(_cx - 9 * _k, _cy + 10 * _k, 24 * _k, 50);
		draw_set_alpha(_ok ? 1 : 0.8);
	} else {
		// a die between two arrows going opposite ways (out for a new one)
		draw_roundrect_ext(_cx - 5 * _k, _cy - 5 * _k, _cx + 5 * _k, _cy + 5 * _k, 3, 3, false);
		draw_line_width(_cx - 12 * _k, _cy - 10 * _k, _cx + 9 * _k, _cy - 10 * _k, 2.5 * _k);
		draw_triangle(_cx + 13 * _k, _cy - 10 * _k, _cx + 7 * _k, _cy - 14 * _k, _cx + 7 * _k, _cy - 6 * _k, false);
		draw_line_width(_cx + 12 * _k, _cy + 10 * _k, _cx - 9 * _k, _cy + 10 * _k, 2.5 * _k);
		draw_triangle(_cx - 13 * _k, _cy + 10 * _k, _cx - 7 * _k, _cy + 14 * _k, _cx - 7 * _k, _cy + 6 * _k, false);
	}
	// the cost, as a pip, drawn over the wet edge (ink_costs_draw)
	ink_cost_pip(_cx + _r * 0.74, _cy + _r * 0.74, _cost, _ok);
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	if (_hov) {
		oCombat.quill_over = true;
		oCombat.ink_preview = _cost;
	}
	var _click = _hov && _ok && mouse_check_button_pressed(mb_left);
	if (_hov && !_ok && mouse_check_button_pressed(mb_left)) throw_error("Not enough ink", "This costs " + string(_cost) + " ink.");
	return { hover: _hov, click: _click };
}

/// @func ink_cost_pip(_x, _y, _cost, _ok)
/// @desc An ink cost, shown as one of your ink pips with the number in it (Jared, 2026-11-22: pips, not a drop). Queued
///       and drawn last in the ink view (ink_costs_draw), over the wet edge, so it always reads.
function ink_cost_pip(_x, _y, _cost, _ok) {
	if (!instance_exists(oCombat)) return;
	array_push(oCombat.ink_costs, { x: _x, y: _y, cost: _cost, ok: _ok });
}

/// @func ink_costs_draw()
/// @desc The ink view's costs (ink_cost_pip), 20% bigger than before.
function ink_costs_draw() {
	with (oCombat) {
		draw_set_font(font_tip());
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		for (var i = 0; i < array_length(ink_costs); i++) {
			var _c = ink_costs[i];
			draw_set_alpha(_c.ok ? 1 : 0.55);
			draw_set_color(global.text_intel);   // the pip's pale ring, as under the inkwell
			draw_circle(_c.x, _c.y, 12.5, false);
			draw_set_color(global.color_intel);
			draw_circle(_c.x, _c.y, 10.5, false);
			draw_set_color(global.text_intel);
			draw_text_transformed(_c.x, _c.y + 1, string(_c.cost), 0.96, 0.96, 0);
		}
		draw_set_alpha(1);
		draw_set_color(c_white);
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
	}
}

// =====================================================================
// MIST, TIDE PREVIEW, BARGAIN (v0.4, enemy rules in scEnemyRules)
// =====================================================================

/// @func die_is_hidden(_die)
/// @desc Mist: is this die in your hand face down? True while oCombat.dice_hidden is set (an enemy rule, on its turn) until
///       the die is revealed (combat_reveal_die) or played into a slot (apply_dice_to_slot): both stamp revealed_turn with
///       the turn count, so it clears itself the next turn. Only for dice in hand: a die in a slot is always face up.
function die_is_hidden(_die) {
	if (room != rmCombat || !instance_exists(oCombat) || !oCombat.dice_hidden || !is_struct(_die)) return false;
	return !(variable_struct_exists(_die, "revealed_turn") && _die.revealed_turn == oCombat.turn_count);
}

/// @func combat_reveal_die(_inst)
/// @desc In the ink view: for 1 ink a face-down die in hand turns face up (it still rolls as it did; only the display hid it).
function combat_reveal_die(_inst) {
	if (!instance_exists(_inst) || !die_has_faces(_inst.struct) || !die_is_hidden(_inst.struct)) return;
	if (!combat_insight_spend(INSIGHT_COST_REVEAL)) return;
	_inst.struct.revealed_turn = oCombat.turn_count;
	float_text(_inst.x, _inst.y - 70, "Rolled " + string(die_face_total(_inst.struct)), c_white);
}

/// @func combat_mist_note_draw(_cx, _cy)
/// @desc A small cloud and "Mist" while your dice are face down (oCombat Draw GUI, above the plays row). Hover says what it is.
function combat_mist_note_draw(_cx, _cy) {
	var _hov = mouse_hovering(_cx - 56, _cy - 18, 112, 36, false);
	var _s = _hov ? 1.1 : 1;
	for (var p = 0; p < 2; p++) {
		var _g = (p == 0) ? 2 : 0; // an ink outline, then the pale cloud inside it
		draw_set_color((p == 0) ? global.ui_col.ink : make_color_rgb(206, 213, 220));
		draw_circle(_cx - 38 * _s, _cy + 2 * _s, (8 * _s) + _g, false);
		draw_circle(_cx - 28 * _s, _cy - 4 * _s, (10 * _s) + _g, false);
		draw_circle(_cx - 17 * _s, _cy - 1 * _s, (8 * _s) + _g, false);
		draw_roundrect_ext(_cx - 48 * _s - _g, _cy - _g, _cx - 8 * _s + _g, _cy + 10 * _s + _g, 5, 5, false);
	}
	draw_set_font(ftDefault);
	draw_set_halign(fa_left);
	draw_set_valign(fa_middle);
	draw_outline_text("Mist", c_black, c_white, 2, _cx - 2, _cy + 2, 1, 1, 0);
	draw_set_color(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	if (_hov) queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "Mist", "Dice are face down this turn. Ink reveals one.");
}

/// @func enemy_next_moves(_enemy)
/// @desc Tide preview: the moves an "ordered" enemy with data.show_next = N makes after this turn's (an array of move structs,
///       up to N, skipping use_trigger moves). Empty when it does not show them, or is Stunned or dead.
function enemy_next_moves(_enemy) {
	var _out = [];
	if (!is_struct(_enemy) || _enemy.dead || !is_struct(_enemy.data)) return _out;
	if (!variable_struct_exists(_enemy.data, "show_next") || _enemy.data.move_order != "ordered") return _out;
	if (!ds_safe_exists(_enemy.data.moves, ds_type_list)) return _out;
	if (variable_struct_exists(_enemy, "intent") && is_struct(_enemy.intent) && is_struct(_enemy.intent.move) && _enemy.intent.move.move_name == "Stunned") return _out;
	var _n = ds_list_size(_enemy.data.moves);
	if (_n < 2) return _out;
	for (var k = 1; k <= _n && array_length(_out) < _enemy.data.show_next; k++) {
		var _m = _enemy.data.moves[| (_enemy.move_number + k) mod _n];
		if (variable_struct_exists(_m, "use_trigger")) continue; // those fire on their own trigger, not in turn
		array_push(_out, _m);
	}
	return _out;
}

/// @func enemy_next_text(_enemy)
/// @desc The Tide preview's hover words: "Next: Name, then Name."
function enemy_next_text(_enemy) {
	var _moves = enemy_next_moves(_enemy);
	var _text = "Next: ";
	for (var i = 0; i < array_length(_moves); i++) _text += ((i > 0) ? ", then " : "") + string(_moves[i].move_name);
	return _text + ".";
}

/// @func combat_move_icon_w(_move, _scale)
/// @desc How wide combat_move_icon_draw draws a move (one icon per part of a combined move, two at most).
function combat_move_icon_w(_move, _scale) {
	return sprite_get_width(sIntentIcons) * _scale * min(2, array_length(string_split(_move.action_type, "/")));
}

/// @func combat_move_icon_draw(_x, _y, _move, _scale, _alpha)
/// @desc A move's intent icon(s), centred on _x, _y, as the tag draws them but without the number: for the Tide preview.
function combat_move_icon_draw(_x, _y, _move, _scale, _alpha) {
	var _parts = string_split(_move.action_type, "/");
	var _n = min(2, array_length(_parts));
	var _w = sprite_get_width(sIntentIcons) * _scale;
	for (var i = 0; i < _n; i++) {
		var _px = _x + (i - (_n - 1) / 2) * _w;
		var _sprite = sIntentIcons, _index = 3, _col = global.ui_col.ink, _sc = _scale;
		switch (_parts[i]) {
			case "ATK": case "MIMIC": case "DRAIN": _col = global.color_attack; _index = 0; break;
			case "BLK": _col = global.color_block; _index = 1; break;
			case "HEAL": _col = global.color_heal; _index = 2; break;
			case "EXIT": _col = c_orange; _index = 5; break;
			case "SUMMON": _col = make_color_rgb(230, 150, 60); break;
			case "DEBUFF": case "BUFF":
				if (variable_struct_exists(_move, "debuff") && is_struct(_move.debuff)) {
					_sprite = sDebuffIcon;
					_index = _move.debuff.icon_index;
					_col = (_move.debuff.color == c_white) ? global.ui_col.ink : _move.debuff.color;
					_sc = _scale * 1.5;
				}
			break;
		}
		draw_sprite_ext(_sprite, _index, _px, _y, _sc, _sc, 0, _col, _alpha);
	}
}

/// @func combat_bargain_blocking()
/// @desc Is a bargain (combat_bargain_queue) holding the screen? True once your hand is dealt and nothing else is open: the
///       popup shows (combat_bargain_draw), oCombat Step keeps UI_LAYER.POPUP up so nothing under it takes a click, and
///       Enter and Tab are ignored. It ends when each queued choice has been answered (combat_bargain_resolve).
function combat_bargain_blocking() {
	if (room != rmCombat || !instance_exists(oCombat) || !variable_instance_exists(oCombat, "bargain_pending")) return false;
	if (array_length(oCombat.bargain_pending) == 0) return false;
	return oCombat.state == CombatState.PLAYER_INPUT && !oCombat.show_rewards && !oCombat.is_dealing_dice && oCombat.dice_to_deal <= 0 && !oCombat.insight_view && combat_no_die_dragged();
}

/// @func combat_bargain_resolve()
/// @desc oCombat Step, after a choice was clicked (oCombat.bargain_choice, set while drawing): takes that bargain off the queue,
///       does the option's apply() once, and hands the screen back when none are left.
function combat_bargain_resolve() {
	with (oCombat) {
		var _i = bargain_choice;
		bargain_choice = -1;
		if (array_length(bargain_pending) == 0) return;
		var _b = bargain_pending[0];
		array_delete(bargain_pending, 0, 1);
		if (_i >= 0 && _i < array_length(_b.options)) {
			var _o = _b.options[_i];
			if (is_struct(_o) && variable_struct_exists(_o, "apply") && is_callable(_o.apply)) _o.apply();
			add_feed_entry("You chose: " + string(_o.label));
		}
		sfx_play(soClick4, AUDIO_GROUP.UI, 0.05, 1);
		if (array_length(bargain_pending) == 0 && bargain_locked) {
			bargain_locked = false;
			// Step only raises the layer from BASE, so BASE is the value to give back, unless another popup took over the screen
			var _other_popup = instance_exists(oRunManager) && (oRunManager.run_over != undefined || oRunManager.new_run_offering);
			if (!insight_view && !_other_popup && global.ui_layer == UI_LAYER.POPUP) global.ui_layer = UI_LAYER.BASE;
		}
	}
}

/// @func combat_bargain_draw()
/// @desc oRunManager Draw GUI End (above the fight): the first queued bargain on a parchment page, its title and one button per
///       option (label). A click only records the choice (oCombat.bargain_choice): Step applies it, outside the drawing.
function combat_bargain_draw() {
	if (!combat_bargain_blocking()) return;
	if (global.all_input_disabled || global.ui_layer > UI_LAYER.POPUP) return; // settings, the bag view and the like sit above it
	var _b = oCombat.bargain_pending[0];
	var _gw = display_get_gui_width(), _gh = display_get_gui_height();
	var _n = array_length(_b.options);
	draw_set_alpha(0.6);
	draw_set_color(c_black);
	draw_rectangle(0, 0, _gw, _gh, false);
	draw_set_alpha(1);
	var _pw = 760, _bw = _pw - 160, _bh = 84, _gap = 18;
	draw_set_font(ftBigger);
	var _title_h = string_height_ext(string(_b.title), -1, _pw - 100);
	var _ph = 40 + _title_h + 36 + _n * _bh + max(0, _n - 1) * _gap + 44;
	var _px = (_gw - _pw) / 2, _py = (_gh - _ph) / 2;
	ui_paper(_px, _py, _px + _pw, _py + _ph, 31, global.ui_col.paper_hi);
	draw_set_halign(fa_center);
	draw_set_valign(fa_top);
	draw_set_color(global.ui_col.ink);
	draw_text_ext(_gw / 2, _py + 40, string(_b.title), -1, _pw - 100);
	var _by = _py + 40 + _title_h + 36 + _bh / 2;
	for (var i = 0; i < _n; i++) {
		var _btn = ui_primary(_gw / 2, _by, _bw, _bh, string(_b.options[i].label), true, "", UI_LAYER.POPUP);
		if (_btn.click && oCombat.bargain_choice < 0) oCombat.bargain_choice = i;
		_by += _bh + _gap;
	}
	draw_set_color(c_white);
	draw_set_alpha(1);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
}
