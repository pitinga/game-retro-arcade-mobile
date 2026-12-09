extends SceneTree
## RV02: exact-density, deterministic native Godot review fixtures.
const View=preload("res://app/game_view.gd")
const OUT="res://build/rv02-review/"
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
		push_error("RV02 unexpected render dimensions: "+name)
		return null
	if not is_equal_approx(float(view.fitted.scale),float(density)) or not view.fitted.rect.position.is_equal_approx(Vector2.ZERO):
		push_error("RV02 unexpected logical fit: "+name)
		return null
	var palette: Dictionary={}
	for y in range(64*density, dims.y, 4*density):
		for x in range(0,dims.x,4*density):
			palette[image.get_pixel(x,y).to_rgba32()]=true
	if palette.size()<12 or image.save_png(OUT+name+".png")!=OK:
		push_error("RV02 invalid capture: "+name)
		return null
	print("RV02 capture ",name," ",dims.x,"x",dims.y," colors=",palette.size())
	return image

func bridge_pair(intact: Image, opened: Image, model: RefCounted, density: int) -> bool:
	var span: Rect2=model.geometry.bridge_span()
	var region:=Rect2(Vector2(span.position.x,64.0+model.screen_y(span.end.y))*density,span.size*density)
	var margin: int=2*density
	var outside: int=0
	var inside: int=0
	for y in range(maxi(0,floori(region.position.y)-18*density),mini(intact.get_height(),ceili(region.end.y)+18*density)):
		for x in range(intact.get_width()):
			if intact.get_pixel(x,y)==opened.get_pixel(x,y):
				continue
			if x<floori(region.position.x)-margin or x>=ceili(region.end.x)+margin or y<floori(region.position.y)-margin or y>=ceili(region.end.y)+margin:
				outside+=1
			elif x>ceili(region.position.x)+margin and x<floori(region.end.x)-margin:
				inside+=1
	print("RV02 density ",density," bridge outside=",outside," inside=",inside)
	return outside==0 and inside>0

func run() -> void:
	if DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(OUT))!=OK:
		quit(1)
		return
	# Disable the root window stretch for this test only: View fits directly in
	# physical pixels, so a 3x fixture is rendered at 3x rather than resized.
	root.content_scale_mode=Window.CONTENT_SCALE_MODE_DISABLED
	for density: int in [1,2,3]:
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
		var suffix: String="-%dx"%density
		if await snap(view,"V04-open"+suffix,density)==null:
			quit(1)
			return
		var station: Dictionary=m.objects[0]
		if station.kind!="fuel":
			push_error("RV02 fixture expected FUEL as first object")
			quit(1)
			return
		m.distance=float(station.z)-30.0
		m.x=float(station.x)
		m.energy=45.0
		view.river_presentation.fuel_flash=0.20
		if await snap(view,"V06-fuel"+suffix,density)==null:
			quit(1)
			return
		view.river_presentation.fuel_flash=0.0
		m.distance=m.geometry.bridge_z-190.0
		m.x=m.geometry.bridge_center
		m.bridge_destroyed=false
		m.bridge_effect=0.0
		var intact: Image=await snap(view,"V07-bridge-intact"+suffix,density)
		m.bridge_destroyed=true
		var opened: Image=await snap(view,"V08-bridge-open"+suffix,density)
		if intact==null or opened==null or not bridge_pair(intact,opened,m,density):
			push_error("RV02 paired bridge regression at density "+str(density))
			quit(1)
			return
		root.remove_child(view)
		view.queue_free()
		await process_frame
	print("RV02 density fixtures: 12/12")
	quit(0)
