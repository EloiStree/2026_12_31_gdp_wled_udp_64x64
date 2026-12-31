class_name WledTextureAsHub75Half
extends Node


signal on_texture_with_grid_updated(texture: Texture2D)
signal on_texture_received(texture: Texture2D)



@export var _grid_color: Color = Color(0.0, 0.0, 0.0)

var _texture_build: ImageTexture = null
var _image_build: Image = null


func push_in_texture(texture: Texture2D) -> void:
	if texture == null:
		return

	on_texture_received.emit(texture)
	var source_image: Image = texture.get_image()
	if source_image == null or source_image.is_empty():
		return

	var width_with_grid: int = source_image.get_width() * 2 - 1
	var height_with_grid: int = source_image.get_height() * 2 - 1
	var image_size_changed: bool = (
		_image_build == null
		or _image_build.get_width() != width_with_grid
		or _image_build.get_height() != height_with_grid
	)
	if image_size_changed:
		_image_build = Image.create(width_with_grid, height_with_grid, false, Image.FORMAT_RGBA8)

	_image_build.fill(Color(_grid_color.r, _grid_color.g, _grid_color.b, 1.0))

	for y in range(source_image.get_height()):
		for x in range(source_image.get_width()):
			var source_color: Color = source_image.get_pixel(x, y)
			_image_build.set_pixel(
				x * 2,
				y * 2,
				Color(source_color.r, source_color.g, source_color.b, 1.0)
			)

	if _texture_build == null or image_size_changed:
		_texture_build = ImageTexture.create_from_image(_image_build)
	else:
		_texture_build.update(_image_build)

	print("Texture with grid updated: ", _texture_build)
	on_texture_with_grid_updated.emit(_texture_build)
