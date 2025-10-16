extends Control

const TEMPLATE_DB := "res://data.db"
const USER_DB := "user://data.db"

var db := SQLite.new()

@onready var player_name = $Panel/PlayerName      # Label (for name)
@onready var player_photo = $Panel/PlayerPhoto
@onready var selectlvl_btn = $SelectLevel/SelectLvlBtn

func _ready() -> void:
	# Ensure user DB exists (same logic as before)
	var db_path := _ensure_user_db()
	db.path = db_path
	db.open_db()

	var query = "SELECT id, name FROM Players ORDER BY id DESC LIMIT 1;"
	db.query(query)

	var result = db.query_result
	print(result)

	if result.size() > 0:
		var row = result[0]
		player_name.text = str(row["name"])   # Set player name
	else:
		player_name.text = "No players found"

	# --- Load profile picture from Global.gd ---
	if Global.selected_profile != "":
		var texture = load(Global.selected_profile)
		if texture:
			player_photo.texture = texture
		else:
			print("Failed to load profile image: ", Global.selected_profile)
	else:
		print("No profile image selected")


func _on_select_lvl_btn_pressed() -> void:
	AudioController.stop()
	get_tree().change_scene_to_file("res://Scenes/select_level_ui.tscn")


# -------------------------
# Helper: ensure user DB exists (same as Create script)
# -------------------------
func _ensure_user_db() -> String:
	if FileAccess.file_exists(USER_DB):
		return USER_DB
	if FileAccess.file_exists(TEMPLATE_DB):
		var src := FileAccess.open(TEMPLATE_DB, FileAccess.READ)
		if src:
			var data := src.get_buffer(src.get_length())
			src.close()
			var dst := FileAccess.open(USER_DB, FileAccess.WRITE)
			if dst:
				dst.store_buffer(data)
				dst.close()
				print("Copied template DB to user://data.db")
				return USER_DB
			else:
				push_error("Failed to create user DB")
				return USER_DB
		else:
			push_error("Failed to open template DB")
			return USER_DB

	# create new DB and Players table if no template
	var f := FileAccess.open(USER_DB, FileAccess.WRITE)
	if f:
		f.close()
		var tmpdb := SQLite.new()
		tmpdb.path = USER_DB
		tmpdb.open_db()
		tmpdb.query("CREATE TABLE IF NOT EXISTS Players (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT);")
		print("Created user DB and initialized Players table.")
	return USER_DB
