extends Control

func _ready():
	$FadeOverlay.color = Color(0, 0, 0, 1)
	$AnimationPlayer.play("fade_in")

func _on_sound_button_pressed():
	Global.sound_on = !Global.sound_on
	if Global.sound_on:
		$VBoxContainer/SoundButton.text = "Sound: ON"
		$AudioStreamPlayer.play()
	else:
		$VBoxContainer/SoundButton.text = "Sound: OFF"
		$AudioStreamPlayer.stop()

func _on_back_button_pressed():
	$AnimationPlayer.play("fade_out")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://main_menu.tscn")

func _on_sound_button_mouse_entered():
	$VBoxContainer/SoundButton.scale = Vector2(1.1, 1.1)

func _on_sound_button_mouse_exited():
	$VBoxContainer/SoundButton.scale = Vector2(1.0, 1.0)

func _on_back_button_mouse_entered():
	$VBoxContainer/BackButton.scale = Vector2(1.1, 1.1)

func _on_back_button_mouse_exited():
	$VBoxContainer/BackButton.scale = Vector2(1.0, 1.0)
