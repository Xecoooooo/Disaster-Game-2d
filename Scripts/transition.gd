extends Area2D

var player_inside := false

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_inside = true
		print(1)
func _on_body_exited(body):
	if body.is_in_group("player"):
		player_inside = false

func _process(_delta):
	if player_inside and Input.is_action_just_pressed("Enter"):
		change_to_next_level()

func change_to_next_level():
	var current_scene_path := get_tree().current_scene.scene_file_path
	var file_name := current_scene_path.get_file().get_basename()

	var next_level_number := file_name.to_int() + 1
	var next_level_path := "res://Scenes/main" + str(next_level_number) + ".tscn"

	get_tree().change_scene_to_file(next_level_path)
