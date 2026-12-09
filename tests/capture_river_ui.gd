extends SceneTree
const Session=preload("res://core/session.gd")
var app: Control
func _initialize() -> void:
	call_deferred("run")
func snap(name: String) -> bool:
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	var image:=root.get_texture().get_image()
	return image!=null and not image.is_empty() and image.save_png("res://build/screenshots/"+name+".png")==OK
func run() -> void:
	app=(load("res://app/main.tscn") as PackedScene).instantiate()
	app.storage.path="user://r5-capture-"+str(Time.get_ticks_usec())+".json"
	root.add_child(app)
	await process_frame
	var path: String=app.storage.path
	for dims: Vector2i in [Vector2i(360,640),Vector2i(360,800),Vector2i(411,890)]:
		root.size=dims
		await process_frame
		var lang: String="en" if dims.x==411 else "pt"
		app.storage.prefs.language=lang
		app.storage.prefs.music=false
		app.storage.prefs.effects=false
		app.storage.records={"G01:normal:1":1200}
		app.level="normal"
		var tag:= "G01-"+str(dims.x)+"x"+str(dims.y)+"-"+lang
		var alternate: String="pt" if lang=="en" else "en"
		app.storage.prefs.language=alternate
		app._catalog()
		app.find_child("RiverCard",true,false).pressed.emit()
		if not await snap("G01-"+str(dims.x)+"x"+str(dims.y)+"-"+alternate+"-tutorial"):
			quit(1)
			return
		app.storage.prefs.language=lang
		app._catalog()
		app.find_child("RiverCard",true,false).pressed.emit()
		await process_frame
		var view: Control=app.active_game
		view.host.set_process(false)
		if not await snap(tag+"-tutorial"):
			quit(1)
			return
		view._resume()
		if not await snap(tag+"-arcade-start"):
			quit(1)
			return
		view.pause_game()
		view._confirm_exit()
		if not await snap(tag+"-confirm-exit"):
			quit(1)
			return
		view.back()
		view._confirm_restart()
		if not await snap(tag+"-confirm-restart"):
			quit(1)
			return
		view.back()
		view._resume()
		# Terminal state goes through actual SessionHost and storage; injected score/fuel is a fixture.
		view.model.score=650
		view.model.lives=1
		view.model.energy=0.0
		view.host.advance_game(1.0/60.0)
		if view.host.session.state!=Session.State.RESULT or view.river_result_new or not await snap(tag+"-fixture-game-over"):
			quit(1)
			return
		app._start_game("G01")
		await process_frame
		view=app.active_game
		view.host.set_process(false)
		view._resume()
		view.model.score=1750
		view.model.lives=1
		view.model.energy=0.0
		view.host.advance_game(1.0/60.0)
		if not view.river_result_new or not await snap(tag+"-fixture-new-best"):
			quit(1)
			return
		app._catalog()
		await process_frame
	app.queue_free()
	await process_frame
	for suffix: String in ["",".bak",".tmp",".bak.tmp"]:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(path+suffix))
	print("R5/RV06-A 21 actual UI captures completed (injected records and terminal fixtures explicitly labeled)")
	quit(0)
