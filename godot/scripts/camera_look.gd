extends Node3D

## Simple orbit-look input for the movement sandbox.
## Touch-look is restricted to the upper-right area to avoid the on-screen buttons.
@export var look_sensitivity: float = 0.006
@export var min_pitch_degrees: float = -55.0
@export var max_pitch_degrees: float = 25.0

var _active_touch: int = -1
var _mouse_looking := false

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed:
            var viewport_size := get_viewport().get_visible_rect().size
            var point := event.position
            if point.x >= viewport_size.x * 0.52 and point.y <= viewport_size.y * 0.68:
                _active_touch = event.index
        elif event.index == _active_touch:
            _active_touch = -1

    elif event is InputEventScreenDrag and event.index == _active_touch:
        _apply_look(event.relative)

    elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
        _mouse_looking = event.pressed
        if _mouse_looking:
            Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
        else:
            Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

    elif event is InputEventMouseMotion and _mouse_looking:
        _apply_look(event.relative)

func _apply_look(relative: Vector2) -> void:
    rotate_y(-relative.x * look_sensitivity)
    rotation.x = clampf(
        rotation.x - relative.y * look_sensitivity,
        deg_to_rad(min_pitch_degrees),
        deg_to_rad(max_pitch_degrees)
    )

func _exit_tree() -> void:
    Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
