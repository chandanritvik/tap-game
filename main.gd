extends Control

const BUTTON_SIZE := 200.0
const MARGIN := 24.0
const TOP_SPACE := 180.0
const BOTTOM_SPACE := 140.0

var score := 0
var score_label: Label
var tap_button: Button

func _ready() -> void:
	var bg := ColorRect.new()
	bg.color = Color("1e1e2e")
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	score_label = Label.new()
	score_label.text = "0"
	score_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	score_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	score_label.add_theme_font_size_override("font_size", 96)
	score_label.anchor_right = 1.0
	score_label.offset_left = 0
	score_label.offset_right = 0
	score_label.offset_top = 40
	score_label.offset_bottom = 160
	add_child(score_label)

	tap_button = Button.new()
	tap_button.text = "TAP"
	tap_button.size = Vector2(BUTTON_SIZE, BUTTON_SIZE)
	tap_button.add_theme_font_size_override("font_size", 48)
	tap_button.pressed.connect(_on_tap)
	add_child(tap_button)

	var reset_button := Button.new()
	reset_button.text = "Reset"
	reset_button.add_theme_font_size_override("font_size", 32)
	reset_button.anchor_left = 0.5
	reset_button.anchor_right = 0.5
	reset_button.anchor_top = 1.0
	reset_button.anchor_bottom = 1.0
	reset_button.offset_left = -110
	reset_button.offset_right = 110
	reset_button.offset_top = -104
	reset_button.offset_bottom = -24
	reset_button.pressed.connect(_on_reset)
	add_child(reset_button)

	# Wait one frame so the root Control has the final stretched size.
	await get_tree().process_frame
	_move_button()

func _on_tap() -> void:
	score += 1
	score_label.text = str(score)
	_move_button()

func _on_reset() -> void:
	score = 0
	score_label.text = "0"
	_move_button()

func _move_button() -> void:
	var area := size
	var min_x := MARGIN
	var max_x := maxf(min_x, area.x - BUTTON_SIZE - MARGIN)
	var min_y := TOP_SPACE
	var max_y := maxf(min_y, area.y - BUTTON_SIZE - BOTTOM_SPACE)
	tap_button.position = Vector2(
		randf_range(min_x, max_x),
		randf_range(min_y, max_y)
	)
