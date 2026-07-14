extends CharacterBody2D

const SPEED = 350.0
@onready var direction = Vector2.ZERO
@onready var Score_esquerdo = $"../Score_esquerdo"
@onready var Score_direito = $"../Score_direito"
var right_score = 0
var left_score = 0
var can_move = true


func _ready():
	position = get_viewport_rect().size / 2
	Score_esquerdo.text = str(right_score)
	Score_direito.text = str(left_score)
	if randf() <= 0.5:
		direction.x = -1
	else:
		direction.x = 1
	if randf() <= 0.5:
		direction.y = -1
	else:
		direction.y = 1
	can_move = false
	await get_tree().create_timer(0.5).timeout
	can_move = true
	
func _physics_process(_delta):
		# As good practice, you should replace UI actions with custom gameplay actions.
	if not can_move:
		return
	
	if is_on_wall():
		direction[0] *= -1
	
	if is_on_ceiling() or is_on_floor():
		direction[1] *= -1
	
	velocity.x = SPEED * direction[0]
	velocity.y = SPEED * direction[1]
	
	move_and_slide()


func _on_right_goal_body_entered(body):
	if body is StaticBody2D:
		return
	position = get_viewport_rect().size / 2
	right_score += 1
	Score_direito.text = str(right_score)
	can_move = false
	await get_tree().create_timer(0.5).timeout
	can_move = true


func _on_left_goal_body_entered(body):
	if body is StaticBody2D:
		return
	position = get_viewport_rect().size / 2 
	left_score += 1
	if left_score > 9:
		Score_esquerdo.position.x = 483
		if left_score > 99:
			left_score = 0
			Score_esquerdo.position.x = 515
	
	Score_esquerdo.text = str(left_score)
	can_move = false
	await get_tree().create_timer(0.5).timeout
	can_move = true
	
