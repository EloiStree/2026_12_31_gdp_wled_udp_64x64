class_name WledSentByteInHumanFormat
extends Node

signal on_new_value_received(value)

@export var _format_to_display: String



func push_in_totale_bytes(value: int) -> void:
	var human_readable_value := ""
	
	if value >= 1_000_000_000:  # Gigabytes
		var gb = float(value) / 1_000_000_000.0
		human_readable_value = "%.2f GB" % gb
	elif value >= 1_000_000:  # Megabytes
		var mb = float(value) / 1_000_000.0
		human_readable_value = "%.2f MB" % mb
	elif value >= 1_000:  # Kilobytes
		var kb = float(value) / 1_000.0
		human_readable_value = "%.2f KB" % kb
	else:
		human_readable_value = "%d B" % value
	
	if _format_to_display != "":
		human_readable_value = _format_to_display.format(human_readable_value)
	
	emit_signal("on_new_value_received", human_readable_value)
