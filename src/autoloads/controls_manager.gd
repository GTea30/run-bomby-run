# @tool, @icon, @static_unload
extends Node
# ## doc comment

# signals
signal controls_changed;
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var current_layout: int = 2:
	set(new_layout):
		current_layout = new_layout;
		self.controls_changed.emit();

var microsoft_index: Dictionary[int, String] = {
	0: "A",
	1: "B",
	2: "X",
	3: "Y",
	4: "Back",
	5: "Guide",
	6: "Start",
	7: "Left Stick",
	8: "Right Stick",
	9: "LB",
	10: "RB",
	11: "D-pad Up",
	12: "D-pad Down",
	13: "D-pad Left",
	14: "D-pad Right",
	15: "Share",
	30: "LT",
	31: "RT",
};

var sony_index: Dictionary[int, String] = {
	0: "Cross",
	1: "Circle",
	2: "Square",
	3: "Triangle",
	4: "Select",
	5: "PS",
	6: "Start",
	7: "L3",
	8: "R3",
	9: "L1",
	10: "R1",
	11: "D-pad Up",
	12: "D-pad Down",
	13: "D-pad Left",
	14: "D-pad Right",
	15: "Microphone",
	20: "Touchpad",
	30: "L2",
	31: "R2",
};

var nintendo_index: Dictionary[int, String] = {
	0: "B",
	1: "A",
	2: "Y",
	3: "X",
	4: "-",
	6: "+",
	7: "Left Stick",
	8: "Right Stick",
	9: "L",
	10: "R",
	11: "D-pad Up",
	12: "D-pad Down",
	13: "D-pad Left",
	14: "D-pad Right",
	15: "Capture",
	30: "ZL",
	31: "ZR"
};

var pad_index: Array[Dictionary] = [self.microsoft_index, self.sony_index, self.nintendo_index];

var action_to_button_table: Dictionary[String, Array] = {
	"Move Up": [],
	"Move Down": [],
	"Move Left": [],
	"Move Right": [],
	"Explode": [],
};

var button_to_action_table: Dictionary[InputEvent, String] = {};

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
#    _ready()
#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
func get_controller_string(i: int) -> String:
	return self.pad_index[self.current_layout][i];

func assign_button(i: InputEvent, action_string: String) -> void:
	# self._query_actions_and_remove_input_event(i);
	self._query_single_action_and_remove_input_type(action_string, i);

	InputMap.action_add_event(action_string, i);

	self.controls_changed.emit();

func get_keycode_string(i: InputEventKey) -> String:
	var keycode: int = DisplayServer.keyboard_get_keycode_from_physical(i.physical_keycode);

	return OS.get_keycode_string(keycode);

# remaining private methods
func _remove_old_assignments(input_event: InputEvent, action_string: String, table_index: int) -> void:
	if self.button_to_action_table.has(input_event):
		var old_action: String = self.button_to_action_table[input_event];
		self.action_to_button_table[old_action][table_index] = null;
		InputMap.action_erase_event(old_action, input_event);

	var possible_old_input_event: InputEvent = self.action_to_button_table[action_string].get(table_index);
	if possible_old_input_event:
		InputMap.action_erase_event(action_string, possible_old_input_event);

func _query_actions_and_remove_input_event(input_event: InputEvent) -> void:
	var actions: Array[StringName] = InputMap.get_actions();
	for action in actions:
		if InputMap.action_has_event(action, input_event):
			InputMap.action_erase_event(action, input_event);

func _query_single_action_and_remove_input_type(action: String, input_event: InputEvent) -> void:
	var incoming_event_is_keyboard_mouse: bool = self._is_keyboard_mouse_event(input_event);
	var incoming_event_is_joypad: bool = self._is_joypad_event(input_event);

	var events: Array[InputEvent] = InputMap.action_get_events(action);
	for event in events:
		var checked_event_is_keyboard_mouse: bool = self._is_keyboard_mouse_event(event);
		var checked_event_is_joypad: bool = self._is_joypad_event(event);

		if incoming_event_is_keyboard_mouse && checked_event_is_keyboard_mouse:
			InputMap.action_erase_event(action, event);
		elif incoming_event_is_joypad && checked_event_is_joypad:
			InputMap.action_erase_event(action, event);

func _is_keyboard_mouse_event(input_event: InputEvent) -> bool:
	return input_event is InputEventKey || input_event is InputEventMouseButton;

func _is_joypad_event(input_event: InputEvent) -> bool:
	return input_event is InputEventJoypadButton || input_event is InputEventJoypadMotion;

# remaining signal callbacks
# inner classes
