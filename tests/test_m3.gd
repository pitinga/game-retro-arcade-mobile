extends SceneTree
const River=preload("res://games/river-shooter/model.gd")
const Premium=preload("res://games/river-shooter/premium_render.gd")
const Presentation=preload("res://games/river-shooter/presentation.gd")
const RiverGeometry=preload("res://games/river-shooter/river_geometry.gd")
const Rally=preload("res://games/endurance-racing/model.gd")
const Session=preload("res://core/session.gd")
const Host=preload("res://core/session_host.gd")
const Layout=preload("res://core/layout.gd")
const View=preload("res://app/game_view.gd")
var failures: int=0
var rng:=RandomNumberGenerator.new()
func check(ok: bool,label: String) -> void:
	if not ok:
		failures+=1
		push_error(label)
func _initialize() -> void:
	call_deferred("run")
func replay(script: GDScript,fps: int) -> String:
	var s:=Session.new()
	s.configure(script.new(),42,"normal")
	s.start()
	for frame in range(fps*(180 if script==River else 10)):
		var segment:=int(float(frame)/fps/2.0)%3
		s.set_input({"up":true,"fire":true,"left":segment==0,"right":segment==1})
		s.advance(1.0/fps)
	var fields: Dictionary={}
	for prop: Dictionary in s.model.get_property_list():
		if int(prop.usage)&PROPERTY_USAGE_SCRIPT_VARIABLE:
			if script==River and prop.name=="geometry":
				fields[prop.name]=[s.model.geometry.centers,s.model.geometry.widths,s.model.geometry.bridge_z,s.model.geometry.fork_z]
			else:
				fields[prop.name]=s.model.get(prop.name)
	var h:=HashingContext.new()
	h.start(HashingContext.HASH_SHA256)
	h.update(var_to_bytes([s.tick,s.rng.state,fields,s.get_result()]))
	return h.finish().hex_encode()
func agent_lane(a: RefCounted) -> float:
	var nearest: Dictionary={}
	for car: Dictionary in a.rivals:
		if car.z>=-5 and (nearest.is_empty() or car.z<nearest.z):
			nearest=car
	if nearest.is_empty():
		return a.lateral
	var used: Dictionary={}
	for car: Dictionary in a.rivals:
		if car.get("group",-1)==nearest.get("group",-1):
			used[int(car.get("target",car.lane))]=true
	for lane in range(3):
		if not used.has(lane):
			return a.lanes[lane]
	return a.lateral
func river_touch_replay(fps: int) -> String:
	var s:=Session.new()
	var r:=River.new()
	s.configure(r,42,"normal")
	r.objects.clear()
	r.centers.fill(180.0)
	r.widths.fill(320.0)
	s.start()
	for frame in range(fps*4):
		# Change snapshots only at integral-second boundaries.
		var phase:=int(float(frame)/fps)
		var input: Dictionary={}
		if phase<3:
			var delta:=Vector2(30,-80) if phase==0 else Vector2(-20,80)
			input={"analog":{"river":{"id":7,"capture":1,"delta":delta}}}
		s.set_input(input)
		s.advance(1.0/fps)
	var hash:=HashingContext.new()
	hash.start(HashingContext.HASH_SHA256)
	hash.update(var_to_bytes([s.tick,r.x,r.distance,r.energy,r.speed_factor,r.shots]))
	return hash.finish().hex_encode()
func test_river_r2() -> void:
	check(River.H==576.0,"R2 full-height playfield")
	check(is_equal_approx(River.gesture_speed(0),1.0) and is_equal_approx(River.gesture_speed(7),1.0),"R2 dead zone")
	check(is_equal_approx(River.gesture_speed(-100),1.35) and is_equal_approx(River.gesture_speed(100),0.7),"R2 speed bounds")
	var h:=Host.new()
	var r:=River.new()
	h.configure(r,42,"normal")
	r.objects.clear()
	r.centers.fill(180.0)
	r.widths.fill(320.0)
	h.configure_layout(Rect2(0,0,360,640),false,{"river":Rect2(0,64,360,576)})
	h.excluded_touch=Rect2(296,8,56,48)
	h.start()
	h.route_touch(1,Vector2(320,25),true)
	check(h.router.snapshot().is_empty(),"R2 HUD cannot capture")
	h.route_touch(7,Vector2(180,500),true)
	var first: int=h.router.snapshot().analog.river.capture
	h.advance_game(1.0/60)
	check(r.shots.size()==1 and absf(r.x-180.0)<0.01,"R2 hold fires without teleport")
	h.route_touch(2,Vector2(10,200),true)
	h.route_drag(2,Vector2(340,120))
	check(h.router.snapshot().analog.river.id==7,"R2 secondary finger ignored")
	h.route_drag(7,Vector2(210,400))
	var before:=r.distance
	h.advance_game(1.0/60)
	check(r.x>180.0 and r.x<210.0 and r.speed_factor>1.0 and r.distance-before>River.BASE_H*0.30/60,"R2 diagonal steer and boost")
	h.route_drag(7,Vector2(150,600))
	for i in range(30):
		h.advance_game(1.0/60)
	check(r.x<180.0 and r.speed_factor<1.0,"R2 diagonal steer and brake")
	h.route_touch(7,Vector2(150,600),false)
	var cd:=r.fire_cd
	var release_x:=r.x
	h.advance_game(1.0/60)
	check(r.x==release_x and r.vx==0.0,"RR-001 no lateral drift after release")
	check(r.fire_cd<=cd and r.speed_factor<1.0 and not h.router.snapshot().has("river"),"R2 release stops spawning and retains brief brake")
	for i in range(90):
		h.advance_game(1.0/60)
	check(r.shots.is_empty() and is_equal_approx(r.speed_factor,1.0),"R2 released shots exit and speed returns")
	h.route_touch(7,Vector2(300,600),true)
	check(h.router.snapshot().analog.river.capture>first,"R2 new epoch even with reused pointer ID")
	var x:=r.x
	h.advance_game(1.0/60)
	check(absf(r.x-x)<1.0,"R2 new contact does not teleport")
	h.route_touch(7,Vector2(300,600),true,true)
	check(h.router.snapshot().is_empty() and r.speed_factor==1.0 and r.vx==0.0 and r.river_capture==-1,"RR-003 cancel neutralizes gesture")
	h.route_touch(7,Vector2(180,600),true)
	h.pause_game()
	var frozen:=r.distance
	h.advance_game(1.0)
	check(h.router.snapshot().is_empty() and r.distance==frozen,"R2 pause clears input and freezes")
	h.resume_game()
	h.advance_game(1.0/60)
	check(h.router.snapshot().is_empty() and r.speed_factor==1.0 and r.vx==0.0 and r.brake_release_remaining==0.0,"RR-003 resume neutral")
	# Reproduce old maximum-speed drift and target overshoot, not only a settled release.
	h.route_touch(9,Vector2(100,400),true)
	h.route_drag(9,Vector2(200,400))
	for i in range(5):
		h.advance_game(1.0/60)
	var fast_x:=r.x
	check(r.vx>0.0,"RR-001 fixture has lateral velocity")
	h.route_touch(9,Vector2(200,400),false)
	h.advance_game(1.0/60)
	check(r.x==fast_x and r.vx==0.0,"RR-001 release from motion stops exactly")
	h.route_touch(9,Vector2(100,400),true)
	h.route_drag(9,Vector2(103,400))
	for i in range(8):
		h.advance_game(1.0/60)
	check(absf(r.x-fast_x-3.0)<0.001,"RR-001 no overshoot of small target")
	h.route_touch(9,Vector2(103,400),false)
	check(is_equal_approx(River.gesture_speed_at(20,620),0.7),"RR-002 brake near lower edge")
	check(is_equal_approx(River.gesture_speed_at(-20,84),1.35),"RR-002 boost near upper edge")
	check(is_equal_approx(River.gesture_speed_at(7,620),1.0),"RR-002 edge dead zone")
	h.free()
	# Proof of duration advantage only; actual fuel overlap/destruction belongs to R3.
	var normal_time:=60.0/(River.BASE_H*0.30)
	var slow_time:=60.0/(River.BASE_H*0.30*River.gesture_speed(100))
	check(slow_time>normal_time,"R2 brake increases overlap opportunity")
	for dims: Vector2 in [Vector2(360,640),Vector2(360,800),Vector2(411,890)]:
		var safe:=Rect2(Vector2(0,10),dims-Vector2(0,20))
		var fit:=Layout.fit(safe,false)
		var p: Vector2=fit.rect.position+Vector2(180,600)*float(fit.scale)
		var logical: Variant=Layout.logical_point(p,fit)
		check(logical!=null and logical.distance_to(Vector2(180,600))<0.01,"R2 safe area input mapping")
	# RR-005 compare fixed competitive viewport against tall safe areas.
	var fit_tall:=Layout.fit(Rect2(0,0,360,800),false)
	check(fit_tall.rect==Rect2(0,80,360,640),"RR-005 tall layout is explicit letterbox, not stretched")
	check(Layout.logical_point(Vector2(180,20),fit_tall)==null,"RR-005 letterbox cannot capture")
	var replay_hash:=river_touch_replay(60)
	check(replay_hash==river_touch_replay(30) and replay_hash==river_touch_replay(120),"R2 touch fixed-step replay")
	print("R2 gesture cases executed; cumulative failures=",failures)
