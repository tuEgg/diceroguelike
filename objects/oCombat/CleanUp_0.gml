// a guided fight that ends any way at all counts as the tutorial done
if (tutorial_active()) tutorial_finish();

/// oCombat - Clean Up Event

if (surface_exists(insight_surf)) surface_free(insight_surf);
if (surface_exists(wet_surf)) surface_free(wet_surf);
if (insight_view || bargain_locked) global.ui_layer = UI_LAYER.BASE;
if (ink_writing_snd != -1) audio_stop_sound(ink_writing_snd);

// dice still overboard (the fight was left some other way than winning it) go back to the bag
for (var i = 0; i < array_length(overboard_dice); i++) ds_list_add(global.dice_bag, overboard_dice[i]);
overboard_dice = [];
// an impounded die goes back to the bag if the fight is left some other way than winning it (both return calls are safe to repeat)
if (variable_global_exists("player_debuffs") && ds_safe_exists(global.player_debuffs, ds_type_list)) {
	for (var _imp = ds_list_size(global.player_debuffs) - 1; _imp >= 0; _imp--) {
		var _imp_inst = global.player_debuffs[| _imp];
		if (_imp_inst.template._id == "a2_impounded") a2_impound_return(_imp_inst);
		else if (_imp_inst.template._id == "a3c_impound") a3c_impound_release(_imp_inst);
	}
}
combat_purge_junk(); // junk never outlasts the fight

// --- Destroy temporary lists ---
if (ds_safe_exists(global.discard_pile, ds_type_list)) {
	ds_list_destroy(global.discard_pile); 
	global.discard_pile = undefined;
}
if (ds_safe_exists(global.sacrifice_list, ds_type_list)) {
	ds_list_destroy(global.sacrifice_list);
	global.sacrifice_list = undefined;
}
if (ds_safe_exists(global.sacrifice_history, ds_type_list)) {
	ds_list_destroy(global.sacrifice_history);
	global.sacrifice_history = undefined;
}
if (ds_safe_exists(reward_dice_options, ds_type_list)) ds_list_destroy(reward_dice_options);
if (ds_safe_exists(reward_consumable_options, ds_type_list)) ds_list_destroy(reward_consumable_options);
if (ds_safe_exists(reward_keepsake_options, ds_type_list)) ds_list_destroy(reward_keepsake_options);
if (ds_safe_exists(reward_list, ds_type_list)) ds_list_destroy(reward_list);
if (ds_safe_exists(room_enemies, ds_type_list)) ds_list_destroy(room_enemies);

// Free the per-fight lists each enemy owned
for (var i = 0; i < array_length(fight_enemy_records); i++) {
	var _enemy = fight_enemy_records[i];
	if (ds_safe_exists(_enemy.data.moves, ds_type_list)) ds_list_destroy(_enemy.data.moves);
	if (ds_safe_exists(_enemy.move_history, ds_type_list)) ds_list_destroy(_enemy.move_history);
	if (ds_safe_exists(_enemy.debuffs, ds_type_list)) ds_list_destroy(_enemy.debuffs);
}
