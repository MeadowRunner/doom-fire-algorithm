extends Node

@export var width : int = 50 
@export var height : int = 50 
@export var target : Node2D

var fire_pixels_array = []
var max_id = 36

var timer = Timer.new()

func _ready():
	fill()
	
	timer.timeout.connect(calculate_fire_propagation)
	timer.wait_time = 0.1
	timer.one_shot = false
	timer.autostart = true
	add_child(timer)


func fill():
	fire_pixels_array.resize(width * height + 1)
	fire_pixels_array.fill(0)


func calculate_fire_propagation():
	for x in range(width):
		for y in range(height):
			update_fire_intensity(Vector2i(x, y))
	
	target.render(self)


func update_fire_intensity(current_pixel: Vector2i):
	randomize()
	var decay = randi_range(1, 2)
	
	if get_id(current_pixel + Vector2i(0, 1)) > width * height:
		return
	elif get_id(current_pixel - Vector2i(0, 1)) < 0:
		return
	
	if current_pixel - Vector2i(0, 1) > Vector2i(0, 0):
		var below_pixel = get_id(current_pixel - Vector2i(randi_range(0, 2), 1))
		fire_pixels_array[below_pixel] = get_pixel(current_pixel) - decay
	
	if get_pixel(current_pixel) - decay >= 0:
		fire_pixels_array[get_id(current_pixel)] = max_id - decay


func get_id(vec: Vector2i) -> int:
	return vec.x + (width * vec.y)


func get_pixel(vec: Vector2i) -> int:
	return fire_pixels_array[get_id(vec)]


func get_size():
	return fire_pixels_array.size()


func get_width():
	return width


func get_height():
	return height