# Dispatch synthetic native Godot input through the actual viewport and live view.
func send_touch(id: int,point: Vector2,down: bool,cancel: bool=false) -> void:
	var ev:=InputEventScreenTouch.new()
	ev.index=id
	ev.position=point
	ev.pressed=down
	ev.canceled=cancel
	root.push_input(ev,true)
func send_drag(id: int,point: Vector2) -> void:
	var ev:=InputEventScreenDrag.new()
	ev.index=id
	ev.position=point
	root.push_input(ev,true)
func test_river_events() -> void:
	var view:=View.new()
	view.configure("G01","normal","pt",{},42)
	root.add_child(view)
	view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await process_frame
	view.host.set_process(false)
	view._resume()
	var h: Node=view.host
	var model: RefCounted=view.model
	model.objects.clear()
	model.centers.fill(180.0)
	model.widths.fill(320.0)
	var fit: Dictionary=view.fitted
	var origin: Vector2=fit.rect.position
	var scale: float=fit.scale
	var play:=origin+Vector2(180,500)*scale
	var pause_point:=origin+Vector2(320,30)*scale
	send_touch(1,pause_point,true)
	check(not h.router.snapshot().has("river"),"RR-004 HUD touch cannot steer/fire")
	send_touch(1,pause_point,false)
	# A touch over the pause control may generate GUI activation on some backends.
	if h.session.state==Session.State.PAUSED:
		view._resume()
	send_touch(7,play,true)
	h.advance_game(1.0/60)
	check(h.router.snapshot().has("river") and model.shots.size()==1,"RR-004 viewport native touch holds fire")
	send_touch(8,play+Vector2(10,0)*scale,true)
	send_drag(8,play+Vector2(30,-100)*scale)
	check(h.router.snapshot().analog.river.id==7,"RR-004 viewport secondary touch ignored")
	send_drag(7,play+Vector2(30,100)*scale)
	h.advance_game(1.0/60)
	check(model.speed_factor<1.0 and model.x>180.0,"RR-004 viewport drag")
	send_touch(7,play,false,true)
	check(not h.router.snapshot().has("river") and model.speed_factor==1.0 and model.vx==0.0,"RR-004 viewport cancel")
	send_touch(8,play,false)
	send_touch(9,play,true)
	send_drag(9,play+Vector2(40,-100)*scale)
	h.advance_game(1.0/60)
	h.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
	check(h.session.state==Session.State.PAUSED and h.router.snapshot().is_empty(),"RR-004 focus loss clears touch")
	check(not view.is_processing() and model.speed_factor==1.0 and model.vx==0.0,"RR-003/006 pause neutral and stops frame redraw")
	view._resume()
	check(view.is_processing() and model.brake_release_remaining==0.0,"RR-006 resume redraws")
	send_touch(9,play,false)
	# Exercise the actual GUI Button through mouse events, without a gameplay pointer.
	var motion:=InputEventMouseMotion.new()
	motion.position=pause_point
	motion.global_position=pause_point
	root.push_input(motion,true)
	for down: bool in [true,false]:
		var mouse:=InputEventMouseButton.new()
		mouse.button_index=MOUSE_BUTTON_LEFT
		mouse.position=pause_point
		mouse.global_position=pause_point
		mouse.pressed=down
		root.push_input(mouse,true)
	check(h.session.state==Session.State.PAUSED and h.router.snapshot().is_empty(),"RR-004 GUI pause button via viewport")
	view.queue_free()
	await process_frame

