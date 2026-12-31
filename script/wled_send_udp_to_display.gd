class_name WledSendUdpToDisplay
extends Node


signal on_byte_sent_to_target(byte_count: int)
signal on_byte_sent_to_target_as_string(byte_count: String)

signal on_byte_sent_to_target_total(byte_count: int)
signal on_byte_sent_to_target_total_as_string(byte_count: String)


@export var _wled_mdns: String = "WLED64X64.local"
@export var _udp_ipv4_from_mdns: String = ""
@export var _udp_port: int = 21324
@export var _http_port: int = 80

@export var _use_timeout: bool = false

const DNRGB_PROTOCOL: int = 4
const REALTIME_TIMEOUT_SECONDS: int = 255
const MAX_PIXELS_PER_PACKET: int = 256
const MAX_PIXEL_COUNT: int = 65536



var _send_byte_to_target_total: int = 0


func _ready() -> void:
	_resolve_wled_ipv4()


func _resolve_wled_ipv4() -> bool:
	_udp_ipv4_from_mdns = IP.resolve_hostname(_wled_mdns, IP.TYPE_IPV4)
	if _udp_ipv4_from_mdns.is_empty():
		push_warning("Could not resolve WLED mDNS hostname as IPv4: %s" % _wled_mdns)
		return false
	return true






func send_texture_to_1d_color_array(texture: Texture2D) -> Error:
	if texture == null:
		return ERR_INVALID_PARAMETER

	var image: Image = texture.get_image()
	if image == null or image.is_empty():
		return ERR_INVALID_DATA

	var width: int = image.get_width()
	var height: int = image.get_height()
	if width * height > MAX_PIXEL_COUNT:
		return ERR_INVALID_PARAMETER

	var colors: Array[Color] = []
	colors.resize(width * height)
	for y in range(height):
		for x in range(width):
			colors[y * width + x] = image.get_pixel(x, y)
	return send_1d_color_array(colors)






func send_1d_color_array(colors: Array[Color]) -> Error:
	return send_color_range(0, colors)


func send_color_at_2d_index(x: int, y: int, matrix_width: int, color: Color) -> Error:
	var index := y * matrix_width + x
	return send_color_at_index(index, color)

func send_color_at_index(index: int, color: Color) -> Error:
	var colors: Array[Color] = [color]
	return send_color_range(index, colors)


func send_color_range(start_index: int, colors: Array[Color]) -> Error:
	if start_index < 0 or start_index > MAX_PIXEL_COUNT:
		return ERR_INVALID_PARAMETER
	if colors.size() > MAX_PIXEL_COUNT or start_index + colors.size() > MAX_PIXEL_COUNT:
		return ERR_INVALID_PARAMETER
	if colors.is_empty():
		return OK

	var udp := PacketPeerUDP.new()
	var error := _connect_udp(udp)
	if error != OK:
		return error
	error = _send_dnrgb_range(udp, start_index, colors)
	udp.close()
	return error


func send_color_rectangle(
	x: int,
	y: int,
	width: int,
	height: int,
	matrix_width: int,
	matrix_height: int,
	colors: Array[Color]
) -> Error:
	if matrix_width <= 0 or matrix_height <= 0 or matrix_width * matrix_height > MAX_PIXEL_COUNT:
		return ERR_INVALID_PARAMETER
	if width <= 0 or height <= 0 or x < 0 or y < 0:
		return ERR_INVALID_PARAMETER
	if x + width > matrix_width or y + height > matrix_height:
		return ERR_INVALID_PARAMETER
	if colors.size() != width * height:
		return ERR_INVALID_PARAMETER

	var udp := PacketPeerUDP.new()
	var error := _connect_udp(udp)
	if error != OK:
		return error

	for row in range(height):
		var row_colors: Array[Color] = []
		for column in range(width):
			row_colors.append(colors[row * width + column])
		var start_index := (y + row) * matrix_width + x
		error = _send_dnrgb_range(udp, start_index, row_colors)
		if error != OK:
			udp.close()
			return error

	udp.close()
	return OK


func _connect_udp(udp: PacketPeerUDP) -> Error:
	if _udp_ipv4_from_mdns.is_empty() and not _resolve_wled_ipv4():
		return ERR_CANT_RESOLVE
	return udp.connect_to_host(_udp_ipv4_from_mdns, _udp_port)


func _send_dnrgb_range(udp: PacketPeerUDP, start_index: int, colors: Array[Color]) -> Error:
	for packet_start in range(0, colors.size(), MAX_PIXELS_PER_PACKET):
		var packet := PackedByteArray()
		packet.append(DNRGB_PROTOCOL)
		packet.append( 0 if _use_timeout else 255)
		var packet_index := start_index + packet_start
		packet.append((packet_index >> 8) & 0xFF)
		packet.append(packet_index & 0xFF)

		var packet_end: int = min(packet_start + MAX_PIXELS_PER_PACKET, colors.size())
		for pixel_index in range(packet_start, packet_end):
			var color: Color = colors[pixel_index]
			packet.append(roundi(clampf(color.r, 0.0, 1.0) * 255.0))
			packet.append(roundi(clampf(color.g, 0.0, 1.0) * 255.0))
			packet.append(roundi(clampf(color.b, 0.0, 1.0) * 255.0))

		var error := udp.put_packet(packet)
		if error != OK:
			return error
		var size_sent = packet.size()
		_send_byte_to_target_total += size_sent
		on_byte_sent_to_target.emit(size_sent)
		on_byte_sent_to_target_as_string.emit(str(size_sent))
		on_byte_sent_to_target_total.emit(_send_byte_to_target_total)
		on_byte_sent_to_target_total_as_string.emit(str(_send_byte_to_target_total))

	return OK




func send_random_color_array_64x64() -> Error:
	return send_random_color_array_nxm(64, 64)


func send_random_color_array_64x128() -> Error:
	return send_random_color_array_nxm(64, 128)


func send_random_color_array_nxm(width: int, height: int) -> Error:
	if width <= 0 or height <= 0 or width * height > MAX_PIXEL_COUNT:
		return ERR_INVALID_PARAMETER
	var pixels: Array[Color] = []
	pixels.resize(width * height)
	for pixel_index in range(pixels.size()):
		pixels[pixel_index] = Color(randf(), randf(), randf())
	return send_1d_color_array(pixels)



func send_solid_color_rgb_64x64(r: float, g: float, b: float) -> Error:
	var colors: Array[Color] = []
	colors.resize(64 * 64)
	for i in range(colors.size()):
		colors[i] = Color(r, g, b)
	return send_1d_color_array(colors)

func send_solid_color_rgb_64x128(r: float, g: float, b: float) -> Error:
	var colors: Array[Color] = []
	colors.resize(64 * 128)
	for i in range(colors.size()):
		colors[i] = Color(r, g, b)
	return send_1d_color_array(colors)

func send_solid_color_hue_64x64(hue: float) -> Error:
	var colors: Array[Color] = []
	colors.resize(64 * 64)
	for i in range(colors.size()):
		colors[i] = Color.from_hsv(hue, 1.0, 1.0)
	return send_1d_color_array(colors)

func send_solid_color_hue_64x128(hue: float) -> Error:
	var colors: Array[Color] = []
	colors.resize(64 * 128)
	for i in range(colors.size()):
		colors[i] = Color.from_hsv(hue, 1.0, 1.0)
	return send_1d_color_array(colors)


func send_solid_color(color: Color) -> Error:
	var colors: Array[Color] = []
	colors.resize(64 * 64)
	for i in range(colors.size()):
		colors[i] = color
	return send_1d_color_array(colors)
