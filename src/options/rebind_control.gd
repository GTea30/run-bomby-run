@tool #, @icon, @static_unload
class_name RebindControl
extends HBoxContainer
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
@export_enum(
	"Move Up",
	"Move Down",
	"Move Left",
	"Move Right",
	"Explode",
) var action_name: String:
	set(new_text):
		action_name = new_text;
		if self.label:
			self.label.text = action_name;

@export_group("Nodes")
@export var label: Label;
@export var key_button: KeyButton;
@export var pad_button: KeyButton;

# remaining regular variables
var awaiting_input_flag: bool = false;

var key_event: InputEvent;
var pad_event: InputEvent;

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	self.key_button.action_string = self.action_name;
	self.pad_button.action_string = self.action_name;

	self.set_process_unhandled_key_input(false);
	var input_events_assigned: Array[InputEvent] = InputMap.action_get_events(self.action_name);

	for input_event in input_events_assigned:
		if input_event is InputEventKey || input_event is InputEventMouseButton:
			self.key_event = input_event;
		elif input_event is InputEventJoypadButton || input_event is InputEventJoypadMotion:
			self.pad_event = input_event;

	self._rename_inputs();
	var controls_changed_err := ControlsManager.controls_changed.connect(_on_controls_manager_new_controller_layout) as Error;
	if controls_changed_err:
		push_error("Error connecting to ControlsManager controls_changed signal");

func _process(_delta: float) -> void:
	if Engine.is_editor_hint():
		return;

#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
# remaining private methods
func _rename_inputs() -> void:
	self.key_button.text = self._set_key_names();
	self.pad_button.text = self._set_pad_names();

func _set_key_names() -> String:
	var new_string: String = "Unassigned"
	var events: Array[InputEvent] = InputMap.action_get_events(self.action_name);

	for event in events:
		if event is InputEventKey:
			new_string = ControlsManager.get_keycode_string(event as InputEventKey);
		if event is InputEventMouseButton:
			print(event)

	return new_string;

func _set_pad_names() -> String:
	var new_string: String = "Unassigned"
	var events: Array[InputEvent] = InputMap.action_get_events(self.action_name);

	for event in events:
		if event is InputEventJoypadButton:
			var joypad_event := event as InputEventJoypadButton;
			new_string = ControlsManager.get_controller_string(joypad_event.button_index);
		if event is InputEventJoypadMotion:
			print(event);
			return self._set_axis_names(event as InputEventJoypadMotion);

	return new_string;

func _set_axis_names(input_event: InputEventJoypadMotion) -> String:
	if input_event.axis == 4:
		return ControlsManager.get_controller_string(30);
	if input_event.axis == 5:
		return ControlsManager.get_controller_string(31);

	var input_method: String = "";
	var input_value: String = "";
	if input_event.axis == 0 || input_event.axis == 1:
		input_method = "L Stick"

	if input_event.axis == 2 || input_event.axis == 3:
		input_method = "R Stick"

	if input_event.axis % 2 == 0:
		if input_event.axis_value < 0:
			input_value = "Left"
		else:
			input_value = "Right"

	if not input_event.axis % 2 == 0:
		if input_event.axis_value < 0:
			input_value = "Up"
		else:
			input_value = "Down"

	return input_method + " " + input_value;

# remaining signal callbacks
func _on_controls_manager_new_controller_layout() -> void:
	self._rename_inputs();
# inner classes
