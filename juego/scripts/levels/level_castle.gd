class_name LevelCastle
extends LevelBase
## Nivel 3: Castillo de Ceniza. Guardián final: Señor de la Ceniza.

func _setup_level() -> void:
	level_name = "Castillo de Ceniza"
	music = "castle"
	columns = 120


func _theme() -> Dictionary:
	return {
		"sky_top": Color("#0c0303"), "sky_horizon": Color("#4a1410"), "fog": Color("#3a2422"), "fog_density": 0.026,
		"moon": Color("#ffb08a"), "moon_energy": 0.9, "ambient": Color("#6a4a48"), "ambient_energy": 0.55,
		"top": Color("#4a4440"), "side": Color("#1c1816"), "platform": Color("#3a3230"), "mountain": Color("#120606"),
	}


## Todo vacío mide máximo 3 celdas y los escalones máximo 2 filas, así que todo se puede saltar.
## Filas: un objeto sobre suelo de 2 va en la fila 8, sobre suelo de 3 en la 7 y sobre suelo de 4 en la 6.
func _layout() -> void:
	start(2, 8)
	ground(0, 16, 2)
	coins(6, 6, 3)
	enemy("hechicero", 12, 8)

	# Foso 1
	ground(19, 30, 3)
	platform(22, 5, 3)
	coins(22, 4, 3)
	potion(28, 7)

	ground(30, 42, 4)
	bonfire(32, 6)
	enemy("hechicero", 38, 6)

	# Foso 2
	ground(45, 58, 2)
	platform(49, 6, 3)
	coins(49, 5, 3)

	# Foso 3
	ground(61, 74, 3)
	bonfire(63, 7)
	coins(66, 6, 3)
	enemy("hechicero", 70, 7)

	# Foso 4 y estrado del trono
	ground(76, 84, 2)
	ground(84, 90, 4)
	potion(86, 6)
	ground(90, 120, 3)
	bonfire(93, 7)
	enemy("senor", 104, 7)
	exit(114, 7)


func _build_backdrop() -> void:
	_build_glow()
	_build_towers()
	_build_hall()
	scatter(["rubble_large", "sword_shield_broken", "barrel_large"], 0.35, 1.0)
	lanterns(["candle_lit", "candle_lit"], Color("#ff6a2a"), 10.0)


## Luna roja con un resplandor detrás, como si el castillo ardiera.
func _build_glow() -> void:
	var sphere := SphereMesh.new()
	sphere.radius = 5.0
	sphere.height = 10.0
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.albedo_color = Color("#d8583a")
	mat.disable_fog = true
	_mesh(sphere, mat, Vector3(85, 24, -90))
	var halo := SphereMesh.new()
	halo.radius = 9.0
	halo.height = 18.0
	var halo_mat := StandardMaterial3D.new()
	halo_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	halo_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	halo_mat.albedo_color = Color(0.85, 0.25, 0.12, 0.18)
	halo_mat.disable_fog = true
	_mesh(halo, halo_mat, Vector3(85, 24, -92))


## Silueta de torres y murallas al fondo: bloques con torres cilíndricas y techos cónicos.
func _build_towers() -> void:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = _theme().mountain
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	var x := -30.0
	while x < columns + 40:
		var z := _decor.randf_range(-62.0, -48.0)
		var wall := BoxMesh.new()
		wall.size = Vector3(_decor.randf_range(10.0, 18.0), _decor.randf_range(8.0, 14.0), 3.0)
		_mesh(wall, mat, Vector3(x, wall.size.y / 2.0 - 1.0, z))
		var height := _decor.randf_range(16.0, 30.0)
		var tower := CylinderMesh.new()
		tower.top_radius = 2.2
		tower.bottom_radius = 2.6
		tower.height = height
		tower.radial_segments = 8
		_mesh(tower, mat, Vector3(x + wall.size.x / 2.0, height / 2.0 - 1.0, z))
		var roof := CylinderMesh.new()
		roof.top_radius = 0.0
		roof.bottom_radius = 3.2
		roof.height = 6.0
		roof.radial_segments = 8
		_mesh(roof, mat, Vector3(x + wall.size.x / 2.0, height + 2.0, z))
		x += _decor.randf_range(16.0, 26.0)


## Columnas, arcos y estandartes del salón detrás del camino.
func _build_hall() -> void:
	var stone := Color("#7a6a66")
	var x := 4.0
	while x < columns - 4:
		var base := float(ground_at(x)) if ground_at(x) > 0 else 0.0
		if base > 0.0:
			var piece: String = ["column", "pillar_decorated"][_decor.randi() % 2]
			prop(piece, Vector3(x, base, -3.2), 1.3, 0.0, stone)
			if _decor.randf() < 0.5:
				prop("banner_patternA_red", Vector3(x + 1.5, base + 1.2, -3.0), 1.0)
		x += 6.0 + _decor.randf() * 3.0
	for gate_x: float in [8.0, 100.0]:
		prop("arch_gate", Vector3(gate_x, ground_at(gate_x), -2.6), 1.4, 0.0, stone)
