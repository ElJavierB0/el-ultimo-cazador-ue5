class_name Bestiary
extends RefCounted
## Bestiary: estadísticas, ataques y apariencia de cada enemigo. Ninguno se repite.
## Para agregar un enemigo basta con sumar su entrada aquí y colocarlo en un nivel.
##   effect: raise_atk, lower_atk, lower_def, heal, drain   ·   anim: cast, raise

const ENEMIES := {
	# ---------- Nivel 1: Bosque de Velmora ----------
	"bandido": {
		"name": "Bandido", "type": "humano", "hp": 22, "atk": 5, "def": 1, "xp": 35, "score": 100, "coins": 5,
		"model": {"file": "Rogue", "height": 1.6, "hide": ["1H_Crossbow", "2H_Crossbow", "Throwable"],
			"hue": 0.02, "sat": 0.55, "light": 0.62},
		"moves": [
			{"name": "Tajo", "power": 4, "weight": 3},
			{"name": "Patada sucia", "power": 2, "weight": 2, "effect": "lower_def"},
		],
	},
	"saqueador": {
		"name": "Saqueador", "type": "humano", "hp": 30, "atk": 6, "def": 2, "xp": 50, "score": 150, "coins": 7,
		"model": {"file": "Barbarian", "height": 1.7, "hide": ["2H_Axe", "Mug", "1H_Axe_Offhand"],
			"hue": -0.03, "sat": 0.5, "light": 0.58},
		"moves": [
			{"name": "Hachazo", "power": 5, "weight": 3},
			{"name": "Grito de guerra", "power": 0, "weight": 1, "effect": "raise_atk"},
		],
	},
	"caballero": {
		"name": "Caballero Caído", "type": "humano", "hp": 60, "atk": 7, "def": 3, "xp": 160, "score": 1000, "coins": 15,
		"boss": true,
		"model": {"file": "Knight", "height": 2.35,
			"hide": ["1H_Sword_Offhand", "Badge_Shield", "Rectangle_Shield", "Round_Shield", "2H_Sword"],
			"hue": 0.0, "sat": 0.18, "light": 0.48, "tint": Color("#5a1010"), "tint_amount": 0.25},
		"moves": [
			{"name": "Estocada", "power": 5, "weight": 3},
			{"name": "Embestida con escudo", "power": 8, "weight": 1},
			{"name": "Juramento roto", "power": 0, "weight": 1, "effect": "raise_atk"},
		],
	},
	# ---------- Nivel 2: Pantano de Bruma ----------
	"esqueleto": {
		"name": "Esqueleto Errante", "type": "nomuerto", "hp": 24, "atk": 6, "def": 1, "xp": 45, "score": 120, "coins": 4,
		"model": {"file": "Skeleton_Minion", "height": 1.6, "eyes": Color("#7dff6a"),
			"hue": 0.08, "sat": 0.7, "light": 0.8, "tint": Color("#8fa88a"), "tint_amount": 0.25},
		"moves": [
			{"name": "Garra ósea", "power": 4, "weight": 3},
			{"name": "Chasquido", "power": 2, "weight": 2, "effect": "lower_def"},
		],
	},
	"asesino": {
		"name": "Asesino Óseo", "type": "nomuerto", "hp": 28, "atk": 7, "def": 2, "xp": 55, "score": 180, "coins": 6,
		"model": {"file": "Skeleton_Rogue", "height": 1.6, "eyes": Color("#7dff6a"),
			"hue": 0.1, "sat": 0.6, "light": 0.65, "tint": Color("#4f6a52"), "tint_amount": 0.35},
		"moves": [
			{"name": "Puñalada", "power": 5, "weight": 3},
			{"name": "Velo de sombras", "power": 0, "weight": 1, "effect": "lower_atk"},
		],
	},
	"bruja": {
		"name": "Bruja del Pantano", "type": "arcano", "hp": 65, "atk": 8, "def": 3, "xp": 220, "score": 1500, "coins": 20,
		"boss": true,
		"model": {"file": "Mage", "height": 2.2, "hide": ["Spellbook", "Spellbook_open", "1H_Wand"],
			"hue": 0.3, "sat": 0.6, "light": 0.6, "tint": Color("#2f6a3a"), "tint_amount": 0.3},
		"moves": [
			{"name": "Maldición", "power": 6, "weight": 3, "anim": "cast"},
			{"name": "Brebaje", "power": 0, "weight": 1, "effect": "heal", "anim": "raise"},
			{"name": "Niebla", "power": 2, "weight": 1, "effect": "lower_atk", "anim": "cast"},
		],
	},
	# ---------- Nivel 3: Castillo de Ceniza ----------
	"hechicero": {
		"name": "Hechicero Esquelético", "type": "nomuerto", "hp": 30, "atk": 8, "def": 2, "xp": 70, "score": 220, "coins": 6,
		"model": {"file": "Skeleton_Mage", "height": 1.65, "eyes": Color("#c27aff"),
			"hue": -0.02, "sat": 0.45, "light": 0.55, "tint": Color("#5a1a14"), "tint_amount": 0.3},
		"moves": [
			{"name": "Rayo sombrío", "power": 6, "weight": 3, "anim": "cast"},
			{"name": "Lamento", "power": 0, "weight": 1, "effect": "lower_atk", "anim": "raise"},
		],
	},
	"senor": {
		"name": "Señor de la Ceniza", "type": "nomuerto", "hp": 90, "atk": 10, "def": 4, "xp": 400, "score": 2500, "coins": 30,
		"boss": true,
		"model": {"file": "Skeleton_Warrior", "height": 2.8, "eyes": Color("#ff7a1a"),
			"hue": 0.0, "sat": 0.3, "light": 0.38, "tint": Color("#2a0806"), "tint_amount": 0.45},
		"moves": [
			{"name": "Hoja de ceniza", "power": 7, "weight": 3},
			{"name": "Llamarada negra", "power": 10, "weight": 1, "anim": "cast"},
			{"name": "Absorber", "power": 4, "weight": 1, "effect": "drain"},
		],
	},
}

const TYPE_LABEL := {"humano": "Humano", "nomuerto": "No-muerto", "arcano": "Arcano"}

const HUNTER_MODEL := {
	"file": "Rogue_Hooded", "height": 1.65, "sword": true,
	"hide": ["1H_Crossbow", "2H_Crossbow", "Throwable", "Knife_Offhand"],
}
## Colores del cazador según la vestimenta equipada.
const HUNTER_PALETTES := [
	{"hue": 0.0, "sat": 0.14, "light": 0.62},
	{"hue": 0.0, "sat": 0.2, "light": 0.95, "tint": Color("#8a9ab4"), "tint_amount": 0.35},
	{"hue": 0.0, "sat": 0.12, "light": 0.62, "tint": Color("#6a0a1a"), "tint_amount": 0.4},
]


static func get_enemy(kind: String) -> Dictionary:
	assert(ENEMIES.has(kind), "El enemigo no existe en el bestiario: " + kind)
	return ENEMIES[kind]


static func hunter_model(armor: int) -> Dictionary:
	var spec := HUNTER_MODEL.duplicate()
	spec.merge(HUNTER_PALETTES[armor])
	return spec
