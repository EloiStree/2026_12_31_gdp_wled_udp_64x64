class_name WledEmitSubviewAsTexture
extends Node



signal on_emitted_texture_from_subview(texture: Texture2D)


@export var _linked_subview:SubViewport



func emit_texture_in_the_subview() -> void:
	if _linked_subview:
		var texture: Texture2D = _linked_subview.get_texture()
		on_emitted_texture_from_subview.emit(texture)
