extends SceneTree
## Native RV06-B UI fixtures at every requested phone size and both languages.
const Session=preload("res://core/session.gd")
const OUT="res://build/rv06b-review/"
var app: Control
var count: int=0
var expected_size: Vector2i
func _initialize() -> void:
	call_deferred("run")

func inside(outer: Rect2,inner: Rect2) -> bool:
	return outer.grow(1.0).encloses(inner)

func validate_ui(view: Control) -> bool:
	var fit: Rect2=view.fitted.rect
	var scale: float=view.fitted.scale
	if not inside(Rect2(Vector2.ZERO,Vector2(expected_size)),fit) or scale<=0.0:
		return false
	if view.find_child("RiverFuelWarning",true,false)!=null:
		push_error("Low fuel warning must remain within HUD")
		return false
	if is_instance_valid(view.overlay):
		if not inside(fit,view.overlay.get_global_rect()) or not view.overlay.is_ancestor_of(root.gui_get_focus_owner()):
			push_error("Overlay bounds/focus: rect=%s fit=%s focus=%s" % [view.overlay.get_global_rect(),fit,root.gui_get_focus_owner()])
			return false
		var art: TextureRect=view.overlay.find_child("RiverMenuArt",true,false) as TextureRect
		if view.overlay_kind in ["intro","result"] and (art==null or art.texture==null or not inside(fit,art.get_global_rect())):
			return false
		if view.overlay_kind=="intro" and (art.accessibility_name.is_empty() or view.overlay.find_children("*","Label",true,false).size()!=1):
			push_error("Tutorial must use visual instructions with an accessible description")
			return false
		if view.overlay_kind=="result":
			var heading: Label=view.overlay.find_child("RiverMenuHeading",true,false) as Label
			var score: Label=view.overlay.find_child("RiverResultScore",true,false) as Label
			if heading==null or score==null or art.get_global_rect().end.y>heading.get_global_rect().position.y+1.0 or score.get_theme_font_size("font_size")<36:
				return false
		var actions: Array[Node]=view.overlay.find_children("Action*","Button",true,false)
		if actions.size()<2 or view.pause_button.visible:
			return false
		for i in range(actions.size()):
			var button: Button=actions[i] as Button
			if button.custom_minimum_size.y<52.0 or button.accessibility_name.is_empty() or button.icon==null or not inside(fit,button.get_global_rect()):
				return false
			if button.get_node_or_null(button.focus_next)!=actions[(i+1)%actions.size()]:
				return false
		for item: Node in view.overlay.find_children("*","Label",true,false):
			var label: Label=item as Label
			if not inside(fit,label.get_global_rect()) or label.get_combined_minimum_size().y>label.size.y+1.0:
				push_error("Label bounds: %s rect=%s minimum=%s fit=%s" % [label.text,label.get_global_rect(),label.get_combined_minimum_size(),fit])
				return false
	else:
		var top:=Rect2(fit.position,Vector2(fit.size.x,64.0*scale))
		if not view.pause_button.visible or view.pause_button.size.y<48.0*scale-0.1 or not inside(top,view.pause_button.get_global_rect()):
			return false
		var low: bool=view.model.energy<=25.0
		var status: Label=view.river_hud[3]
		if low and (not status.visible or not status.text.begins_with("!") or status.accessibility_name.is_empty()):
			return false
		for item: Label in view.river_hud:
			if item.visible and (not inside(top,item.get_global_rect()) or item.mouse_filter!=Control.MOUSE_FILTER_IGNORE or item.accessibility_name.is_empty()):
				return false
	return true

func snap(tag: String,view: Control) -> bool:
	view.set_process(false)
	view._sync_river_hud()
	view.queue_redraw()
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	if not validate_ui(view):
		push_error("RV06-B UI bounds/focus failed "+tag)
		return false
	var img: Image=root.get_texture().get_image()
	if img==null or img.is_empty() or img.get_size()!=expected_size or img.save_png(OUT+tag+".png")!=OK:
		push_error("RV06-B PNG failed "+tag)
		return false
	count+=1
	print("RV06-B capture ",tag)
	return true

func start() -> Control:
	app._start_game("G01")
	await process_frame
	await process_frame
	var view: Control=app.active_game
	view.host.set_process(false)
	view.set_process(false)
	# Reset the actual session RNG/model after the normal application start.
	view.host.session.rng.seed=42
	view.model.create(view.host.session.rng,"normal")
	view.river_presentation.fx.clear()
	view.river_presentation.fuel_flash=0.0
	return view

func terminal(view: Control,score: int) -> void:
	view._resume()
	view.set_process(false)
	view.model.energy=0.0
	view.model.lives=1
	view.model.score=score
	view.host.advance_game(1.0/60.0)

func run() -> void:
	if DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT))!=OK:
		quit(1)
		return
	root.content_scale_mode=Window.CONTENT_SCALE_MODE_DISABLED
	app=(load("res://app/main.tscn") as PackedScene).instantiate()
	app.storage.path="user://rv06b-capture-"+str(Time.get_ticks_usec())+".json"
	root.add_child(app)
	await process_frame
	var path: String=app.storage.path
	for dims: Vector2i in [Vector2i(360,640),Vector2i(360,800),Vector2i(411,890)]:
		expected_size=dims
		root.size=dims
		await process_frame
		for lang: String in ["pt","en"]:
			app.storage.prefs.language=lang
			app.storage.prefs.music=false
			app.storage.prefs.effects=false
			app.storage.prefs.reduced_motion=false
			app.storage.records={"G01:normal:1":1200}
			var tag: String=str(dims.x)+"x"+str(dims.y)+"-"+lang+"-"
			var view: Control=await start()
			if not await snap(tag+"tutorial",view):
				quit(1)
				return
			view._resume()
			view.set_process(false)
			view.model.score=123450
			view.model.immune=0.0
			for state: String in ["hud-normal","hud-low","hud-refuel","hud-low-refuel"]:
				view.model.energy=20.0 if state in ["hud-low","hud-low-refuel"] else (45.0 if state=="hud-refuel" else 100.0)
				view.river_presentation.fuel_flash=0.2 if state in ["hud-refuel","hud-low-refuel"] else 0.0
				if not await snap(tag+state,view):
					quit(1)
					return
			view.river_presentation.fuel_flash=0.0
			view.pause_game()
			if not await snap(tag+"pause",view):
				quit(1)
				return
			view._confirm_restart()
			if not await snap(tag+"confirm-restart",view):
				quit(1)
				return
			view.back()
			view._confirm_exit()
			if not await snap(tag+"confirm-exit",view):
				quit(1)
				return
			view.back()
			terminal(view,650)
			if view.host.session.state!=Session.State.RESULT or view.river_result_new or not await snap(tag+"game-over",view):
				quit(1)
				return
			view=await start()
			terminal(view,1750)
			if not view.river_result_new or not await snap(tag+"new-best",view):
				quit(1)
				return
			view=await start()
			app.storage.path="user://rv06b-missing-"+str(Time.get_ticks_usec())+"/record.json"
			terminal(view,2500)
			app.storage.path=path
			if view.river_result_new or view.best_score!=1750 or not await snap(tag+"save-error",view):
				quit(1)
				return
	app.queue_free()
	await process_frame
	for suffix: String in ["",".bak",".tmp",".bak.tmp"]:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(path+suffix))
	print("RV06-B native UI fixtures: ",count,"/66")
	quit(0 if count==66 else 1)
