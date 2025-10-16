extends Node

@onready var bg_music = AudioStreamPlayer2D.new()

func _ready():
	add_child(bg_music)
	bg_music.stream = load("res://MusicSound/Let's go for Adventure .mp3")

func play():
	bg_music.play()
	
func stop():
	bg_music.stop()