# R3.1 candidate: conservative lateral interval propagation at maximum scroll.
# This is a geometry-only witness, not a complete input/enemy/FUEL solver.
func river_geometry_route(g: RefCounted,side: int) -> bool:
	var reachable:=Vector2(g.outer_at(0.0).x,g.outer_at(0.0).x)
	var previous_z: float=0.0
	var z: float=0.0
	var max_scroll: float=River.BASE_H*0.52*1.35*1.10
	# Use less than full steering speed and extra lateral clearance.
	while z<g.length:
		z=minf(z+8.0,g.length)
		var travel: float=(z-previous_z)*River.W*0.75/max_scroll
		var expanded:=Vector2(reachable.x-travel,reachable.y+travel)
		var lanes: Array[Vector2]=g.flight_at(z,22.0)
		if lanes.is_empty():
			return false
		var target: Vector2=lanes[0 if side<0 else lanes.size()-1]
		reachable=Vector2(maxf(expanded.x,target.x),minf(expanded.y,target.y))
		if reachable.x>reachable.y:
			return false
		previous_z=z
	return true

func test_river_geometry_r3() -> void:
	var g:=RiverGeometry.new()
	var duplicate:=RiverGeometry.new()
	var valid: int=0
	for case_index in range(3000):
		var seed_value: int=case_index%1000
		var sector_index: int=[1,3,8][floori(float(case_index)/1000.0)]
		g.generate(seed_value,sector_index)
		duplicate.generate(seed_value,sector_index)
		var ok: bool=g.centers==duplicate.centers and g.widths==duplicate.widths and g.bridge_z==duplicate.bridge_z
		var span:=g.bridge_span()
		var roads:=g.land_roads()
		ok=ok and is_equal_approx(roads[0].end.x,span.position.x) and is_equal_approx(roads[1].position.x,span.end.x)
		for offset in [-RiverGeometry.ROAD_HALF,0.0,RiverGeometry.ROAD_HALF]:
			var lane:=g.outer_at(g.bridge_z+float(offset))
			ok=ok and is_equal_approx(lane.x,span.get_center().x) and is_equal_approx(lane.y,span.size.x)
		for step_index in range(ceili(g.length/8.0)+1):
			var z:=minf(float(step_index)*8.0,g.length)
			var lane:=g.outer_at(z)
			ok=ok and lane.x-lane.y/2.0>=RiverGeometry.MIN_BANK-0.001 and lane.x+lane.y/2.0<=River.W-RiverGeometry.MIN_BANK+0.001
			ok=ok and lane.y>=maxf(0.32*River.W,120.0)
			var water:=g.water_at(z)
			for channel: Vector2 in water:
				ok=ok and channel.y-channel.x>=120.0-0.001
		if g.fork_z>=0.0:
			ok=ok and g.water_at(g.fork_z).size()==2
		ok=ok and river_geometry_route(g,-1) and river_geometry_route(g,1)
		check(ok,"R3.1 geometry/route seed %d sector %d"%[seed_value,sector_index])
		if ok:
			valid+=1
	print("R3.1 GEOMETRY SUMMARY ",valid,"/3000")

func fixture_river() -> RefCounted:
	var r:=River.new()
	rng.seed=42
	r.create(rng,"normal")
	r.objects.clear()
	r.centers.fill(180.0)
	r.widths.fill(320.0)
	r.immune=0.0
	return r

func fuel_fixture(speed: String) -> float:
	var r:=fixture_river()
	r.energy=40.0
	r.objects.append({"id":1,"kind":"fuel","x":180.0,"z":120.0,"side":1.0})
	var start_energy: float=r.energy
	while r.distance<180.0:
		r.step({"down":speed=="slow","up":speed=="fast","fire":true},1.0/60,rng)
	return r.energy-start_energy

