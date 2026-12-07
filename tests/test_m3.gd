extends SceneTree
const River=preload("res://games/river-shooter/model.gd")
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

func test_river_geometry_r3_candidate() -> void:
	var g:=RiverGeometry.new()
	var duplicate:=RiverGeometry.new()
	var valid: int=0
	for seed_value in range(1000):
		var sector_index: int=[1,3,8][seed_value%3]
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
		check(ok,"R3.1 candidate geometry/route seed %d sector %d"%[seed_value,sector_index])
		if ok:
			valid+=1
	print("R3.1 GEOMETRY CANDIDATE SUMMARY ",valid,"/1000")

func run() -> void:
	test_river_geometry_r3_candidate()
	test_river_r2()
	await test_river_events()
	var r:=River.new()
	for seed in range(1000):
		rng.seed=seed
		r.create(rng,["easy","normal","hard"][seed%3])
		r.sector=3
		r.generate_sector(rng,180)
		for i in range(r.centers.size()-1):
			check(absf(r.centers[i+1]-r.centers[i])<=36.001 and r.widths[i]>=0.32*River.W,"AC-G01-01 continuous lane")
		var last: float=0
		for o: Dictionary in r.objects:
			if o.kind=="energy":
				check(absf(float(o.x)-r.corridor(o.z).x)<=r.corridor(o.z).y/2-River.R and float(o.z)-last<=0.73*River.H,"AC-G01-01 reachable cell interval")
				last=o.z
		check(r.length-last<=0.73*River.H,"AC-G01-01 final energy interval")
	r.create(rng,"normal")
	r.sector=3
	r.generate_sector(rng,180)
	var before_lives:=r.lives
	for tick in range(3600):
		var desired:=r.corridor(r.distance).x
		r.step({"left":r.x>desired+5,"right":r.x<desired-5},1.0/60,rng)
		if r.lives<before_lives:
			break
	check(r.lives<before_lives,"M3-002 central autopilot loses life")
	r.create(rng,"normal")
	r.points(8000)
	check(r.lives==4,"M3-004 bonus life")
	r.energy=100
	r.step({"up":true},1.0/60,rng)
	check(r.energy<100-5.0/60,"M3-004 boost drain")
	r.immune=0
	r.x=-100
	r.energy=0
	var old_lives:=r.lives
	r.step({},1.0/60,rng)
	check(r.lives==old_lives-1 and r.distance==0 and r.energy==100,"M3-004 simultaneous death/respawn")
	r.create(rng,"normal")
	r.energy=95
	var cell: Dictionary=r.objects[0]
	r.collect(cell)
	r.collect(cell)
	check(r.energy==100 and r.score==20,"AC-G01-02 saturate and no repeat")
	r.lose()
	r.collect(cell)
	check(r.score==20,"AC-G01-03 checkpoint no score farm")
	r.energy=0
	r.lives=1
	check(not r.step({},1.0/60,rng).is_empty() and r.lives==0,"AC-G01-03 energy terminal")
	r.create(rng,"normal")
	r.distance=r.length-0.1
	r.x=r.corridor(r.distance).x+12
	var old_x:=r.x
	r.step({},1.0/60,rng)
	check(r.sector==2 and r.score==450 and absf(r.x-old_x)<1,"AC-G01-04 distance complete")
	var s:=Session.new()
	r=River.new()
	s.configure(r,42,"normal")
	s.start()
	s.pause()
	s.advance(5)
	check(r.energy==100 and r.distance==0,"AC-G01-04 pause")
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
