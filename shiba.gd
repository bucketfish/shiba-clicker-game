extends Sprite2D


signal increase_click
var time_since_last_increase = 0
var shiba_unlocked = false

var plusone_scene = preload("res://plusone.tscn")

func _ready():
	time_since_last_increase = 0


func _process(delta):
	if !shiba_unlocked:
		return

	time_since_last_increase += delta
	
	if time_since_last_increase >= 1:
		time_since_last_increase -= 1
		
		increase_click.emit()
		var plusone = plusone_scene.instantiate()
		self.add_child(plusone)


func unlock_shiba():
	shiba_unlocked = true 
	self.visible = true