func test_river_world() -> void:
	var r:=fixture_river()
	r.points(8000)
	check(r.lives==4,"R3 bonus life")
	r.energy=100.0
	r.step({"up":true},1.0/60,rng)
	check(r.energy<100-5.0/60,"R3 boost consumption")
	r.energy=0.0
	r.x=-100.0
	var old_lives: int=r.lives
	r.step({},1.0/60,rng)
	check(r.lives==old_lives-1 and r.distance==0.0 and r.energy==100.0,"R3 one death / safe retry")
	r.energy=0.0
	r.lives=1
	check(not r.step({},1.0/60,rng).is_empty() and r.lives==0,"R3 terminal fuel")
	r=fixture_river()
	r.energy=70.0
	r.objects.append({"id":1,"kind":"fuel","x":180.0,"z":0.0,"side":1.0})
	r.step({},1.0/60,rng)
	check(absf(r.energy-(70.0+(River.FUEL_RATE-5.0)/60.0))<0.001,"R3 temporal fuel per tick")
	r.energy=99.99
	r.step({},1.0/60,rng)
	check(r.energy==100.0,"R3 fuel cap")
	r.x=260.0
	r.energy=70.0
	r.step({},1.0/60,rng)
	check(absf(r.energy-(70.0-5.0/60.0))<0.001,"R3 no fuel outside overlap")
	check(fuel_fixture("slow")>fuel_fixture("normal") and fuel_fixture("normal")>fuel_fixture("fast"),"R3 slow refuel net gain")
	r=fixture_river()
	r.energy=70.0
	r.objects.append({"id":1,"kind":"fuel","x":180.0,"z":30.0,"side":1.0})
	var held: Dictionary={"analog":{"river":{"id":7,"capture":1,"delta":Vector2.ZERO}}}
	r.step(held,1.0/60,rng)
	check(not r.consumed.has(1) and r.shots.size()==1 and r.score==0,"FUEL passes shots without damage or reward")
	check(absf(r.energy-(70.0+(River.FUEL_RATE-5.0)/60.0))<0.001,"Held fire refills during overlap")
	r.objects.append({"id":2,"kind":"boat","x":180.0,"z":66.0,"side":1.0})
	for tick in range(6):
		r.step({},1.0/60,rng)
	check(not r.consumed.has(1) and r.consumed.has(2) and r.score==60,"In-flight shot reaches boat through FUEL after release")
	r=fixture_river()
	r.energy=70.0
	r.objects.append({"id":1,"kind":"fuel","x":203.0,"z":120.0,"side":1.0})
	for i in range(6):
		r.step({"analog":{"river":{"id":7,"capture":1,"delta":Vector2(0,80)}}},1.0/60,rng)
	var prior: float=r.energy
	while r.distance<165.0:
		r.step({},1.0/60,rng)
	check(not r.consumed.has(1) and r.energy>prior and r.shots.is_empty(),"R3 one-finger brake release and temporal fuel")
	r=fixture_river()
	r.distance=r.geometry.bridge_z-30.0
	old_lives=r.lives
	for i in range(15):
		r.step({},1.0/60,rng)
		if r.lives<old_lives:
			break
	check(r.lives==old_lives-1,"R3 intact bridge fatal")
	r=fixture_river()
	var roads: Array[Rect2]=r.geometry.land_roads()
	var span: Rect2=r.geometry.bridge_span()
	r.distance=r.geometry.bridge_z-120.0
	for i in range(18):
		r.step({"fire":true},1.0/60,rng)
	check(r.bridge_destroyed and r.score==River.BRIDGE_SCORE,"R3 bridge destroyed and rewarded")
	check(r.geometry.land_roads()==roads and r.geometry.bridge_span()==span,"R3 destruction does not alter geometry")
	r.lose()
	r.distance=r.geometry.bridge_z-120.0
	for i in range(18):
		r.step({"fire":true},1.0/60,rng)
	check(r.bridge_destroyed and r.score==River.BRIDGE_SCORE,"R3 no checkpoint score farming")
	r.distance=r.length-0.1
	var sector_speed: float=r.scroll_speed()
	var carry: float=r.energy
	r.step({},1.0/60,rng)
	check(r.scroll_speed()>sector_speed,"G01 next sector raises arcade speed")
	check(r.sector==2 and r.score==River.BRIDGE_SCORE and r.energy<carry,"R3 bridge checkpoint advances once and carries fuel")
	r=fixture_river()
	r.objects.append({"id":1,"kind":"boat","x":180.0,"z":37.0,"side":1.0})
	r.step({"fire":true},1.0/60,rng)
	check(r.consumed.has(1) and r.score==60,"R3 swept projectile vs boat")
	r=fixture_river()
	r.objects.append({"id":1,"kind":"helicopter","x":180.0,"z":0.0,"side":1.0})
	old_lives=r.lives
	r.step({},1.0/60,rng)
	check(r.lives==old_lives-1,"R3 enemy collision")
	var jet: Dictionary={"id":2,"kind":"jet","x":180.0,"z":500.0,"side":1.0}
	check(r.enemy_pos(jet,100.0).x<r.enemy_pos(jet,400.0).x and r.enemy_pos(jet,100.0).y==r.enemy_pos(jet,400.0).y,"R3 jet crosses horizontally")
	r=fixture_river()
	r.geometry.fork_z=200.0
	r.distance=190.0
	old_lives=r.lives
	r.step({},1.0/60,rng)
	check(r.lives==old_lives-1,"R3 island is solid")
	r=fixture_river()
	r.x=5.0
	old_lives=r.lives
	r.step({},1.0/60,rng)
	check(r.lives==old_lives-1,"R3 banks are solid")
	var s:=Session.new()
	r=River.new()
	s.configure(r,42,"normal")
	s.start()
	s.pause()
	s.advance(5)
	check(r.energy==100 and r.distance==0,"R3 pause freezes world")

# Independent conservative fuel/geometry budget per seed and difficulty:
# station footprint is entirely water, worst-case approach gaps are fuel-safe.
func test_river_generation() -> void:
	var valid: int=0
	for level: String in ["easy","normal","hard"]:
		for seed_value in range(1000):
			rng.seed=seed_value
			var r:=River.new()
			r.create(rng,level)
			r.sector=8 if seed_value%2==0 else 3
			r.generate_sector(rng,180.0)
			var ok: bool=true
			var fuel: float=100.0
			var last: float=0.0
			var speed: float=r.scroll_speed()
			var drain: float=r.fuel_drain()
			for o: Dictionary in r.objects:
				if o.kind!="fuel":
					continue
				var z: float=o.z
				var fx: float=o.x
				for offset: float in [-River.FUEL_HALF.y,0.0,River.FUEL_HALF.y]:
					var fits: bool=false
					for lane: Vector2 in r.geometry.flight_at(z+offset,River.FUEL_HALF.x):
						if fx>=lane.x and fx<=lane.y:
							fits=true
					ok=ok and fits
				fuel-=drain*(z-last)/speed
				ok=ok and fuel>0.0
				fuel=minf(100.0,fuel+River.FUEL_RATE*2.0*River.FUEL_HALF.y/speed)
				last=z
			fuel-=drain*(r.length-last)/speed
			ok=ok and fuel>0.0
			check(ok,"R3 fuel path budget %s seed %d"%[level,seed_value])
			if ok:
				valid+=1
	print("R3 FUEL BUDGET SUMMARY ",valid,"/3000")

# Actual fixed-step agent uses bounded keyboard steering; a planned route is
# not the same thing as a proof of every possible human input.
func river_agent_input(r: RefCounted,side: int) -> Dictionary:
	var target: float=r.corridor(r.distance).x
	var fire: bool=false
	var fork: float=r.geometry.fork_z
	if fork>=0.0 and absf(r.distance-fork)<260.0:
		target+=float(side)*78.0
	if absf(r.distance-r.geometry.bridge_z)<300.0:
		target=r.geometry.bridge_center
		fire=not r.bridge_destroyed
	for o: Dictionary in r.objects:
		if o.kind=="fuel" and not r.consumed.has(o.id) and float(o.z)-r.distance>=-55.0 and float(o.z)-r.distance<135.0:
			target=float(o.x)
			fire=true
			break
	# Brake early based on the actual keyboard acceleration (1080u/s²).
	var stop_distance: float=r.vx*absf(r.vx)/(2.0*3.0*River.W)
	var delta: float=target-r.x-stop_distance
	return {"right":delta>4.0,"left":delta< -4.0,"fire":fire}

func test_river_agents() -> void:
	var passed: int=0
	for seed_value in range(12):
		for side: int in [-1,1]:
			rng.seed=seed_value
			var r:=River.new()
			r.create(rng,["easy","normal","hard"][seed_value%3])
			r.sector=3
			r.generate_sector(rng,180.0)
			var initial_lives: int=r.lives
			for tick in range(3000):
				r.step(river_agent_input(r,side),1.0/60,rng)
				if r.sector>3 or r.lives<initial_lives:
					break
			var ok: bool=r.sector==4 and r.lives==initial_lives
			check(ok,"R3 live route seed %d side %d at %.1f"%[seed_value,side,r.distance])
			if ok:
				passed+=1
	print("R3 LIVE ROUTE SUMMARY ",passed,"/24")

