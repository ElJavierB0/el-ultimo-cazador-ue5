extends Node
## Renderiza una escena limpia del juego (sin HUD) para la portada y el empaque:
## el cazador frente al guardián del nivel, con la cámara libre.
## Uso: godot --path juego --resolution 1920x1080 res://tools/keyart.tscn -- --level=0 --out=/ruta/salida.png
## Opciones: --gap=3.2 (distancia al guardián) --cam=x,y,z (respecto al punto medio)
## --look=0.9 y --lookx=0 (punto al que mira la cámara, respecto al punto medio)


func _ready() -> void:
	var opts := {"level": "0", "out": "user://keyart.png", "gap": "3.2", "cam": "-1.5,1.6,7.5", "look": "0.9", "lookx": "0"}
	for arg in OS.get_cmdline_user_args():
		var parts := arg.trim_prefix("--").split("=", true, 1)
		if parts.size() == 2:
			opts[parts[0]] = parts[1]
	Game.new_game()
	Game.hunter.armor = Hunter.ARMORS.size() - 1  # Aspecto final del cazador
	var level: LevelBase = (load(Game.LEVELS[int(opts.level)]) as GDScript).new()
	add_child(level)
	await get_tree().process_frame
	level.hud.visible = false
	var boss := level.find_children("*", "Guardian", true, false)[0] as Guardian
	level.player.global_position = boss.global_position + Vector3(-float(opts.gap), 0.4, 0)
	level.player.active = false
	for i in 60:
		await get_tree().physics_frame
	boss.set_physics_process(false)
	level.player.actor.face(1)
	boss.actor.face(-1)
	level.set_process(false)
	var mid := (level.player.global_position + boss.global_position) * 0.5
	var c := (opts.cam as String).split_floats(",")
	level.camera.position = mid + Vector3(c[0], c[1], c[2])
	level.camera.look_at(mid + Vector3(float(opts.lookx), float(opts.look), 0))
	level.camera.fov = 40.0
	for i in 40:
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png(opts.out)
	print("Portada guardada en ", opts.out)
	get_tree().quit()
