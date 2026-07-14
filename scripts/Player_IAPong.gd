extends CharacterBody2D


const SPEED = 350.0
const CHANCE_PERDER = 0.2
@onready var ball = $"../Ball"

func _ready():
	position.y = get_viewport_rect().size.y / 2
	position.x = get_viewport_rect().size.x * 0.95
	

func _physics_process(_delta):
	
	if randf() < CHANCE_PERDER:
		return
	
	if ball.position.y < position.y:
		velocity.y = -SPEED
	elif ball.position.y > position.y:
		velocity.y = SPEED
	else:
		move_toward(velocity.y, 0, SPEED)

	move_and_slide()


func _on_right_goal_body_entered(_body):
	position.y = get_viewport_rect().size.y / 2
	position.x = get_viewport_rect().size.x * 0.95
 


func _on_left_goal_body_entered(_body):
	position.y = get_viewport_rect().size.y / 2
	position.x = get_viewport_rect().size.x * 0.95