func test_river_premium() -> void:
	var atlas: Texture2D=Premium.Atlas
	check(atlas.get_size()==Vector2(256,192),"R4 pixel atlas dimensions")
	for name: String in Premium.FRAMES:
		var frame: Rect2=Premium.FRAMES[name]
		check(Rect2(Vector2.ZERO,atlas.get_size()).encloses(Rect2(frame.position*2.0,frame.size*2.0)),"R4 atlas bounds "+name)
	check(Premium.FRAMES.fuel.size*2==River.FUEL_HALF*2,"R4 FUEL art bounds match collision")
	check(Premium.BridgeDeck.get_size()==Premium.BRIDGE_MODULE*2,"RV03 bridge module native dimensions")
	var deck: Image=Premium.BridgeDeck.get_image()
	check(deck!=null and not deck.is_empty(),"RV03 readable bridge module")
	if deck!=null and not deck.is_empty():
		var opaque: bool=true
		var colors: Dictionary={}
		for py in range(deck.get_height()):
			for px in range(deck.get_width()):
				var pixel: Color=deck.get_pixel(px,py)
				opaque=opaque and pixel.a>0.99
				colors[pixel.to_rgba32()]=true
		check(opaque and colors.size()>=7,"RV03 opaque steel module material")
	check(Premium.WaterReflections.get_size()==Vector2(768,768) and Premium.REFLECTION_TILE==768.0,"RV04 reflection period")
	var reflection: Image=Premium.WaterReflections.get_image()
	check(reflection!=null and not reflection.is_empty(),"RV04 reflection readable")
	if reflection!=null and not reflection.is_empty():
		var clear: int=0
		var tinted: int=0
		var bounded: bool=true
		for py in range(0,768,3):
			for px in range(0,768,3):
				var alpha: float=reflection.get_pixel(px,py).a
				bounded=bounded and alpha<0.7
				if alpha<0.01: clear+=1
				elif alpha>0.04: tinted+=1
		check(bounded and clear>100 and tinted>100,"RV04 sparse low-contrast reflections")
	var terrain: Image=Premium.Scenery.get_image()
	check(Premium.Scenery.get_size()==Vector2(192,80) and terrain!=null and not terrain.is_empty(),"RV04 scenery atlas dimensions")
	if terrain!=null and not terrain.is_empty():
		for cell: int in range(6):
			var visible: int=0
			var gutters: bool=true
			for py in range(40):
				for px in range(32):
					var alpha: float=terrain.get_pixel(cell*32+px,py).a
					if alpha>0.5: visible+=1
					if px==0 or px==31 or py==0 or py==39:
						gutters=gutters and alpha<0.01
			check(visible>30 and gutters,"RV04 scenery alpha and gutters "+str(cell))
	var landscape:=River.new()
	rng.seed=42
	landscape.create(rng,"normal")
	landscape.sector=3
	landscape.generate_sector(rng,180.0)
	var fork: float=landscape.geometry.fork_z
	var island: Vector2=landscape.geometry.island_at(fork)
	check(Premium.scenery_fits(landscape,island.x,fork,Vector2(12,16),0),"RV04 bounded island decoration")
	check(not Premium.scenery_fits(landscape,island.x+island.y/2.0,fork,Vector2(12,16),0),"RV04 island edge rejects decoration")
	check(not Premium.scenery_fits(landscape,25.0,landscape.geometry.bridge_z,Vector2(12,16),-1),"RV04 bridge road exclusion")
	check(not Premium.scenery_fits(landscape,180.0,0.0,Vector2(12,16),-1),"RV04 water rejects decoration")
	check(Premium.Water.get_size()==Vector2(512,512),"RV02 large seamless water tile dimensions")
	check(Premium.WATER_TILE==512.0,"RV02 water scroll period matches texture")
	# Material must remain opaque and have a visible, bounded blue value ramp.
	var water_pixels: Image=Premium.Water.get_image()
	check(water_pixels!=null and not water_pixels.is_empty(),"RV02 readable water source")
	if water_pixels!=null and not water_pixels.is_empty():
		var dark_blue: float=1.0
		var light_blue: float=0.0
		var opaque_blue: bool=true
		for py in range(0,512,7):
			for px in range(0,512,7):
				var sample: Color=water_pixels.get_pixel(px,py)
				opaque_blue=opaque_blue and sample.a>0.99 and sample.b>sample.g and sample.g>sample.r
				dark_blue=minf(dark_blue,sample.b)
				light_blue=maxf(light_blue,sample.b)
		check(opaque_blue and light_blue-dark_blue>=0.12,"RV02 opaque blue water material ramp")

	check(Premium.AIRCRAFT_EXTENT==Vector2(32,32),"RV02 bounded decorative aircraft extent")
	# Source alpha/gutters and target-specific palette checks at native atlas density.
	var pixels: Image=atlas.get_image()
	check(pixels!=null and not pixels.is_empty(),"RV02 readable atlas source")
	if pixels!=null and not pixels.is_empty():
		check(pixels.get_pixel(34,0).a<0.01 and pixels.get_pixel(122,55).a<0.01,"RV02 transparent atlas gutters")
		# RV03 bank frames change wing silhouette without moving the fuselage pivot.
		var left_wing_delta: int=0
		var right_wing_delta: int=0
		for py in range(14,24):
			for px in range(0,12):
				if absf(pixels.get_pixel(px,py).a-pixels.get_pixel(36+px,py).a)>0.5:
					left_wing_delta+=1
			for px in range(20,32):
				if absf(pixels.get_pixel(px,py).a-pixels.get_pixel(72+px,py).a)>0.5:
					right_wing_delta+=1
		check(left_wing_delta>0 and right_wing_delta>0,"RV03 bank silhouettes differ from neutral")
		for origin: int in [0,36,72]:
			check(pixels.get_pixel(origin+16,16).a>0.9,"RV03 aircraft fixed center pivot")
			check(pixels.get_pixel(origin+32,16).a<0.01,"RV03 aircraft transparent right gutter")
		# Each enemy retains its own atlas cell, opaque center and clear horizontal gutters.
		for name: String in ["boat","heli0","heli1","heli2","jet","jet_left"]:
			var cell: Rect2=Premium.FRAMES[name]
			var center: Vector2i=Vector2i(cell.get_center()*2.0)
			check(pixels.get_pixel(center.x,center.y).a>0.9,"RV03 enemy fixed center "+name)
			var edge_x: int=int(cell.end.x*2.0)
			check(pixels.get_pixel(edge_x,center.y).a<0.01,"RV03 enemy transparent right gutter "+name)
		var rotor_changes: Array[int]=[0,0,0]
		for py in range(20):
			for px in range(32):
				var rotor0: Color=pixels.get_pixel(136+px,py)
				var rotor1: Color=pixels.get_pixel(172+px,py)
				var rotor2: Color=pixels.get_pixel(208+px,py)
				if rotor0!=rotor1: rotor_changes[0]+=1
				if rotor1!=rotor2: rotor_changes[1]+=1
				if rotor2!=rotor0: rotor_changes[2]+=1
		check(rotor_changes[0]>8 and rotor_changes[1]>8 and rotor_changes[2]>8,"RV03 three distinct rotor frames")
		var direction_changes: int=0
		for py in range(40,60):
			for px in range(36):
				if pixels.get_pixel(px,py)!=pixels.get_pixel(40+px,py):
					direction_changes+=1
		check(direction_changes>8,"RV03 distinct jet orientations")
		var red_count: int=0
		for py in range(40,116):
			for px in range(84,120):
				var pixel: Color=pixels.get_pixel(px,py)
				if pixel.a>0.9 and pixel.r>0.6 and pixel.r>pixel.g*1.6 and pixel.r>pixel.b*1.6:
					red_count+=1
		check(red_count>150,"RV02 red FUEL panel source")
		var label_count: int=0
		for py in range(52,104):
			for px in range(95,109):
				var label_pixel: Color=pixels.get_pixel(px,py)
				if label_pixel.a>0.9 and label_pixel.r>0.9 and label_pixel.g>0.9 and label_pixel.b>0.8:
					label_count+=1
		check(label_count>100,"RV03 high contrast FUEL label")
		check(pixels.get_pixel(102,78).a>0.99 and pixels.get_pixel(120,78).a<0.01,"RV03 fuel center and gutter")

	check(Premium.Effects.get_size()==Vector2(144,36),"RV05 effect atlas dimensions")
	var effect_pixels: Image=Premium.Effects.get_image()
	check(effect_pixels!=null and not effect_pixels.is_empty(),"RV05 effect atlas readable")
	if effect_pixels!=null and not effect_pixels.is_empty():
		for frame: int in range(4):
			var count: int=0
			var gutter: bool=true
			for py in range(36):
				for px in range(36):
					var alpha: float=effect_pixels.get_pixel(frame*36+px,py).a
					if alpha>0.1: count+=1
					if px<2 or px>=34 or py<2 or py>=34:
						gutter=gutter and alpha<0.01
			check(count>12 and gutter,"RV05 effect frame transparent bounds "+str(frame))
	check(Premium.bank_frame(-60.0,false)=="plane_left" and Premium.bank_frame(60.0,false)=="plane_right" and Premium.bank_frame(60.0,true)=="plane","RV05 banking and reduced neutral")
	check(Premium.rotor_frame(0.0,false)==0 and Premium.rotor_frame(0.1,false)==1 and Premium.rotor_frame(0.2,false)==2 and Premium.rotor_frame(0.2,true)==0,"RV05 rotor sequence and reduced static")
	check(Premium.effect_frame(0.0,false)==0 and Premium.effect_frame(0.4,false)==1 and Premium.effect_frame(0.7,false)==2 and Premium.effect_frame(0.99,false)==3,"RV05 four ordered burst frames")
	check(Premium.effect_frame(0.0,true)==Premium.effect_frame(0.99,true),"RV05 reduced fixed effect frame")
	var normal:=Presentation.new()
	root.add_child(normal)
	normal.setup(false,false,false)
	normal.resume()
	var effect_model:=River.new()
	rng.seed=42
	effect_model.create(rng,"normal")
	normal.on_event("shot",Vector2(180,12))
	check(normal.fx.size()==1 and normal.fx[0].duration==0.10,"RV05 bounded shot transient")
	normal.advance(0.05,effect_model)
	normal.suspend()
	normal.advance(0.5,effect_model)
	check(normal.fx.size()==1 and is_equal_approx(float(normal.fx[0].age),0.05),"RV05 pause freezes transient")
	normal.resume()
	normal.advance(0.06,effect_model)
	check(normal.fx.is_empty(),"RV05 shot expiry")
	normal.on_event("impact",Vector2(180,100))
	normal.on_event("death",Vector2(180,512))
	check(normal.fx.size()==1 and normal.fx[0].screen and normal.fx[0].kind=="death","RV05 death clears stale world effects")
	normal.on_event("checkpoint",Vector2(180,2000))
	check(normal.fx.size()==1 and normal.fx[0].screen and normal.fx[0].kind=="checkpoint" and normal.fx[0].point.y<640.0,"RV05 checkpoint survives world reset")
	normal.advance(0.56,effect_model)
	check(normal.fx.is_empty(),"RV05 checkpoint expiry")
	for i in range(30):
		normal.on_event("shot",Vector2(180,12))
	check(normal.fx.size()==Presentation.MAX_FX,"RV05 global event cap")
	normal.queue_free()
	for kind: String in ["shot","impact","bridge","death","fuel","low","engine","music","checkpoint"]:
		var sound:=Presentation._stream(kind)
		check(sound.mix_rate==16000 and sound.data.size()>0 and sound.data.size()%2==0,"R4 synthesized audio "+kind)
		check((sound.loop_mode==AudioStreamWAV.LOOP_FORWARD)==(kind in ["engine","music"]),"R4 correct loop "+kind)
	var presentation:=Presentation.new()
	root.add_child(presentation)
	presentation.setup(false,false,true)
	presentation.resume()
	check(presentation.players.is_empty() and presentation.reduced,"R4 audio preferences and reduced motion")
	presentation.on_event("shot",Vector2(180,12))
	check(presentation.fx.is_empty(),"RV05 reduced suppresses muzzle effect")
	presentation.on_event("bridge",Vector2(180,100))
	check(presentation.fx.size()==1 and presentation.fx[0].duration==0.22,"R4 reduced motion transient")
	for i in range(20):
		presentation.on_event("impact",Vector2(180,100))
	check(presentation.fx.size()==12,"R4 bounded effects")
	presentation.on_event("fuel",Vector2(180,100))
	check(presentation.fuel_flash>0.0,"R4 temporal refuel visual feedback")
	presentation.suspend()
	presentation.on_event("impact",Vector2(180,100))
	check(not presentation.active and presentation.fx.size()==12,"R4 pause suppresses events")
	presentation.queue_free()
	var r:=River.new()
	rng.seed=42
	r.create(rng,"normal")
	r.objects.clear()
	var events: Array[String]=[]
	r.presentation_event.connect(func(kind: String,_point: Vector2) -> void: events.append(kind))
	r.step({"fire":true},1.0/60,rng)
	check(events==["shot"],"R4 actual shot event")
	r.lose()
	check(events.has("death"),"R4 actual death event")
	print("R4 premium asset, audio and event checks; cumulative failures=",failures)

