// used this visit: it lingers in hand for a moment (its last pose shows), then goes back to its spot greyed out.
// A used tool skips everything below, so it can't craft again or shake the Craft button.
if (tool_used) {
	if (used_timer > 0) {
		used_timer--;
		x = device_mouse_x(0);
		y = device_mouse_y(0);
		if (used_timer <= 0) {
			is_dragging = false;
			oRunManager.holding_item = false; // put down: the bench and dice answer the mouse again
			image_blend = c_gray;
			image_alpha = 0.55;
		}
	} else {
		is_dragging = false;
		x = lerp(x, xstart, 0.2);
		y = lerp(y, ystart, 0.2);
		over_button = false;
		if (position_meeting(device_mouse_x(0), device_mouse_y(0), self)) queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "The Hammer (used)", "One use per visit.", undefined, 0, undefined);
	}
	exit;
}

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

// Get mouse position
var mx = device_mouse_x(0);
var my = device_mouse_y(0);

var hovered = position_meeting(mx, my, self) && !global.map_peek; // not under the map view

if (hovered && !is_dragging) {
	queue_tooltip(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), "The Hammer", "Smash two dice into one.", undefined, 0, undefined);
}

// --- Start dragging ---
if (!is_dragging && hovered && mouse_check_button_pressed(mb_left) && !oRunManager.holding_item) {
    is_dragging = true;
	drag_offset_x = mx - x;
	drag_offset_y = my - y;
	first_selected = true;
	oWorkbenchManager.button_text = "Combine";
}

if (is_dragging && mouse_check_button_pressed(mb_right)) {
	is_dragging = false;
}

// --- Dragging movement ---
if (is_dragging) {
	oRunManager.holding_item = true;
	x = mx;
    y = my;
	
	// Smash the hammer
	if (mouse_check_button(mb_left) && !first_selected) {
		image_angle = 60;
	} else {
		image_angle = lerp(image_angle, 0, 0.2);
	}
	
	over_button = mouse_hovering(gui_w/2 + 200, gui_h/2 + 260, 280, 160, false);
	
	if (over_button) {
		oWorkbenchManager.button_hovered = true;
	}
	
	// Check if as we smash the hammer we are over the craft button
	if (mouse_check_button(mb_left)) { 
		if (over_button) {
			if (oWorkbenchManager.workbench_slot[0].dice != undefined && oWorkbenchManager.workbench_slot[1].dice != undefined && oWorkbenchManager.workbench_slot[1].core == undefined && oWorkbenchManager.workbench_slot[2].dice == undefined) {
				if (oWorkbenchManager.workbench_slot[0].dice.dice_value + oWorkbenchManager.workbench_slot[1].dice.dice_value <= 12) {
					if (oWorkbenchManager.workbench_slot[0].dice.action_type == oWorkbenchManager.workbench_slot[1].dice.action_type) {
						if (oWorkbenchManager.crafting_state == "waiting") {
							oWorkbenchManager.crafting_state = "hammered";
							workbench_tool_used(oHammer); // once per visit, back in the toolbag
						}
					} else {
						throw_error("Different types", "Both dice must be the same type.");
					}
				} else {
					throw_error("Too big", "Dice can't have more than 12 sides.");
				}
			} else {
				oWorkbenchManager.error_shake = true;
			}
		}
		
	}
} else {
	x = lerp(x, xstart, 0.2);
	y = lerp(y, ystart, 0.2);
	image_angle = lerp(image_angle, 0, 0.2);
	over_button = false;
}

if (is_dragging && first_selected && mouse_check_button_released(mb_left)) {
	first_selected = false;
}