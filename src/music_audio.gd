# @tool, @icon, @static_unload
class_name MusicAudio
extends AudioStreamPlayer
# ## doc comment

# signals
# enums
enum Music {
	ROUND_START,
	MAIN_THEME
}
# constants
# static variables
# @export variables
# remaining regular variables
var round_start: AudioStream;
var main_theme: AudioStream;

# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
#    _init()
#    _enter_tree()
func _ready() -> void:
	self.round_start = preload("uid://4pq5sqdcfd1r");
	self.main_theme = preload("uid://da1hivowaqjpb");

#    _process()
#    _physics_process()
#    remaining virtual methods
# overridden custom methods
# remaining public methods
func play_music(music: Music) -> void:
	match music:
		Music.ROUND_START:
			self.stream = self.round_start;
			self.play();
		Music.MAIN_THEME:
			self.stream = self.main_theme;
			self.play();

func pause() -> void:
	self.stream_paused = true;

func resume() -> void:
	self.stream_paused = false;

# remaining private methods
# remaining signal callbacks
# inner classes
