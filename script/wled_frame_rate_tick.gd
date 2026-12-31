class_name WledFrameRateTick
extends Node

signal on_tick()

@export var _use_frame_rate_tick: bool = true

@export var _frame_rate: int = 10

var _time_accumulator: float = 0.0

func _process(delta: float) -> void:
	if not _use_frame_rate_tick or _frame_rate <= 0:
		return
	_time_accumulator += delta
	var frame_time: float = 1.0 / _frame_rate
	while _time_accumulator >= frame_time:
		_time_accumulator -= frame_time
		on_tick.emit()

func set_frame_rate(frame_count: int) -> void:
	if frame_count > 0:
		_frame_rate = frame_count
				
func set_frame_rate_with_float(frame_count: float) -> void:
	if frame_count > 0:
		_frame_rate = frame_count
		
func set_time_between_frames(time_between_frame: float) -> void:
	if time_between_frame > 0.0:
		_frame_rate = int(1.0 / time_between_frame)
		
func set_frame_rate_tick_enabled(enabled: bool) -> void:
	_use_frame_rate_tick = enabled
