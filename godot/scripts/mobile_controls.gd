extends CanvasLayer

## Minimal touch overlay for early Android movement testing.
## Buttons feed the same InputMap actions as keyboard controls.
func _ready() -> void:
    if not OS.has_feature("mobile"):
        return
    _make_button("◀", "move_left", Vector2(0.04, 0.76), Vector2(0.13, 0.90))
    _make_button("▶", "move_right", Vector2(0.19, 0.76), Vector2(0.28, 0.90))
    _make_button("▲", "move_forward", Vector2(0.115, 0.61), Vector2(0.205, 0.75))
    _make_button("▼", "move_back", Vector2(0.115, 0.91), Vector2(0.205, 1.0))
    _make_button("JUMP", "jump", Vector2(0.82, 0.76), Vector2(0.96, 0.94))
    _make_button("RUN", "sprint", Vector2(0.70, 0.83), Vector2(0.81, 0.96))

func _make_button(label: String, action: String, top_left: Vector2, bottom_right: Vector2) -> void:
    var button := Button.new()
    button.text = label
    button.focus_mode = Control.FOCUS_NONE
    button.anchor_left = top_left.x
    button.anchor_top = top_left.y
    button.anchor_right = bottom_right.x
    button.anchor_bottom = bottom_right.y
    button.offset_left = 0
    button.offset_top = 0
    button.offset_right = 0
    button.offset_bottom = 0
    button.add_theme_font_size_override("font_size", 22)
    add_child(button)
    button.button_down.connect(func(): Input.action_press(action))
    button.button_up.connect(func(): Input.action_release(action))
    button.tree_exiting.connect(func(): Input.action_release(action))
