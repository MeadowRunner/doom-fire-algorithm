extends Node


#var FireMap = preload("res://core/FireMap.gd").new()
#var Render = preload("res://core/Render.gd").new()

var FireMap = preload("res://core/FireMap.gd").new()
var Render = preload("res://core/Render.gd").new()

func _ready():
	add_child(FireMap)
	add_child(Render)
	FireMap.target = Render
	
	FireMap.max_id = $bar.value

func _on_bar_value_changed(value):
	FireMap.max_id = value
