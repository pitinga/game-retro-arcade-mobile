extends SceneTree
## RV04 native deterministic presentation fixtures, not live playtests.
const View=preload("res://app/game_view.gd")
const River=preload("res://games/river-shooter/model.gd")
const OUT="res://build/rv04-review/"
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
		push_error("RV04 unexpected render dimensions: "+name)
		return null
	if not is_equal_approx(float(view.fitted.scale),float(density)) or not view.fitted.rect.position.is_equal_approx(Vector2.ZERO):
		push_error("RV04 unexpected logical fit: "+name)
		return null
	var palette: Dictionary={}
	for y in range(64*density, dims.y, 4*density):
		for x in range(0,dims.x,4*density):
			palette[image.get_pixel(x,y).to_rgba32()]=true
	if palette.size()<12 or image.save_png(OUT+name+".png")!=OK:
		push_error("RV04 invalid capture: "+name)
		return null
	print("RV04 capture ",name," ",dims.x,"x",dims.y," colors=",palette.size())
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
	print("RV04 density ",density," bridge outside=",outside," inside=",inside)
	return outside==0 and inside>0

func routes_visible(img: Image,m: RefCounted,density: int) -> bool:
	var samples: int=0
	var failures: int=0
	for sy in range(80,480,8):
		var z: float=m.distance+River.Y-(float(sy)-64.0)
		if absf(z-m.geometry.bridge_z)<16.0:
			continue
		for lane: Vector2 in m.geometry.flight_at(z,12.0):
			for x in range(ceili(lane.x),floori(lane.y),8):
				var pixel: Color=img.get_pixel(x*density,sy*density)
				samples+=1
				if not (pixel.b>pixel.g and pixel.g>pixel.r):
					failures+=1
	print("RV04 visible route samples=",samples," failures=",failures)
	return samples>100 and failures==0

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
		view.river_reduced=true
		var m: RefCounted=view.model
		m.create(view.host.session.rng,"normal")
		m.objects.clear()
		m.immune=0.0
		m.elapsed=0.0
		m.vx=0.0
		var suffix: String="-%dx"%density
		for variant: String in ["open","scroll-before-wrap","scroll-after-wrap","approach"]:
			m.distance=0.0 if variant=="open" else (511.0 if variant=="scroll-before-wrap" else (513.0 if variant=="scroll-after-wrap" else m.geometry.bridge_z-310.0))
			m.x=m.corridor(m.distance).x
			var frame: Image=await snap(view,variant+suffix,density)
			if frame==null or not routes_visible(frame,m,density):
				quit(1)
				return
			if variant=="open":
				var frozen: Image=await snap(view,"static-repeat"+suffix,density)
				if frozen==null or frame.get_data()!=frozen.get_data():
					push_error("RV04 static repeat differs")
					quit(1)
					return
		m.distance=m.geometry.bridge_z-190.0
		m.x=m.geometry.bridge_center
		m.bridge_destroyed=false
		m.bridge_effect=0.0
		var intact: Image=await snap(view,"bridge-intact"+suffix,density)
		m.bridge_destroyed=true
		var opened: Image=await snap(view,"bridge-open"+suffix,density)
		if intact==null or opened==null or not bridge_pair(intact,opened,m,density) or not routes_visible(opened,m,density):
			quit(1)
			return
		m.sector=3
		m.generate_sector(view.host.session.rng,180.0)
		m.objects.clear()
		m.immune=0.0
		for variant: String in ["fork-approach","fork-interior","fork-exit"]:
			m.distance=m.geometry.fork_z-300.0 if variant=="fork-approach" else (m.geometry.fork_z-120.0 if variant=="fork-interior" else m.geometry.fork_z+50.0)
			var lanes: Array[Vector2]=m.geometry.flight_at(m.distance,River.R)
			m.x=(lanes[0].x+lanes[0].y)/2.0
			var frame: Image=await snap(view,variant+suffix,density)
			if frame==null or not routes_visible(frame,m,density):
				quit(1)
				return
		root.remove_child(view)
		view.queue_free()
		await process_frame
	print("RV04 density fixtures: 20/20")
	quit(0)