func test_river_r6_ordering() -> void:
	var interval:=River.overlap_interval(Vector2(180,0),Vector2(0,100),Vector2(180,50),Vector2(1,1))
	check(is_equal_approx(interval.x,0.49) and is_equal_approx(interval.y,0.51),"R6 thin target swept crossing; neither endpoint inside")
	var r:=fixture_river()
	r.objects.append({"id":1,"kind":"boat","x":180.0,"z":40.0,"side":1.0})
	r.shots.append({"pos":Vector2(180,River.Y)})
	r.distance=0.0
	var hits: Array[Dictionary]=r._hit_events(0.0,0.10)
	check(not hits.is_empty() and hits[0].id==1 and hits[0].time>0.0 and hits[0].time<1.0,"R6 high-speed projectile crosses entire boat")
	r=fixture_river()
	r.objects.append({"id":1,"kind":"boat","x":180.0,"z":0.0,"side":1.0})
	r.shots.append({"pos":Vector2(180,River.Y)})
	check(r._resolve_world(Vector2(180,0),Vector2(180,0),0.0,1.0/60.0) and r.score==0 and not r.consumed.has(1),"R6 simultaneous enemy collision defeats shot reward")
	r=fixture_river()
	r.energy=0.01
	r.objects.append({"id":1,"kind":"boat","x":180.0,"z":40.0,"side":1.0})
	r.shots.append({"pos":Vector2(180,River.Y)})
	check(r._resolve_world(Vector2(180,0),Vector2(180,0),0.0,0.10) and r.score==0,"R6 starvation precedes later projectile reward")
	var passed: int=0
	for sector_index: int in [1,8]:
		for level: String in ["easy","normal","hard"]:
			for side: int in [-1,1]:
				rng.seed=42
				r=River.new()
				r.create(rng,level)
				r.sector=sector_index
				r.generate_sector(rng,180.0)
				var initial: int=r.lives
				for tick in range(4000):
					r.step(river_agent_input(r,side),1.0/60.0,rng)
					if r.sector>sector_index or r.lives<initial:
						break
				var ok: bool=r.sector>sector_index and r.lives==initial
				check(ok,"R6 additional route %d %s %d at %.1f"%[sector_index,level,side,r.distance])
				passed+=int(ok)
	print("R6 ADDITIONAL LIVE ROUTES ",passed,"/12")

