# @tool, @icon, @static_unload
class_name SceneNode
extends CanvasLayer
# ## doc comment
# ---
# signals
@warning_ignore_start("unused_signal")
signal change_scene(scene: SceneManager.SceneEnum);
signal open_options();
signal play_sfx(sfx: SfxAudio.Sfx);
signal play_music(sfx: MusicAudio.Music);
@warning_ignore_restore("unused_signal")
# enums
# constants
# static variables
# @export variables
# remaining regular variables
# @onready variables
# ---
# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
#    _ready() -> void:
#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining methods
# inner classes
