extends CharacterBody2D


const SPEED = 350.0

func _ready():
	position.y = get_viewport_rect().size.y / 2
	position.x = get_viewport_rect().size.x * 0.05

func _physics_process(_delta):
	# Get the input direction and handle the movement/deceleration.
	
	var direction = Input.get_axis("move_up", "move_down")
	if direction:
		velocity.y = direction * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()


func _on_right_goal_body_entered(_body):
	position.y = get_viewport_rect().size.y / 2
	position.x = get_viewport_rect().size.x * 0.05 # Replace with function body.


func _on_left_goal_body_entered(_body):
	position.y = get_viewport_rect().size.y / 2
	position.x = get_viewport_rect().size.x * 0.05 # Replace with function body.
