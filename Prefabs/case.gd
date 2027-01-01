extends CharacterBody2D

@onready var hitbox: CollisionShape2D = $CollisionShape2D
@onready var character: AnimatedSprite2D = $AnimatedSprite2D

const X_SPEED = 300.0
const  Y_SPEED = 300.0

func _ready():
	character.rotation_degrees = 90

func _physics_process(_delta: float) -> void:
	velocity = Vector2.ZERO
	if Input.is_action_pressed("Forward"):
		velocity.y = -(Y_SPEED)
	if Input.is_action_pressed("Backward"):
		velocity.y = (Y_SPEED)
	if Input.is_action_pressed("Right"):
		velocity.x = (X_SPEED)
	if Input.is_action_pressed("Left"):
		velocity.x = -(X_SPEED)
	look_at(get_global_mouse_position())
	if velocity.y != 0 and velocity.x != 0:
		velocity.y = (velocity.y / sqrt(2))
		velocity.x = (velocity.x / sqrt(2))
	hitbox.global_rotation = 0
	move_and_slide()
