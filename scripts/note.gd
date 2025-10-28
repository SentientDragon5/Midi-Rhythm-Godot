class_name Note
extends CharacterBody3D

var center = Vector3.ZERO
@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D

# called before entered tree
func setSound(sound : AudioStream):
	audio_stream_player_3d = $AudioStreamPlayer3D
	audio_stream_player_3d.stream = sound;

# on after entered tree
func _ready() -> void:
	audio_stream_player_3d.play()

func _process(_delta: float) -> void:
	if (global_position - center).length() < 0.1:
		queue_free()
	move_and_slide()
