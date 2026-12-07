extends Node
# Lifecycle/input adapter. Games supply non-overlapping touch areas in logical coords.
const Session = preload("res://core/session.gd")
const Router = preload("res://core/input_router.gd")
const Layout = preload("res://core/layout.gd")
var session := Session.new()
var router := Router.new()
var fitted: Dictionary = {"rect":Rect2(),"scale":0.0}
var touch_regions: Dictionary = {}
var excluded_touch:=Rect2()
signal paused
signal finished(result: Dictionary)

func configure(module: RefCounted, seed_value: int, difficulty: String) -> bool:
	return session.configure(module,seed_value,difficulty)
func _reset_model_input() -> void:
	if session.model!=null and session.model.has_method("reset_touch_controls"):
		session.model.call("reset_touch_controls")
func configure_layout(safe: Rect2, landscape: bool, regions: Dictionary) -> void:
	router.clear()
	_reset_model_input()
	fitted = Layout.fit(safe,landscape)
	touch_regions = regions.duplicate(true)
func start() -> bool:
	return session.start()
func pause_game() -> void:
	router.clear()
	_reset_model_input()
	if session.state == Session.State.RUNNING:
		session.pause()
		paused.emit()
func resume_game() -> bool:
	router.clear()
	_reset_model_input()
	return session.resume()
func advance_game(delta: float) -> void:
	if session.state != Session.State.RUNNING:
		return
	session.set_input(router.snapshot())
	if session.advance(delta) > 0:
		router.consume_edges()
	if session.state == Session.State.RESULT:
		router.clear()
		_reset_model_input()
		finished.emit(session.get_result())
func _process(delta: float) -> void:
	advance_game(delta)
func route_touch(pointer: int, point: Vector2, pressed: bool, canceled: bool = false) -> void:
	if not pressed or canceled:
		var canceled_river:=canceled and router.owns_action(pointer,"river")
		router.release(pointer,canceled)
		if canceled_river:
			_reset_model_input()
		return
	if session.state != Session.State.RUNNING:
		return
	var logical: Variant = Layout.logical_point(point,fitted)
	if logical == null or excluded_touch.has_point(logical):
		return
	for action: String in touch_regions:
		var area: Rect2 = touch_regions[action]
		if area.has_point(logical):
			router.press(pointer,action,logical)
			return
func route_drag(pointer: int, point: Vector2) -> void:
	if session.state != Session.State.RUNNING or fitted.scale <= 0.0:
		return
	var rect: Rect2 = fitted.rect
	# Captured drag stays owned even outside the original region; clamp to field.
	var local := (point-rect.position)/float(fitted.scale)
	var bounds := rect.size/float(fitted.scale)
	if router.owns_action(pointer,"river"):
		var area: Rect2=touch_regions["river"]
		router.drag(pointer,local.clamp(area.position,area.end))
	else:
		router.drag(pointer,local.clamp(Vector2.ZERO,bounds))
func _input(event: InputEvent) -> void:
	# Native touch already owns the G01 gesture; do not capture its emulated mouse.
	if touch_regions.has("river") and event is InputEventMouse and event.device == InputEvent.DEVICE_ID_EMULATION:
		return
	if event is InputEventScreenTouch:
		route_touch(event.index,event.position,event.pressed,event.canceled)
	elif event is InputEventScreenDrag:
		route_drag(event.index,event.position)
	elif not OS.has_feature("android") and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		route_touch(1000000,event.position,event.pressed)
	elif not OS.has_feature("android") and event is InputEventMouseMotion and (event.button_mask & MOUSE_BUTTON_MASK_LEFT)!=0:
		route_drag(1000000,event.position)
	elif event is InputEventKey and not event.echo:
		if event.keycode == KEY_ESCAPE and event.pressed:
			return # shell owns Back/escape to avoid double transitions
		var keys := {KEY_LEFT:"left",KEY_A:"left",KEY_RIGHT:"right",KEY_D:"right",KEY_UP:"up",KEY_W:"up",KEY_DOWN:"down",KEY_S:"down",KEY_SPACE:"fire",KEY_Z:"action",KEY_X:"secondary"}
		if keys.has(event.keycode) and session.state == Session.State.RUNNING:
			# keyboard keys own distinct pointers, allowing aliases to overlap
			var owner := -int(event.keycode)-1
			if event.pressed:
				router.press(owner,keys[event.keycode])
			else:
				router.release(owner)
func _notification(what: int) -> void:
	if what in [NOTIFICATION_APPLICATION_PAUSED,NOTIFICATION_APPLICATION_FOCUS_OUT]:
		pause_game()
func _exit_tree() -> void:
	router.clear()
	session.dispose()
