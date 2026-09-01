# @tool, @icon, @static_unload
class_name ControllerStyle
extends OptionButton
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	var item_selected_err := self.item_selected.connect(on_item_selected) as Error;
	if item_selected_err:
		push_error("Error when connecting to item selected");

#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
# remaining private methods
# remaining signal callbacks
func on_item_selected(i: int) -> void:
	ControlsManager.current_layout = i;
	pass;
# inner classes
