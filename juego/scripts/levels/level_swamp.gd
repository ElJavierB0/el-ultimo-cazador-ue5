class_name LevelSwamp
extends LevelBase
## Nivel 2: Pantano de Bruma. Guardián: Bruja del Pantano.

func _setup_level() -> void:
	level_name = "Pantano de Bruma"
	music = "swamp"
	columns = 120


func _theme() -> Dictionary:
	return {
		"sky_top": Color("#040a08"), "sky_horizon": Color("#1c3a2e"), "fog": Color("#1f3d30"), "fog_density": 0.032,
		"moon": Color("#9fe8c0"), "moon_energy": 0.95, "ambient": Color("#3f6a58"), "ambient_energy": 0.6,
		"top": Color("#2f4a24"), "side": Color("#18140e"), "platform": Color("#3a3a2a"), "mountain": Color("#0a1a14"),
	}


## Todo vacío mide máximo 3 celdas y los escalones máximo 2 filas, así que todo se puede saltar.
func _layout() -> void:
	start(2, 8)
	ground(0, 18, 2)
	coins(6, 6, 3)
	enemy("esqueleto", 13, 8)

	water(18, 21)
	ground(21, 32, 2)
	platform(24, 6, 3)
	coins(24, 5, 3)

	ground(32, 44, 3)
	bonfire(35, 7)
	enemy("asesino", 40, 7)

	water(44, 47)
	ground(47, 58, 2)
	platform(50, 6, 3)
	coins(50, 5, 3)
	potion(55, 8)

	water(58, 61)
	ground(61, 72, 2)
	bonfire(63, 8)
	enemy("esqueleto", 69, 8)

	water(72, 75)
	ground(75, 84, 3)
	coins(77, 7, 3)
	enemy("asesino", 81, 7)

	water(84, 87)
	ground(87, 120, 2)
	bonfire(90, 8)
	potion(93, 8)
	enemy("bruja", 106, 8)
	exit(115, 8)


func _build_backdrop() -> void:
	_build_swamp_moon()
	_build_hills()
	_build_dead_trees()
	scatter(["bone_A", "skull", "ribcage", "gravestone", "rubble_large"], 0.45, 1.0)
	prop("crypt", Vector3(26, ground_at(26), -4.5), 1.6, 0.2, Color("#6a7a70"))
	prop("crypt", Vector3(78, ground_at(78), -5.0), 1.9, -0.3, Color("#6a7a70"))
	lanterns(["lantern_standing", "post_lantern"], Color("#6dff9a"), 12.0)


## Luna verdosa y pálida, medio oculta por la bruma.
func _build_swamp_moon() -> void:
	var sphere := SphereMesh.new()
	sphere.radius = 4.0
	sphere.height = 8.0
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.albedo_color = Color("#b8dcc4")
	mat.disable_fog = true
	_mesh(sphere, mat, Vector3(60, 20, -85))


## Colinas bajas y redondeadas al fondo.
func _build_hills() -> void:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = _theme().mountain
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	var x := -30.0
	while x < columns + 40:
		var hill := SphereMesh.new()
		var r := _decor.randf_range(10.0, 18.0)
		hill.radius = r
		hill.height = r * 0.9
		_mesh(hill, mat, Vector3(x, 0, _decor.randf_range(-65.0, -50.0)))
		x += _decor.randf_range(14.0, 22.0)


## Árboles muertos en tres capas de profundidad.
func _build_dead_trees() -> void:
	for layer in 3:
		var z: float = [-3.6, -7.5, -13.0][layer]
		var step: float = [3.2, 3.8, 4.6][layer]
		var x := -12.0
		while x < columns + 12:
			var base := float(ground_at(x)) if ground_at(x) > 0 else 1.0
			var dead: String = ["tree_dead_large", "tree_dead_medium", "tree_dead_small"][_decor.randi() % 3]
			prop(dead, Vector3(x, base, z), 1.0 + layer * 0.5 + _decor.randf() * 0.6, _decor.randf() * TAU, Color("#4a5a48"))
			x += step + _decor.randf() * step
