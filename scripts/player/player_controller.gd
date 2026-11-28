extends CharacterBody3D
class_name HerbalPathPlayer

## First-person controller foundation.
## The visible arm meshes are temporary proxies, not final hand assets.

@export_group("Movement")
@export var walk_speed: float = 4.2
@export var sprint_speed: float = 6.2
@export var jump_velocity: float = 4.5
@export var mouse_sensitivity: float = 0.0022

@onready var head: Node3D = $Head
@onready var interaction_ray: RayCast3D = $Head/Camera3D/InteractionRay
@onready var interaction_hud: HerbalPathInteractionHUD = $InteractionHUD

var gravity: float = float(ProjectSettings.get_setting("physics/3d/default_gravity"))
var look_enabled: bool = true


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED and look_enabled:
		rotate_y(-event.relative.x * mouse_sensitivity)
		head.rotate_x(-event.relative.y * mouse_sensitivity)
		head.rotation.x = clampf(head.rotation.x, deg_to_rad(-85.0), deg_to_rad(85.0))

	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseButton and event.pressed and Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	if event.is_action_pressed("interact"):
		_interact()


func _process(_delta: float) -> void:
	if not interaction_ray.is_colliding():
		interaction_hud.set_prompt("")
		return

	var target := interaction_ray.get_collider()
	if target is HerbalPathInteractable:
		var interactable := target as HerbalPathInteractable
		interaction_hud.set_prompt(interactable.get_interaction_prompt())
	else:
		interaction_hud.set_prompt("")


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = jump_velocity

	var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (transform.basis * Vector3(input_vector.x, 0.0, input_vector.y)).normalized()
	var current_speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed

	if direction.length_squared() > 0.0:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, walk_speed * 8.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, walk_speed * 8.0 * delta)

	move_and_slide()


func _interact() -> void:
	if not interaction_ray.is_colliding():
		return

	var target := interaction_ray.get_collider()
	if target is not HerbalPathInteractable:
		return

	var interactable := target as HerbalPathInteractable
	var result: Dictionary = interactable.interact(self)
	interaction_hud.show_result(result)
