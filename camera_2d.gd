extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var c = Camera2D
	_physics_process(c)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _physics_process(c):
	global_position.c += 5
