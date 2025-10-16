extends Control

const TEMPLATE_DB := "res://data.db"
const USER_DB := "user://data.db"

var database : SQLite

@onready var player_photo: TextureRect = $PhotoPreview   # Preview image
@onready var profile_selection = $PlayerProfileSelection

func _ready():
	# Connect selection signal
	profile_selection.visible = false
	profile_selection.connect("profile_selected", Callable(self, "_on_profile_selected"))

	# Ensure writable DB exists and open it
	var db_path := _ensure_user_db()
	database = SQLite.new()
	database.path = db_path
	var err = database.open_db()
	print("DB open result:", err, " path:", db_path)

	_update_photo_preview()


# Called when player presses "create"
func _on_create_button_button_down() -> void:
	$ErrorLabel.text = ""  # Clear any previous error message
	
	if $PlayerNameInput.text.strip_edges() == "":
		show_error("Please enter a player name")
		return
	
	var player = {
		"name": $PlayerNameInput.text
	}
	database.insert_row("Players", player)
	
	get_tree().change_scene_to_file("res://Scenes/select_character_ui.tscn")


func show_error(message: String):
	$ErrorLabel.text = message
	$ErrorAnim.play("ErrorShow")
	$ErrorAnim.animation_finished.connect(_on_animation_finished, CONNECT_ONE_SHOT)


func _on_animation_finished(anim_name: String):
	if anim_name == "ErrorShow":
		$ErrorAnim.play_backwards("ErrorShow")


func _on_player_profile_button_pressed() -> void:
	$ButtonClick.play()
	profile_selection.visible = true


# 🔹 When ProfileSelection emits the signal
func _on_profile_selected(path: String) -> void:
	$ButtonClick.play()
	_update_photo_preview()


# 🔹 Update PhotoPreview texture from Global
func _update_photo_preview() -> void:
	print("Global.selected_profile is:", Global.selected_profile)

	if Global.selected_profile != "":
		var texture = load(Global.selected_profile)
		if texture:
			player_photo.texture = texture
			print("✅ Loaded profile image:", Global.selected_profile)
		else:
			print("❌ Failed to load image at:", Global.selected_profile)
	else:
		print("⚠️ No profile image selected")


# -------------------------
# Helper: ensure a writable copy of the DB exists in user://
# -------------------------
func _ensure_user_db() -> String:
	# If user:// already has the DB, use it
	if FileAccess.file_exists(USER_DB):
		print("Using existing user DB:", USER_DB)
		return USER_DB

	# If we have a template res://data.db included in the exported project, copy it
	if FileAccess.file_exists(TEMPLATE_DB):
		var src := FileAccess.open(TEMPLATE_DB, FileAccess.READ)
		if not src:
			push_error("Failed to open template DB: " + TEMPLATE_DB)
			return USER_DB
		var data := src.get_buffer(src.get_length())
		src.close()

		var dst := FileAccess.open(USER_DB, FileAccess.WRITE)
		if not dst:
			push_error("Failed to create user DB: " + USER_DB)
			return USER_DB
		dst.store_buffer(data)
		dst.close()
		print("Copied template DB to user://data.db")
		return USER_DB

	# If no template DB exists in res://, create a new user DB and initialize table
	var new_file := FileAccess.open(USER_DB, FileAccess.WRITE)
	if new_file:
		new_file.close()
		print("Created empty user DB:", USER_DB)
		# Create Players table so the rest of the code will work
		var tmpdb := SQLite.new()
		tmpdb.path = USER_DB
		tmpdb.open_db()
		tmpdb.query("CREATE TABLE IF NOT EXISTS Players (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT);")
		# no explicit close in many sqlite wrappers; it's fine
		print("Initialized Players table in user DB.")
	else:
		push_error("Failed to create user DB at: " + USER_DB)

	return USER_DB
	


func _on_create_btn_pressed() -> void:
	$ButtonClick.play()
	pass
