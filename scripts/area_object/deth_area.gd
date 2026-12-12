extends Area2D

#Löscht den Spieler der die Fläche betreten hat
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("caracter"):
		body.queue_free()