func test_river_r5() -> void:
	var app: Control=(load("res://app/main.tscn") as PackedScene).instantiate()
	app.storage.path="user://r5-test-"+str(Time.get_ticks_usec())+".json"
	root.add_child(app)
	await process_frame
	app.storage.prefs.language="pt"
	app.storage.prefs.music=false
	app.storage.prefs.effects=false
	app.storage.records={"G01:easy:1":100,"G01:normal:1":200,"G01:hard:1":300}
	app._catalog()
	var card: Button=app.find_child("RiverCard",true,false)
	check(card!=null and card.find_child("CardArt",true,false)!=null and card.accessibility_name.contains("RIVER RΛID") and card.accessibility_name.contains("GRÁTIS"),"R5 card identity/free art")
	app.level="hard"
	card.pressed.emit()
	await process_frame
	var view: Control=app.active_game
	view.host.set_process(false)
	check(view.difficulty=="normal" and view.best_score==200,"Arcade starts on normal regardless of previous selection")
	check(view.overlay_kind=="intro" and view.host.session.state==Session.State.PAUSED and view.pause_button.disabled,"R5 tutorial paused")
	check(view.overlay.get_global_rect().end.y<=view.fitted.rect.end.y+1.0,"R5 tutorial fits")
	check(view.overlay.is_ancestor_of(root.gui_get_focus_owner()),"R5 modal focus")
	view.back()
	check(view.overlay_kind=="confirm","R5 Back from tutorial confirms")
	view.back()
	check(view.overlay_kind=="intro","R5 cancel returns to tutorial")
	view._resume()
	check(view.host.session.state==Session.State.RUNNING and not view.pause_button.disabled,"R5 resume")
	view.model.energy=20.0
	view._sync_river_hud()
	check(view.river_hud[0].text=="PONTOS" and view.river_hud[2].text=="COMB. 20%" and view.river_hud[3].accessibility_name=="Combustível baixo","R6 localized semantic HUD")
	check(view.river_hud[0].visible and view.river_hud[0].mouse_filter==Control.MOUSE_FILTER_IGNORE,"R6 semantic HUD noninteractive")
	view.river_presentation.fuel_flash=0.20
	view._sync_river_hud()
	check(view.river_hud[3].text=="! BAIXO +" and view.river_hud[3].accessibility_name=="Combustível baixo; abastecendo","RV06-B simultaneous low/refuel textual state")
	view.river_presentation.fuel_flash=0.0
	view._sync_river_hud()
	check(view.pause_button.size.y>=48.0*float(view.fitted.scale)-0.01 and view.pause_button.accessibility_name=="Pausar partida","RV06-B pause target and semantic name")
	view.back()
	check(view.overlay_kind=="pause" and not view.is_processing(),"R5 Back pauses")
	var resume: Button=view.overlay.find_child("Action0",true,false)
	var restart: Button=view.overlay.find_child("Action1",true,false)
	check(resume!=null and restart!=null and resume.custom_minimum_size.y>=52.0 and resume.get_node_or_null(resume.focus_next)==restart,"RV06-B minimum target and focus order")
	view._confirm_restart()
	view.back()
	check(view.overlay_kind=="pause","R5 restart cancel")
	view._confirm_exit()
	view.back()
	check(view.overlay_kind=="pause","R5 exit cancel")
	check(app.storage.records.get("G01:hard:1")==300,"R5 no record on pause/abandon")
	view._resume()
	view.model.energy=0.0
	view.model.lives=1
	view.model.score=400
	view.host.advance_game(1.0/60.0)
	check(view.overlay_kind=="result" and view.river_result_new and view.best_score==400,"R5 true new record")
	check(view.host.session.get_result().loss_cause=="fuel","R5 localized loss cause source")
	check(app.storage.records.get("G01:normal:1")==400 and app.storage.records.get("G01:hard:1")==300 and app.storage.records.get("G01:easy:1")==100,"R5 difficulty isolation")
	var previous: int=view.best_score
	view._on_result({"score":900,"reason":"lost"})
	check(view.best_score==previous,"R5 duplicate result ignored")
	app.storage.load_data()
	check(app.storage.records.get("G01:normal:1")==400,"R5 record reload")
	app.storage.prefs.language="en"
	app._catalog()
	app.find_child("RiverCard",true,false).pressed.emit()
	await process_frame
	view=app.active_game
	view.host.set_process(false)
	view._resume()
	var saved_path: String=app.storage.path
	app.storage.path="user://missing-r5-parent-"+str(Time.get_ticks_usec())+"/record.json"
	view.model.energy=0.0
	view.model.lives=1
	view.model.score=500
	view.host.advance_game(1.0/60.0)
	check(not view.river_result_new and view.best_score==400,"R5 failed persistence not a new best")
	app.storage.path=saved_path
	app.queue_free()
	await process_frame
	for suffix: String in ["",".bak",".tmp",".bak.tmp"]:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(saved_path+suffix))
	print("R5 interface, localization, navigation and persistence checks; cumulative failures=",failures)

