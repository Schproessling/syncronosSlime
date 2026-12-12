extends Camera2D


@export_group("Geschwindigkeit")
@export var bewegungs_geschwindigkeit: float = 1.0
@export var zoom_geschwindigkeit: float = 5

@export_group("Zoom & Abstand")
@export var rand_abstand: Vector2 = Vector2(100, 100) # Puffer in Pixeln zum Bildschirmrand
@export var min_zoom: float = 0.5 # Maximal herausgezoomt (kleinerer Wert = weiter weg)
@export var max_zoom: float = 10 # Maximal herangezoomt (1.0 = Standardgröße)

@export_group("Ohne Charaktere")
@export var ziel_position_wenn_leer: Vector2 = Vector2.ZERO
@export var zoom_wenn_leer: float = 2.5

func _process(delta: float) -> void:
	# 1. Alle aktiven Charaktere aus der Gruppe "caracter" abrufen
	var alle_spieler = get_tree().get_nodes_in_group("caracter")
	
	# Nur gültige (nicht gerade gelöschte) Charaktere herausfiltern
	var aktive_spieler: Array[Node2D] = []
	for spieler in alle_spieler:
		if is_instance_valid(spieler):
			aktive_spieler.append(spieler)
			
	# Wenn kein Charakter mehr existiert, zum eingestellten Punkt fahren und herauszoomen
	if aktive_spieler.is_empty():
		global_position = global_position.lerp(ziel_position_wenn_leer, bewegungs_geschwindigkeit * delta)
		var ziel_zoom = Vector2(zoom_wenn_leer, zoom_wenn_leer)
		zoom = zoom.lerp(ziel_zoom, zoom_geschwindigkeit * delta)
		return
		
	
	var bereich = Rect2(aktive_spieler[0].global_position, Vector2.ZERO)
	for spieler in aktive_spieler:
		bereich = bereich.expand(spieler.global_position)
		
	# 3. Kamera sanft in die Mitte aller Charaktere bewegen
	var ziel_position = bereich.get_center()
	global_position = global_position.lerp(ziel_position, bewegungs_geschwindigkeit * delta)
	
	# 4. Puffer zum Bildschirmrand hinzufügen
	bereich = bereich.grow_individual(rand_abstand.x, rand_abstand.y, rand_abstand.x, rand_abstand.y)
	
	# 5. Passenden Zoom-Faktor für die Bildschirmgröße berechnen
	var bildschirm_groesse = get_viewport_rect().size
	var zoom_x = bildschirm_groesse.x / max(bereich.size.x, 1.0)
	var zoom_y = bildschirm_groesse.y / max(bereich.size.y, 1.0)
	var ziel_zoom_wert = clamp(min(zoom_x, zoom_y), min_zoom, max_zoom)
	
	# 6. Zoom sanft anpassen
	var ziel_zoom = Vector2(ziel_zoom_wert, ziel_zoom_wert)
	zoom = zoom.lerp(ziel_zoom, zoom_geschwindigkeit * delta)
