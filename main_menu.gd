extends Control

func _ready():
	$FadeOverlay.color = Color(0, 0, 0, 1)
	$AnimationPlayer.play("fade_in")
	if Global.sound_on:
		$AudioStreamPlayer.play()
	else:
		$AudioStreamPlayer.stop()

func _on_play_button_pressed():
	$AnimationPlayer.play("fade_out")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://settings_menu.tscn")

func _on_quit_button_pressed():
	$AnimationPlayer.play("fade_out")
	await $AnimationPlayer.animation_finished
	get_tree().quit()

func _on_play_button_mouse_entered():
	$VBoxContainer/PlayButton.scale = Vector2(1.1, 1.1)

func _on_play_button_mouse_exited():
	$VBoxContainer/PlayButton.scale = Vector2(1.0, 1.0)

func _on_quit_button_mouse_entered():
	$VBoxContainer/QuitButton.scale = Vector2(1.1, 1.1)

func _on_quit_button_mouse_exited():
	$VBoxContainer/QuitButton.scale = Vector2(1.0, 1.0)
