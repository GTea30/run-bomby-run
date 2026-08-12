# @tool, @icon, @static_unload
class_name StartGameState
extends State
# ## doc comment

# signals
# enums
# constants
# static variables
# @export variables
# remaining regular variables
var game: Game;
var init_time: float = 0;
# @onready variables

# _static_init()
# remaining static methods
# overridden built-in virtual methods:
func _init(init_game: Game) -> void:
	self.game = init_game;
	self.name = "Start Game State";
#    remaining virtual methods
# overridden custom methods
# remaining public methods
func enter() -> void:
	print(self.name)
	self.game.game_start_label.text = "Round %s; Total Score: %s" % [self.game.round_count, self.game.total_score];
	self.game.label.text = "";
	self.game.round_score = 1000;
	self._toggle_screen();

func exit() -> void:
	self._toggle_screen();
	pass;

func update(delta: float) -> void:
	if init_time == 0:
		AudioManager.music_audio.play_music(MusicAudio.Music.ROUND_START);
	init_time += delta;
	if init_time >= 6:
		self.leave_state.emit();
		self.game.start_round();
		self.game.state_machine.push_state(PlayingGameState.new(self.game));


func physics_update(_delta: float) -> void:
	pass;

# remaining private methods
func _toggle_screen() -> void:
	self.game.tile_map_layer.visible = !self.game.tile_map_layer.visible;
	self.game.player.visible = !self.game.player.visible;
	for wire: Wire in self.game.wires:
		wire.visible = !wire.visible;
	for enemy in self.game.enemies:
		enemy.visible = !enemy.visible;
	self.game.game_start_label.visible = !self.game.game_start_label.visible;

# remaining signal callbacks
# inner classes
