extends CharacterBody3D

## Prototype controller. Final animation, authored character, and mobile input remain future work.
@export var walk_speed: float = 4.5
@export var sprint_speed: float = 7.0
@export var jump_velocity: float = 4.8
@export var gravity: float = 14.0
@export var acceleration: float = 18.0
@export var camera_path: NodePath = NodePath("CameraPivot/Camera3D")

var _camera: Camera3D

func _ready() -> void:
    _camera = get_node_or_null(camera_path) as Camera3D
    _ensure_key("move_left", KEY_A)
    _ensure_key("move_right", KEY_D)
    _ensure_key("move_forward", KEY_W)
    _ensure_key("move_back", KEY_S)
    _ensure_key("jump", KEY_SPACE)
    _ensure_key("sprint", KEY_SHIFT)

func _ensure_key(action_name: String, key: Key) -> void:
    if not InputMap.has_action(action_name):
        InputMap.add_action(action_name)
    for existing_event in InputMap.action_get_events(action_name):
        if existing_event is InputEventKey and existing_event.physical_keycode == key:
            return
    var event := InputEventKey.new()
    event.physical_keycode = key
    InputMap.action_add_event(action_name, event)

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("jump"):
        velocity.y = jump_velocity

    var stick := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var basis := _camera.global_basis if is_instance_valid(_camera) else global_basis
    var forward := -basis.z
    var right := basis.x
    forward.y = 0.0
    right.y = 0.0
    forward = forward.normalized()
    right = right.normalized()
    var direction := (right * stick.x + forward * -stick.y).normalized()
    var speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
    var target := direction * speed
    velocity.x = move_toward(velocity.x, target.x, acceleration * delta)
    velocity.z = move_toward(velocity.z, target.z, acceleration * delta)

    if direction.length_squared() > 0.01:
        var target_yaw := atan2(direction.x, direction.z)
        rotation.y = lerp_angle(rotation.y, target_yaw, minf(10.0 * delta, 1.0))
    move_and_slide()
