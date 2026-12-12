extends CharacterBody2D



const STEP_PIXELS := 16
const DASH_PIXEL := STEP_PIXELS*3
var is_moving := false

func _ready() -> void:
	add_to_group("caracter")
	
func _physics_process(delta: float) -> void:
	
	#gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
		move_and_slide()
	
	if is_moving:
		return
	
	#move
	if Input.is_action_just_pressed("move_A"):
		move_step(-STEP_PIXELS)
		
		
	if Input.is_action_just_pressed("move_D"):
		move_step(STEP_PIXELS)
		
		
	#dash
	if Input.is_action_just_pressed("dash_Q"):
		move_step(-DASH_PIXEL)
		
		
	if Input.is_action_just_pressed("dash_E"):
		move_step(DASH_PIXEL)
		
		
func move_step(distance: float) -> void:

	is_moving = true
	var target_x = position.x + distance
	
	var tween = create_tween()
	tween.tween_property(self, "position:x", target_x, 0.15)
	await tween.finished
	is_moving = false

	move_and_slide()
