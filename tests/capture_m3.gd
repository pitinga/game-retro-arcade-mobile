extends SceneTree
class ProfileView extends "res://app/game_view.gd":
	var measure_draw: bool=false
	var draw_samples:=PackedFloat64Array()
	func _draw() -> void:
		var started:=Time.get_ticks_usec()
		super._draw()
		if measure_draw:
			draw_samples.append(float(Time.get_ticks_usec()-started)/1000.0)

func _initialize() -> void:
	call_deferred("run")
func snap(name: String) -> bool:
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	var image:=root.get_texture().get_image()
	if image==null or image.is_empty():
		return false
	var palette: Dictionary={}
	for y in range(0,image.get_height(),4):
		for x in range(0,image.get_width(),4):
			palette[image.get_pixel(x,y).to_rgba32()]=true
			if palette.size()>=12:
				return image.save_png("res://build/screenshots/"+name+".png")==OK
	return false
func run() -> void:
	for id: String in ["G01","G02"]:
		for dims: Vector2i in ([Vector2i(360,640),Vector2i(360,800)] if id in ["G01","G02"] else [Vector2i(640,360),Vector2i(800,360)]):
			root.size=dims
			var view:=ProfileView.new()
			view.configure(id,"normal","pt",{},42)
			root.add_child(view)
			view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
			await process_frame
			view._resume()
			view.host.set_process(false)
			for tick in range(360):
				var input: Dictionary={}
				if id=="G01":
					input={"fire":true,"up":true}
				elif id=="G02":
					input={"up":true}
				elif id=="G03" and tick==60:
					input={"pressed":{"fire":Vector2.ZERO}}
				elif id=="G09":
					input={"fire":true,"up":true,"right":tick<50}
				elif id=="G10" and tick in [60,120]:
					input={"pressed":{"aim":Vector2(170+tick,160)}}
				view.host.session.set_input(input)
				view.host.session.advance(1.0/60.0)
			if id=="G01":
				view._sync_river_hud()
			view.queue_redraw()
			var tag:=id+"-"+str(dims.x)+"x"+str(dims.y)
			if not await snap(tag+"-game"):
				push_error("capture "+tag)
				quit(1)
				return
			view.pause_game()
			if not await snap(tag+"-pause"):
				quit(1)
				return
			if id=="G01" and dims==Vector2i(360,640):
				view._resume()
				view.river_presentation.fx.clear()
				var m: RefCounted=view.model
				m.create(view.host.session.rng,"normal")
				m.distance=0.0
				m.immune=0.0
				if id=="G01":
					view._sync_river_hud()
				view.queue_redraw()
				if not await snap("G01-360x640-fixture-open"):
					quit(1)
					return
				var station: Dictionary=m.objects[0]
				m.distance=float(station.z)-30.0
				m.x=float(station.x)
				m.energy=45.0
				view.river_presentation.fuel_flash=0.20
				if id=="G01":
					view._sync_river_hud()
				view.queue_redraw()
				if not await snap("G01-360x640-fixture-fuel"):
					quit(1)
					return
				view.river_presentation.fuel_flash=0.0
				m.distance=m.geometry.bridge_z-190.0
				m.x=m.geometry.bridge_center
				m.bridge_destroyed=false
				if id=="G01":
					view._sync_river_hud()
				view.queue_redraw()
				if not await snap("G01-360x640-fixture-bridge-intact"):
					quit(1)
					return
				m.bridge_destroyed=true
				m.bridge_effect=0.0
				if id=="G01":
					view._sync_river_hud()
				view.queue_redraw()
				if not await snap("G01-360x640-fixture-bridge-open"):
					quit(1)
					return
				var intact:=Image.load_from_file("res://build/screenshots/G01-360x640-fixture-bridge-intact.png")
				var opened:=Image.load_from_file("res://build/screenshots/G01-360x640-fixture-bridge-open.png")
				var fit: Dictionary=view.fitted
				var offset: Vector2=fit.rect.position
				var scale: float=fit.scale
				var a: Vector2i=Vector2i((offset+Vector2(60,318)*scale).round())
				var b: Vector2i=Vector2i((offset+Vector2(300,318)*scale).round())
				var middle: Vector2i=Vector2i((offset+Vector2(180,318)*scale).round())
				if intact==null or opened==null or intact.get_pixelv(a)!=opened.get_pixelv(a) or intact.get_pixelv(b)!=opened.get_pixelv(b) or intact.get_pixelv(middle)==opened.get_pixelv(middle):
					push_error("R4 paired bridge pixels: land road must be unchanged and span removed")
					quit(1)
					return
				print("R4 paired bridge pixel check passed")
				# RV02: compare every pixel in the bridge row band outside the span.
				# Allow a two-pixel raster boundary tolerance, not changed land roads.
				var span: Rect2=m.geometry.bridge_span()
				var span_screen:=Rect2(offset+Vector2(span.position.x,64.0+m.screen_y(span.end.y))*scale,span.size*scale)
				var band_y0: int=maxi(0,floori(span_screen.position.y)+2)
				var band_y1: int=mini(intact.get_height(),ceili(span_screen.end.y)-2)
				var outside_changes: int=0
				var inside_changes: int=0
				for py in range(band_y0,band_y1):
					for px in range(intact.get_width()):
						if intact.get_pixel(px,py)==opened.get_pixel(px,py):
							continue
						if px<floori(span_screen.position.x)-2 or px>=ceili(span_screen.end.x)+2:
							outside_changes+=1
						elif px>ceili(span_screen.position.x)+2 and px<floori(span_screen.end.x)-2:
							inside_changes+=1
				if outside_changes!=0 or inside_changes==0:
					push_error("RV02 bridge pair outside=%d inside=%d"%[outside_changes,inside_changes])
					quit(1)
					return
				print("RV02 bridge band invariant: outside=",outside_changes," inside=",inside_changes)

				m.sector=8
				m.generate_sector(view.host.session.rng,180.0)
				m.distance=m.geometry.fork_z-180.0
				m.x=m.corridor(m.distance).x-75.0
				m.energy=20.0
				m.immune=0.0
				if id=="G01":
					view._sync_river_hud()
				view.queue_redraw()
				if not await snap("G01-360x640-fixture-island-low"):
					quit(1)
					return
				view.set_process(false)
				if "--rv07-uncapped" in OS.get_cmdline_user_args():
					Engine.max_fps=0
					OS.low_processor_usage_mode=false
					DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
				print("RV07 settings max_fps=",Engine.max_fps," vsync=",DisplayServer.window_get_vsync_mode()," low_processor=",OS.low_processor_usage_mode)
				var hud_started:=Time.get_ticks_usec()
				for repetition in range(20000):
					view._sync_river_hud()
				print("RV07 HUD 20000 unchanged calls ms=",float(Time.get_ticks_usec()-hud_started)/1000.0)
				# Desktop software-render telemetry, not a device FPS claim.
				# Same frozen seed/scene; warm up, then sample three batches.
				for warmup in range(30):
					view._sync_river_hud()
					view.queue_redraw()
					await RenderingServer.frame_post_draw
				for batch in range(3):
					view.draw_samples.clear()
					view.measure_draw=true
					var samples:=PackedFloat64Array()
					var peak_calls: float=0.0
					var peak_static: float=0.0
					var peak_video: float=0.0
					for frame in range(120):
						var started:=Time.get_ticks_usec()
						view._sync_river_hud()
						view.queue_redraw()
						await RenderingServer.frame_post_draw
						samples.append(float(Time.get_ticks_usec()-started)/1000.0)
						peak_calls=maxf(peak_calls,Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME))
						peak_static=maxf(peak_static,Performance.get_monitor(Performance.MEMORY_STATIC))
						peak_video=maxf(peak_video,Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED))
					view.measure_draw=false
					view.draw_samples.sort()
					if view.draw_samples.size()!=120:
						push_error("RV07 expected 120 actual draw callbacks, got "+str(view.draw_samples.size()))
						quit(1)
						return
					var cpu_mean: float=0.0
					for sample: float in view.draw_samples:
						cpu_mean+=sample/120.0
					print("RV07 CPU draw batch=%d mean_ms=%.3f p95_ms=%.3f p99_ms=%.3f"%[batch+1,cpu_mean,view.draw_samples[113],view.draw_samples[118]])
					samples.sort()
					var mean: float=0.0
					for sample: float in samples:
						mean+=sample/float(samples.size())
					print("RV07 XVFB batch=%d samples=%d mean_ms=%.3f p95_ms=%.3f p99_ms=%.3f max_ms=%.3f peak_calls=%.0f static_bytes=%.0f video_bytes=%.0f"%[batch+1,samples.size(),mean,samples[113],samples[118],samples[119],peak_calls,peak_static,peak_video])
				root.size=Vector2i(411,890)
				await process_frame
				for item: Dictionary in m.objects:
					if item.kind=="jet":
						m.distance=float(item.z)-180.0
						break
				m.x=m.corridor(m.distance).x
				m.energy=60.0
				if id=="G01":
					view._sync_river_hud()
				view.queue_redraw()
				if not await snap("G01-411x890-fixture-advanced"):
					quit(1)
					return
			root.remove_child(view)
			view.queue_free()
			await process_frame
	quit(0)
