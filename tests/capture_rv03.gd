extends SceneTree
## RV03 native deterministic presentation fixtures, not live playtests.
const View=preload("res://app/game_view.gd")
const River=preload("res://games/river-shooter/model.gd")
const OUT="res://build/rv03-review/"
const LOGICAL=Vector2i(360,640)

func _initialize() -> void:
	call_deferred("run")

func snap(view: Control, name: String, density: int) -> Image:
	view._sync_river_hud()
	view.queue_redraw()
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	var image: Image=root.get_texture().get_image()
	var dims: Vector2i=LOGICAL*density
	if image==null or image.is_empty() or image.get_size()!=dims:
		push_error("RV03 unexpected render dimensions: "+name)
		return null
	if not is_equal_approx(float(view.fitted.scale),float(density)) or not view.fitted.rect.position.is_equal_approx(Vector2.ZERO):
		push_error("RV03 unexpected logical fit: "+name)
		return null
	var palette: Dictionary={}
	for y in range(64*density, dims.y, 4*density):
		for x in range(0,dims.x,4*density):
			palette[image.get_pixel(x,y).to_rgba32()]=true
	if palette.size()<12 or image.save_png(OUT+name+".png")!=OK:
		push_error("RV03 invalid capture: "+name)
		return null
	print("RV03 capture ",name," ",dims.x,"x",dims.y," colors=",palette.size())
	return image


func bridge_pair(intact: Image, opened: Image, model: RefCounted, density: int) -> bool:
	var span: Rect2=model.geometry.bridge_span()
	var region:=Rect2(Vector2(span.position.x,64.0+model.screen_y(span.end.y))*density,span.size*density)
	var margin: int=2*density
	var outside: int=0
	var inside: int=0
	for y in range(intact.get_height()):
		for x in range(intact.get_width()):
			if intact.get_pixel(x,y)==opened.get_pixel(x,y):
				continue
			if x<floori(region.position.x)-margin or x>=ceili(region.end.x)+margin or y<floori(region.position.y)-margin or y>=ceili(region.end.y)+margin:
				outside+=1
			elif x>ceili(region.position.x)+margin and x<floori(region.end.x)-margin:
				inside+=1
	print("RV03 density ",density," bridge outside=",outside," inside=",inside)
	return outside==0 and inside>0

func run() -> void:
	if DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT))!=OK:
		quit(1)
		return
	root.content_scale_mode=Window.CONTENT_SCALE_MODE_DISABLED
	for density: int in [1,3]:
		root.size=LOGICAL*density
		await process_frame
		await process_frame
		var view:=View.new()
		view.configure("G01","normal","pt",{"music":false,"effects":false},42)
		root.add_child(view)
		view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		await process_frame
		view._resume()
		view.host.set_process(false)
		view.set_process(false)
		view.river_presentation.fx.clear()
		var m: RefCounted=view.model
		m.create(view.host.session.rng,"normal")
		m.distance=0.0
		m.immune=0.0
		m.elapsed=0.0
		m.x=m.corridor(0.0).x
		m.objects.clear()
		var suffix: String="-%dx"%density
		for variant: String in ["plane-neutral","plane-left","plane-right","plane-reduced"]:
			m.vx=-60.0 if variant=="plane-left" else (60.0 if variant in ["plane-right","plane-reduced"] else 0.0)
			view.river_reduced=variant=="plane-reduced"
			if await snap(view,variant+suffix,density)==null:
				quit(1)
				return
		view.river_reduced=false
		m.vx=0.0
		var z: float=160.0
		var lane: Vector2=m.corridor(z)
		for variant: String in ["boat","heli0","heli1","heli2","jet-right","jet-left"]:
			m.objects.clear()
			var kind: String="helicopter" if variant.begins_with("heli") else ("jet" if variant.begins_with("jet") else "boat")
			var side: float=-1.0 if variant=="jet-left" else 1.0
			var ox: float=lane.x
			if kind=="helicopter":
				ox-=sin(-z/42.0)*14.0
			m.elapsed=(float(variant.right(1).to_int())+0.25)/12.0 if kind=="helicopter" else 0.0
			m.objects.append({"id":1,"kind":kind,"x":ox,"z":z,"side":side})
			if await snap(view,variant+suffix,density)==null:
				quit(1)
				return
		# Real generated FUEL and bridge geometry; no fabricated model footprint.
		m.create(view.host.session.rng,"normal")
		m.immune=0.0
		m.vx=0.0
		m.elapsed=0.0
		var station: Dictionary=m.objects[0]
		if station.kind!="fuel":
			push_error("RV03 expected initial FUEL")
			quit(1)
			return
		m.distance=float(station.z)-100.0
		m.x=float(station.x)
		m.energy=45.0
		view.river_presentation.fuel_flash=0.0
		if await snap(view,"fuel-approach"+suffix,density)==null:
			quit(1)
			return
		m.distance=float(station.z)-10.0
		view.river_presentation.fuel_flash=0.2
		if await snap(view,"fuel-refill"+suffix,density)==null:
			quit(1)
			return
		view.river_presentation.fuel_flash=0.0
		m.distance=m.geometry.bridge_z-190.0
		m.x=m.geometry.bridge_center
		m.bridge_destroyed=false
		m.bridge_effect=0.0
		var intact: Image=await snap(view,"bridge-intact"+suffix,density)
		m.bridge_destroyed=true
		var opened: Image=await snap(view,"bridge-open"+suffix,density)
		if intact==null or opened==null or not bridge_pair(intact,opened,m,density):
			push_error("RV03 bridge pair regression")
			quit(1)
			return
		root.remove_child(view)
		view.queue_free()
		await process_frame
	print("RV03 density fixtures: 28/28")
	quit(0)
