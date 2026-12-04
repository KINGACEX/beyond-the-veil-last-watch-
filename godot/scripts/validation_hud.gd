extends CanvasLayer

## Temporary validation HUD. Replace with authored game UI after input testing.
func _ready() -> void:
    var panel := PanelContainer.new()
    panel.name = "HelpPanel"
    panel.position = Vector2(16, 16)
    panel.custom_minimum_size = Vector2(300, 0)
    add_child(panel)

    var label := Label.new()
    label.name = "HelpText"
    label.text = "BTV — MOVEMENT TEST\\nDesktop: WASD move • Shift run • Space jump\\nHold right mouse to look\\nTouch: left controls move • upper-right drag looks"
    label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    label.add_theme_font_size_override("font_size", 16)
    label.add_theme_color_override("font_color", Color(0.95, 0.95, 0.95))
    panel.add_child(label)
