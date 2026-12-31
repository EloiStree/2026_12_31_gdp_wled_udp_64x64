class_name WledSendHttpBrightnessRequest
extends Node

signal on_brightness_request_completed(result: int, response_code: int)

@export var _wled_mdns: String = "WLED64X64.local"
@export var _wled_ipv4: String = ""
@export var _http_port: int = 80

const REQUEST_TIMEOUT_SECONDS: float = 3.0

func _ready() -> void:
	_resolve_wled_address()


func _resolve_wled_address() -> bool:
	_wled_ipv4 = IP.resolve_hostname(_wled_mdns, IP.TYPE_IPV4)
	if _wled_ipv4.is_empty():
		push_warning("Could not resolve WLED mDNS hostname as IPv4: %s" % _wled_mdns)
		return false
	return true


func send_brightness_request(brightness: float) -> Error:
	if _http_port < 1 or _http_port > 65535:
		return ERR_INVALID_PARAMETER
	if _wled_ipv4.is_empty() and not _resolve_wled_address():
		return ERR_CANT_RESOLVE

	var http_request := HTTPRequest.new()
	http_request.timeout = REQUEST_TIMEOUT_SECONDS
	add_child(http_request)
	http_request.request_completed.connect(
		_on_brightness_http_request_completed.bind(http_request), CONNECT_ONE_SHOT
	)

	var url := "http://%s:%d/json/state" % [_wled_ipv4, _http_port]
	var body := JSON.stringify({"bri": clampi(roundi(brightness), 0, 255)})
	var error := http_request.request(
		url,
		PackedStringArray(["Content-Type: application/json"]),
		HTTPClient.METHOD_POST,
		body
	)
	if error != OK:
		http_request.queue_free()
		return error
	return OK


func _on_brightness_http_request_completed(
	result: int,
	response_code: int,
	_headers: PackedStringArray,
	_body: PackedByteArray,
	http_request: HTTPRequest
) -> void:
	on_brightness_request_completed.emit(result, response_code)
	if result != HTTPRequest.RESULT_SUCCESS or response_code < 200 or response_code >= 300:
		push_warning(
			"WLED brightness request failed (result %d, HTTP %d)." % [result, response_code]
		)
	http_request.queue_free()
