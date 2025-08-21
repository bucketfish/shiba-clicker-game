extends Node2D

var clicks = 0

@onready var clicks_label = $Label
@onready var shiba = $Shiba

var plusone_scene = preload("res://plusone.tscn")

func _on_flower_clicked():
	update_clicks(1)
	
	var plusone = plusone_scene.instantiate()
	plusone.position = get_viewport().get_mouse_position() + Vector2(0,-5)
	self.add_child(plusone)
	
	$AudioStreamPlayer.play()


func _on_shiba_increase_click():
	update_clicks(1)


func update_clicks(update_amount):
	clicks += update_amount
	clicks_label.text = "clicks: " + str(clicks)

func _on_buy_shiba_button_pressed():
	if clicks < 20:
		return
		
	update_clicks(-20)
	shiba.unlock_shiba()
