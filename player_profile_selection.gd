extends Control

signal profile_selected(path: String)

var selected_profile_path: String = ""

@onready var img1_btn = $Background/img_1/profile1Btn
@onready var img2_btn = $Background/img_2/profile2Btn
@onready var img3_btn = $Background/img_3/profile3Btn
@onready var img4_btn = $Background/img_4/profile4Btn
@onready var img5_btn = $Background/img_5/profile5Btn
@onready var img6_btn = $Background/img_6/profile6Btn
@onready var img7_btn = $Background/img_7/profile7Btn
@onready var img8_btn = $Background/img_8/profile8Btn
@onready var img9_btn = $Background/img_9/profile9Btn
@onready var img10_btn = $Background/img_10/profile10Btn
@onready var select_btn = $Background/SelectButton/SelectBtn

func _ready() -> void:
	# Connect all buttons
	img1_btn.pressed.connect(_on_img1_pressed)
	img2_btn.pressed.connect(_on_img2_pressed)
	img3_btn.pressed.connect(_on_img3_pressed)
	img4_btn.pressed.connect(_on_img4_pressed)
	img5_btn.pressed.connect(_on_img5_pressed)
	img6_btn.pressed.connect(_on_img6_pressed)
	img7_btn.pressed.connect(_on_img7_pressed)
	img8_btn.pressed.connect(_on_img8_pressed)
	img9_btn.pressed.connect(_on_img9_pressed)
	img10_btn.pressed.connect(_on_img10_pressed)
	select_btn.pressed.connect(_on_select_pressed)

func _clear_highlights() -> void:
	# Hide all borders & highlights first
	$Background/img_1/border.visible = false
	$Background/img_1/highlight.visible = false
	$Background/img_2/border2.visible = false
	$Background/img_2/highlight2.visible = false
	$Background/img_3/border3.visible = false
	$Background/img_3/highlight3.visible = false
	$Background/img_4/border4.visible = false
	$Background/img_4/highlight4.visible = false
	$Background/img_5/border5.visible = false
	$Background/img_5/highlight5.visible = false
	$Background/img_6/border6.visible = false
	$Background/img_6/highlight6.visible = false
	$Background/img_7/border7.visible = false
	$Background/img_7/highlight7.visible = false
	$Background/img_8/border8.visible = false
	$Background/img_8/highlight8.visible = false
	$Background/img_9/border9.visible = false
	$Background/img_9/highlight9.visible = false
	$Background/img_10/border10.visible = false
	$Background/img_10/highlight10.visible = false

func _on_img1_pressed() -> void:
	_clear_highlights()
	selected_profile_path = "res://PlayerData/profile1.jpg"
	$Background/img_1/border.visible = true
	$Background/img_1/highlight.visible = true
	print("Selected profile: img1")

func _on_img2_pressed() -> void:
	_clear_highlights()
	selected_profile_path = "res://PlayerData/profile2.jpg"
	$Background/img_2/border2.visible = true
	$Background/img_2/highlight2.visible = true
	print("Selected profile: img2")

func _on_img3_pressed() -> void:
	_clear_highlights()
	selected_profile_path = "res://PlayerData/profile3.jpg"
	$Background/img_3/border3.visible = true
	$Background/img_3/highlight3.visible = true
	print("Selected profile: img3")

func _on_img4_pressed() -> void:
	_clear_highlights()
	selected_profile_path = "res://PlayerData/profile4.jpg"
	$Background/img_4/border4.visible = true
	$Background/img_4/highlight4.visible = true
	print("Selected profile: img4")

func _on_img5_pressed() -> void:
	_clear_highlights()
	selected_profile_path = "res://PlayerData/profile5.jpg"
	$Background/img_5/border5.visible = true
	$Background/img_5/highlight5.visible = true
	print("Selected profile: img5")

func _on_img6_pressed() -> void:
	_clear_highlights()
	selected_profile_path = "res://PlayerData/profile6.jpg"
	$Background/img_6/border6.visible = true
	$Background/img_6/highlight6.visible = true
	print("Selected profile: img6")

func _on_img7_pressed() -> void:
	_clear_highlights()
	selected_profile_path = "res://PlayerData/profile7.jpg"
	$Background/img_7/border7.visible = true
	$Background/img_7/highlight7.visible = true
	print("Selected profile: img7")

func _on_img8_pressed() -> void:
	_clear_highlights()
	selected_profile_path = "res://PlayerData/profile8.jpg"
	$Background/img_8/border8.visible = true
	$Background/img_8/highlight8.visible = true
	print("Selected profile: img8")

func _on_img9_pressed() -> void:
	_clear_highlights()
	selected_profile_path = "res://PlayerData/profile9.jpg"
	$Background/img_9/border9.visible = true
	$Background/img_9/highlight9.visible = true
	print("Selected profile: img9")

func _on_img10_pressed() -> void:
	_clear_highlights()
	selected_profile_path = "res://PlayerData/profile10.jpg"
	$Background/img_10/border10.visible = true
	$Background/img_10/highlight10.visible = true
	print("Selected profile: img10")

func _on_select_pressed() -> void:
	if selected_profile_path != "":
		Global.selected_profile = selected_profile_path
		print("✅ Global.selected_profile set to:", Global.selected_profile)
		emit_signal("profile_selected", selected_profile_path) # <── added signal emit
		hide()
	else:
		print("⚠️ Please select a profile first!")
