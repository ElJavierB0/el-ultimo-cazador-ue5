class_name SaveSystem
extends RefCounted
## SaveSystem: guarda y carga la partida y el récord en archivos JSON dentro de user://.
## En Windows: %APPDATA%\Godot\app_userdata\El Último Cazador
## Un archivo dañado o incompleto se ignora: nunca debe romper el juego.

const VERSION := 1

## Rutas de los archivos (las pruebas las cambian para no tocar la partida real).
static var save_path := "user://partida.json"
static var record_path := "user://record.json"

const HUNTER_FIELDS := ["level", "xp", "max_hp", "hp", "attack", "armor", "potions", "coins"]
const STAT_FIELDS := ["coins", "enemies", "deaths", "battles", "purchases"]


## Guarda la partida actual de Game. Devuelve true si se pudo escribir.
static func save_game() -> bool:
	var hunter := {"display_name": Game.hunter.display_name}
	for field: String in HUNTER_FIELDS:
		hunter[field] = Game.hunter.get(field)
	var data := {
		"version": VERSION,
		"level_index": Game.level_index,
		"lives": Game.lives,
		"score": Game.score.total,
		"stats": Game.stats.duplicate(),
		"hunter": hunter,
	}
	return _write(save_path, data)


## Hay una partida guardada y es válida.
static func has_save() -> bool:
	return not _read_valid().is_empty()


## Carga la partida en Game. Si no existe o está dañada devuelve false y no cambia nada.
static func load_game() -> bool:
	var data := _read_valid()
	if data.is_empty():
		return false
	Game.new_game()
	Game.level_index = int(data.level_index)
	Game.lives = int(data.lives)
	Game.score.total = int(data.score)
	for field: String in STAT_FIELDS:
		Game.stats[field] = int(data.stats[field])
	Game.hunter.display_name = str(data.hunter.display_name)
	for field: String in HUNTER_FIELDS:
		Game.hunter.set(field, int(data.hunter[field]))
	return true


static func delete_save() -> void:
	if FileAccess.file_exists(save_path):
		DirAccess.remove_absolute(save_path)


## Mejor puntaje guardado (0 si no hay).
static func get_record() -> int:
	var data: Variant = _read(record_path)
	if data is Dictionary and data.has("record") and (data.record is float or data.record is int):
		return maxi(0, int(data.record))
	return 0


## Guarda el puntaje solo si supera el récord. Devuelve true si fue nuevo récord.
static func submit_record(points: int) -> bool:
	if points <= get_record():
		return false
	return _write(record_path, {"record": points})


## ---------- Archivos ----------

static func _write(path: String, data: Dictionary) -> bool:
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(JSON.stringify(data, "\t"))
	return true


static func _read(path: String) -> Variant:
	if not FileAccess.file_exists(path):
		return null
	return JSON.parse_string(FileAccess.get_file_as_string(path))


## Lee la partida y revisa que tenga todos los datos y en rangos razonables. Vacío si no es válida.
static func _read_valid() -> Dictionary:
	var data: Variant = _read(save_path)
	if not data is Dictionary:
		return {}
	for key: String in ["level_index", "lives", "score"]:
		if not _is_number(data.get(key)):
			return {}
	if not data.get("stats") is Dictionary or not data.get("hunter") is Dictionary:
		return {}
	for field: String in STAT_FIELDS:
		if not _is_number(data.stats.get(field)):
			return {}
	for field: String in HUNTER_FIELDS:
		if not _is_number(data.hunter.get(field)):
			return {}
	if not data.hunter.get("display_name") is String:
		return {}
	var level := int(data.level_index)
	var armor := int(data.hunter.armor)
	if level < 0 or level >= Game.LEVELS.size() or int(data.lives) < 1:
		return {}
	if armor < 0 or armor >= Hunter.ARMORS.size() or int(data.hunter.max_hp) < 1 or int(data.hunter.level) < 1:
		return {}
	return data


static func _is_number(value: Variant) -> bool:
	return value is float or value is int
