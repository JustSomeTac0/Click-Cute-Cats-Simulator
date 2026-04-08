extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _input(event:InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			$"../AudioStreamPlayer".stream = AudioStreamMP3.load_from_file("res://Missile And Explosion Green Screen And Chroma Key, With Sound Effect.mp3") 
			$"../AudioStreamPlayer".play()
			$"../Goobert".theBoyCanMove = false # makes him hold still
			self.play(animation)

			global_position = get_global_mouse_position()
			await get_tree().create_timer(2.0).timeout
			$"../Grave".visible = true
			$"../Goobert".visible = false


func _on_animation_finished() -> void:
	self.stop()
