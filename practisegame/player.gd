extends CharacterBody2D

@onready var lantern = $Lantern
var lantern_radius := 100
var lantern_increase := 80

# Reference to HUD node
@onready var hud = get_node("../CanvasLayer")  # adjust path to your HUD

var max_hearts := 5
var hearts:= max_hearts


func _ready():
	hud.update_hearts()
	print("HUD ready with hearts: ", hud.hearts)

func process(delta):
	if Input.is_action_just_pressed("sacrificeHealth"):
		if hearts > 0:
			lantern.recharge(100)   # recharge lantern by 30 fuel
			hearts -= 1
			hud.hearts = hearts
			hud.update_hearts()

func take_damage(amount: int):
	hearts -= amount
	hearts = clamp(hearts, 0, max_hearts)
	hud.update_hearts()
	
func _on_hit():
	hearts -= 1
	hearts = clamp(hearts, 0, max_hearts)
	hud.take_damage(1)  # Updates the heart display




var speed = 200.0
var jump_velocity = -400.0

func _physics_process(delta):
	var direction = Input.get_axis("left", "right")
	velocity.x = direction * speed
	
	if Input.is_action_pressed("left"):
		$sylvie.flip_h = true
	
	if Input.is_action_pressed("right"):
		$sylvie.flip_h = false
	
	if not is_on_floor():
		velocity.y += 900 * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = jump_velocity

	move_and_slide()
