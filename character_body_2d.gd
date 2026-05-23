extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var sprite: Sprite2D = $Sprite2D # Garanta que tem essa linha no topo!

func move(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# --- A MÁGICA ACONTECE AQUI ---
	# Chamamos a função do sprite enviando se há direção (-1, 0 ou 1) e se está no chão
	sprite.atualizar_visual(direction, is_on_floor())

	move_and_slide()

# Certifique-se de chamar a função move dentro do _physics_process
func _physics_process(delta: float) -> void:
	move(delta)
