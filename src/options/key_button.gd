# @tool, @icon, @static_unload
class_name KeyButton
extends Button
# ## doc comment

# signals
# enums
enum InputType {
	KEYBOARD_MOUSE,
	GAMEPAD
}
# constants
# static variables
# @export variables
@export var type: InputType;

# remaining regular variables
var listening_flag: bool = false;
var ui_accept_flag: bool = false;
var action_string: String = "";

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	var pressed_err := self.pressed.connect(_on_pressed) as Error;
	if pressed_err:
		push_error("Error on connecting to button press");

#    _physics_process()
#    remaining virtual methods
func _unhandled_input(event: InputEvent) -> void:
	if !listening_flag || !event.is_pressed():
		return;

	# Consumes the first input if it's ui accept
	# if self.ui_accept_flag && InputMap.action_has_event("ui_accept", event):
	# 	print("test")
	# 	if Input.is_action_just_released("ui_accept"):
	# 		self.ui_accept_flag = false;
	# 	return;
	#
	if (
		event is InputEventKey  && self.type == InputType.KEYBOARD_MOUSE ||
		event is InputEventMouseButton && self.type == InputType.KEYBOARD_MOUSE ||
		event is InputEventJoypadButton && self.type == InputType.GAMEPAD
	):
		ControlsManager.assign_button(event, self.action_string);
		self.listening_flag = false;
		self.grab_focus();
	elif event is InputEventJoypadMotion && self.type == InputType.GAMEPAD:
		self._handle_joypad_motion(event as InputEventJoypadMotion);


# overridden custom methods
# remaining public methods
# remaining private methods
# remaining signal callbacks
func _on_pressed() -> void:
	self.listening_flag = true;
	self.ui_accept_flag = true;
	self.release_focus();
	self.text = "..."

func _handle_joypad_motion(input_event: InputEventJoypadMotion) -> void:
	if abs(input_event.axis_value - 0) < 0.5:
		return;
	else:
		ControlsManager.assign_button(input_event, self.action_string);
		self.listening_flag = false;
		self.grab_focus();

# inner classes
