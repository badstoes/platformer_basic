extends Area2D

@onready var timer: Timer = $Timer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D


func _on_body_entered(body):
	print("yur ded lul")
	Engine.time_scale = 0.5
	audio_stream_player_2d.play()
	
	body.get_node("CollisionShape2D").queue_free()  #queue_free means remove
	timer.start()
	


func _on_timer_timeout():
	Engine.time_scale = 1.0
	get_tree().reload_current_scene()
