extends SceneTree
## RV05 native deterministic presentation fixtures, not live playtests.
const View=preload("res://app/game_view.gd")
const River=preload("res://games/river-shooter/model.gd")
const OUT="res://build/rv05-review/"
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
		push_error("RV05 unexpected render dimensions: "+name)
		return null
	if not is_equal_approx(float(view.fitted.scale),float(density)) or not view.fitted.rect.position.is_equal_approx(Vector2.ZERO):
		push_error("RV05 unexpected logical fit: "+name)
		return null
	var palette: Dictionary={}
	for y in range(64*density, dims.y, 4*density):
		for x in range(0,dims.x,4*density):
			palette[image.get_pixel(x,y).to_rgba32()]=true
	if palette.size()<12 or image.save_png(OUT+name+".png")!=OK:
		push_error("RV05 invalid capture: "+name)
		return null
	print("RV05 capture ",name," ",dims.x,"x",dims.y," colors=",palette.size())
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
	print("RV05 density ",density," bridge outside=",outside," inside=",inside)
	return outside==0 and inside>0

func different(a: Image,b: Image,label: String) -> bool:
	if a==null or b==null or a.get_data()==b.get_data():
		push_error("RV05 expected visible change: "+label)
		return false
	return true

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
		var m: RefCounted=view.model
		var fx: Node=view.river_presentation
		m.create(view.host.session.rng,"normal")
		m.objects.clear()
		m.immune=0.0
		m.elapsed=0.0
		m.vx=-60.0
		var suffix: String="-%dx"%density
		var previous: Image=await snap(view,"bank-left"+suffix,density)
		m.vx=60.0
		m.elapsed=0.1
		var current: Image=await snap(view,"bank-right"+suffix,density)
		if not different(previous,current,"bank"):
			quit(1)
			return
		m.vx=0.0
		var z: float=160.0
		var lane: Vector2=m.corridor(z)
		m.objects.append({"id":1,"kind":"helicopter","x":lane.x-sin(-z/42.0)*14.0,"z":z,"side":1.0})
		previous=null
		for i in range(3):
			m.elapsed=float(i)/12.0+0.01
			current=await snap(view,"rotor-%d"%i+suffix,density)
			if current==null or (previous!=null and not different(previous,current,"rotor")):
				quit(1)
				return
			previous=current
		m.objects.clear()
		m.objects.append({"id":1,"kind":"boat","x":lane.x,"z":z,"side":1.0})
		m.elapsed=0.0
		previous=await snap(view,"wake-0"+suffix,density)
		m.elapsed=0.15
		current=await snap(view,"wake-1"+suffix,density)
		if not different(previous,current,"wake"):
			quit(1)
			return
		m.objects.clear()
		m.elapsed=0.0
		fx.fx.clear()
		m.shots.append({"pos":Vector2(m.x,River.Y-12.0)})
		fx.on_event("shot",Vector2(m.x,m.distance+12.0))
		previous=await snap(view,"shot-early"+suffix,density)
		fx.advance(0.11,m)
		m.shots.clear()
		current=await snap(view,"shot-expired"+suffix,density)
		if not different(previous,current,"shot") or not fx.fx.is_empty():
			quit(1)
			return
		fx.on_event("impact",Vector2(lane.x,z))
		previous=null
		for i in range(4):
			if i>0:
				fx.advance(0.075,m)
			current=await snap(view,"impact-%d"%i+suffix,density)
			if current==null or (previous!=null and not different(previous,current,"impact")):
				quit(1)
				return
			previous=current
		fx.advance(0.08,m)
		if not fx.fx.is_empty():
			quit(1)
			return
		m.distance=m.geometry.bridge_z-190.0
		m.x=m.geometry.bridge_center
		m.bridge_destroyed=true
		m.bridge_effect=0.0
		var opened: Image=await snap(view,"bridge-open"+suffix,density)
		fx.on_event("bridge",m.bridge_center())
		var early: Image=await snap(view,"bridge-early"+suffix,density)
		fx.advance(0.30,m)
		var late: Image=await snap(view,"bridge-late"+suffix,density)
		if opened==null or early==null or late==null or not bridge_pair(opened,early,m,density) or not bridge_pair(opened,late,m,density) or not different(early,late,"bridge"):
			quit(1)
			return
		fx.fx.clear()
		m.create(view.host.session.rng,"normal")
		m.immune=0.0
		var station: Dictionary=m.objects[0]
		if station.kind!="fuel":
			quit(1)
			return
		m.distance=float(station.z)-10.0
		m.x=float(station.x)
		m.energy=45.0
		fx.fuel_flash=0.0
		previous=await snap(view,"fuel-start"+suffix,density)
		fx.on_event("fuel",Vector2(m.x,m.distance))
		m.elapsed=0.15
		current=await snap(view,"fuel-active"+suffix,density)
		if not different(previous,current,"fuel"):
			quit(1)
			return
		fx.fuel_flash=0.0
		m.objects.clear()
		fx.on_event("death",Vector2(m.x,64.0+River.Y))
		previous=await snap(view,"death-early"+suffix,density)
		fx.advance(0.28,m)
		current=await snap(view,"death-late"+suffix,density)
		if not different(previous,current,"death"):
			quit(1)
			return
		fx.on_event("checkpoint",Vector2(m.x,m.distance))
		previous=await snap(view,"checkpoint-early"+suffix,density)
		fx.advance(0.30,m)
		current=await snap(view,"checkpoint-late"+suffix,density)
		if not different(previous,current,"checkpoint"):
			quit(1)
			return
		fx.fx.clear()
		fx.reduced=true
		view.river_reduced=true
		m.vx=60.0
		fx.on_event("impact",Vector2(lane.x,m.distance+150.0))
		previous=await snap(view,"reduced-early"+suffix,density)
		fx.advance(0.10,m)
		m.elapsed=0.35
		current=await snap(view,"reduced-late"+suffix,density)
		if previous==null or current==null or previous.get_data()!=current.get_data():
			push_error("RV05 reduced motion should remain static")
			quit(1)
			return
		root.remove_child(view)
		view.queue_free()
		await process_frame
	print("RV05 density fixtures: 48/48")
	quit(0)
