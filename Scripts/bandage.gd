extends Area2D

@export var item_name: String  # This is the property you set per item

var player_in_range := false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(_delta):
	if player_in_range and Input.is_action_just_pressed("pickup"):
		pick_up()

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_in_range = true

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_in_range = false

func pick_up():
	if item_name == "":
		push_warning("Item has no item_name set!")
		return
	
	print(item_name + " picked up!")
	QuestManager.add_item(item_name)
	queue_free()
