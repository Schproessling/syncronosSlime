extends Node2D


var aktion_ausgefuehrt := false
var level_won := false

func _process(_delta: float) -> void:
	# Space um das Level zu restarten
	if Input.is_action_just_pressed("restart_level"):
		if level_won == false:
			get_tree().reload_current_scene()
			return
		else: 
			get_tree().change_scene_to_file("res://scenes/levels/level_tutorial_3.tscn")
		
	# Schaut, ob noch caracter existieren
	if aktion_ausgefuehrt:
		return

	var verbleibende_spieler = get_tree().get_nodes_in_group("caracter")

	var anzahl_lebend := 0
	for spieler in verbleibende_spieler:
		if is_instance_valid(spieler) and not spieler.is_queued_for_deletion():
			anzahl_lebend += 1
			
	# 3. Wenn 0 Spieler übrig sind -> Aktion ausführen!
	if anzahl_lebend == 0:
		aktion_ausgefuehrt = true
		alle_spieler_weg()

func alle_spieler_weg() -> void:
	# Alle aktuellen Win-Flags aus der Gruppe "win_flag" zählen
	var win_flags = get_tree().get_nodes_in_group("win_flag")
	var anzahl_flags := 0
	
	for flag in win_flags:
		if is_instance_valid(flag) and not flag.is_queued_for_deletion():
			anzahl_flags += 1
			
	print("GEZÄHLTE FLAGS: ", anzahl_flags)
	print("WER IST IN DER GRUPPE: ", win_flags)
	if anzahl_flags >= 2:
		#return
		level_won = true
		%CanvasLayer2.visible = true
	else:
		#return
		%CanvasLayer.visible = true
