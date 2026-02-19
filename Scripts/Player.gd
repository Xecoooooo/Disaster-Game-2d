extends CharacterBody2D

# ----------------------------------------------------
# Node references
# ----------------------------------------------------
@onready var body = $Skeleton/Body
@onready var hair = $Skeleton/Hair
@onready var outfit = $Skeleton/Outfit
@onready var accessory = $Skeleton/Accessory
@onready var name_label = $Skeleton/Name
@onready var animation_player = $AnimationPlayer

@onready var camera := get_viewport().get_camera_2d()

# ----------------------------------------------------
# Movement variables
# ----------------------------------------------------
var last_direction = Vector2.DOWN
const SPEED = 75

# ----------------------------------------------------
# Ready
# ----------------------------------------------------
func _ready():
	animation_player.speed_scale = 1.0
	initialize_player()

# ----------------------------------------------------
# Movement
# ----------------------------------------------------
func _physics_process(delta):
	# Lock movement during camera shake
	if camera and camera.has_method("is_shaking") and camera.is_shaking():
		velocity = Vector2.ZERO
		play_idle_animation()
		move_and_slide()
		return

	# Get input direction
	var direction = Vector2(
		Input.get_axis("move_left", "move_right"),
		Input.get_axis("move_up", "move_down")
	)

	# Normalize to prevent diagonal speed boost
	if direction != Vector2.ZERO:
		direction = direction.normalized()
		last_direction = direction

	velocity = direction * SPEED

	# Play animations
	if direction == Vector2.ZERO:
		play_idle_animation()
	else:
		play_walk_animation(direction)

	move_and_slide()

# ----------------------------------------------------
# Animation helpers
# ----------------------------------------------------
func play_anim(name: String):
	# Prevent restarting animation every frame
	if animation_player.current_animation != name:
		animation_player.play(name)

func play_walk_animation(direction: Vector2):
	# Match animation speed to movement speed
	animation_player.speed_scale = velocity.length() / SPEED

	if abs(direction.x) > abs(direction.y):
		if direction.x < 0:
			play_anim("walk_left")
		else:
			play_anim("walk_right")
	else:
		if direction.y < 0:
			play_anim("walk_up")
		else:
			play_anim("walk_down")

func play_idle_animation():
	animation_player.speed_scale = 1.0

	if abs(last_direction.x) > abs(last_direction.y):
		if last_direction.x < 0:
			play_anim("idle_left")
		else:
			play_anim("idle_right")
	else:
		if last_direction.y < 0:
			play_anim("idle_up")
		else:
			play_anim("idle_down")

# ----------------------------------------------------
# Player setup
# ----------------------------------------------------
func initialize_player():
	body.texture = Global.bodies_collection[Global.selected_body]
	body.modulate = Global.selected_body_color

	# Hair
	if Global.selected_hair != "none":
		hair.texture = Global.hair_collection[Global.selected_hair]
		hair.modulate = Global.selected_hair_color

	# Outfit
	outfit.texture = Global.outfit_collection[Global.selected_outfit]
	outfit.modulate = Global.selected_outfit_color

	# Accessory
	if Global.selected_accessory != "none":
		accessory.texture = Global.accessory_collection[Global.selected_accessory]
		accessory.modulate = Global.selected_accessory_color

	# Name
	name_label.text = Global.player_name