func run() -> void:
	await test_river_r5()
	test_river_premium()
	test_river_r6_ordering()
	test_river_geometry_r3()
	test_river_r2()
	await test_river_events()
	test_river_world()
	test_river_generation()
	test_river_agents()
	var a:=Rally.new()
	a.create(rng,"normal")
	a.step({"up":true},1.0/60,rng)
	check(a.speed==0,"M3-006 countdown")
	a.countdown=0
	a.elapsed=90-1.0/60
	a.passes=a.goal-1
	a.speed=50
	a.lateral=0
	a.spawn_cd=100
	a.rivals=[{"id":1,"lane":0,"z":0.1,"speed":10.0,"counted":false,"hit":false}]
	check(a.step({},1.0/60,rng).is_empty() and a.day==2 and a.score==850,"AC-G02-01 last tick success")
	a.create(rng,"normal")
	a.countdown=0
	a.elapsed=90-1.0/60
	check(not a.step({},1.0/60,rng).is_empty(),"AC-G02-01 goal failure")
	a.create(rng,"normal")
	a.countdown=0
	a.spawn_cd=100
	a.speed=50
	a.lateral=0
	a.rivals=[{"id":1,"lane":1,"z":0.1,"speed":10.0,"counted":false,"hit":false}]
	a.step({},1.0/60,rng)
	check(a.passes==0 and a.integrity==4,"AC-G02-02 collision no pass")
	var before:=a.steering()
	a.ice=true
	check(is_equal_approx(a.steering(),before*0.6),"AC-G02-03 ice")
	# Test 1000 seed lane-generation constraints and actual representative days.
	for seed in range(1000):
		rng.seed=seed
		a.create(rng,["easy","normal","hard"][seed%3])
		a.day=12
		a.begin_day(rng)
		for i in range(20):
			for car: Dictionary in a.rivals:
				car.z-=20
			a.spawn(rng)
		check(a.rivals.size()==16,"M3R-002 actual cap")
		check(a.group_id==8,"M3R-002 multiple groups")
		check(a.rivals.size()<=16,"AC-G02-03 cap")
	var agents: int=0
	var naive_failures: int=0
	for seed in range(12):
		rng.seed=seed
		a.create(rng,["easy","normal","hard"][seed%3])
		a.day=12
		a.begin_day(rng)
		a.lateral=a.lanes[a.safe_lane]
		var initial:=a.day
		var required:=ceili(a.goal*1.25)
		var max_pass: int=0
		for tick in range(5700):
			var target:=agent_lane(a)
			var result:=a.step({"up":true,"left":a.lateral>target+0.015,"right":a.lateral<target-0.015},1.0/60,rng)
			max_pass=maxi(max_pass,a.passes)
			if not result.is_empty() or a.day!=initial:
				break
		if a.day>initial and max_pass>=required:
			agents+=1
		print("RALLY AGENT seed=",seed," passes=",max_pass," required=",required," advanced=",a.day>initial)
		rng.seed=seed
		a.create(rng,["easy","normal","hard"][seed%3])
		a.day=12
		a.begin_day(rng)
		a.lateral=a.lanes[a.safe_lane]
		for tick in range(5700):
			var result:=a.step({"up":true},1.0/60,rng)
			if not result.is_empty() or a.day>12:
				if a.day==12:
					naive_failures+=1
				break
	print("RALLY AGENT SUMMARY ",agents,"/12")
	print("RALLY NAIVE failures=",naive_failures,"/12")
	check(naive_failures==12,"M3-001 naive agent must fail")
	# Empirical proof of completion on representative days; margin is reported separately.
	check(agents==12,"AC-G02-03 representative agent")
	for script: GDScript in [River,Rally]:
		var hash:=replay(script,60)
		check(hash==replay(script,30) and hash==replay(script,120),"M3 replay "+script.resource_path)
		print("REPLAY ",script.resource_path," ",hash)
	var app: Control=(load("res://app/main.tscn") as PackedScene).instantiate()
	root.add_child(app)
	await process_frame
	for id: String in ["G01","G02","G03"]:
		app.call("_start_game",id)
		await process_frame
		check(app.page=="game" and app.active_game.game_id==id,"M3 FREE "+id)
		if id=="G01":
			check(app.active_game.host.touch_regions=={"river":Rect2(0,64,360,576)},"R2 no bottom button regions")
		app.call("_catalog")
		await process_frame
	app.queue_free()
	await process_frame
	print("M3 failures: ",failures)
	quit(1 if failures else 0)
