extends Area2D

@export var szene_zum_spawnen: PackedScene 

#
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("caracter"):
		body.queue_free()
		spawn_objekt.call_deferred()
		

func spawn_objekt() -> void:
	#Prüfen, ob im Inspektor eine Szene zugewiesen wurde
	if szene_zum_spawnen == null:
		return
		
	var neues_objekt = szene_zum_spawnen.instantiate()
	
	neues_objekt.global_position = global_position
	
	get_tree().current_scene.add_child(neues_objekt)
