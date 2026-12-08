extends Sprite2D

@export var pixel_scale : int = 10

const COLORS = [
	Color8(  7,  7,  7), Color8( 31,  7,  7), Color8( 47, 15,  7), Color8( 71, 15,  7), Color8( 87, 23,  7), Color8(103, 31,  7), Color8(119, 31,  7), Color8(143, 39,  7),
	Color8(159, 47,  7), Color8(175, 63,  7), Color8(191, 71,  7), Color8(199, 71,  7), Color8(223, 79,  7), Color8(223, 87,  7), Color8(223, 87,  7), Color8(215, 95,  7),
	Color8(215, 95,  7), Color8(215,103, 15), Color8(207,111, 15), Color8(207,119, 15), Color8(207,127, 15), Color8(207,135, 23), Color8(199,135, 23), Color8(199,143, 23),
	Color8(199,151, 31), Color8(191,159, 31), Color8(191,159, 31), Color8(191,167, 39), Color8(191,167, 39), Color8(191,175, 47), Color8(183,175, 47), Color8(183,183, 47),
	Color8(183,183, 55), Color8(207,207,111), Color8(223,223,159), Color8(239,239,199), Color8(255,255,255)
]

func _ready():
	global_position = Vector2(1024, 500) / 2.0
	scale = Vector2(pixel_scale, pixel_scale)
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

func render(target):	
	var img = Image.create_empty(target.width, target.height, false, Image.FORMAT_RGBA8)
	
	for x in range(target.width):
		for y in range(target.height):
			var id = clampi(int(abs(target.get_pixel(Vector2(x, y)))), 0, target.max_id)
			img.set_pixel(x, y, COLORS[id])
	texture = ImageTexture.create_from_image(img)
