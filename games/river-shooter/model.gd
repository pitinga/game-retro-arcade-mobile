extends RefCounted
signal presentation_event(kind: String,point: Vector2)
const Geo=preload("res://core/geometry.gd")
const RiverGeometry=preload("res://games/river-shooter/river_geometry.gd")
const W: float=360.0
const H: float=576.0
const BASE_H: float=464.0
const VERTICAL_DEAD_ZONE: float=8.0
const VERTICAL_RANGE: float=80.0
const BRAKE_RELEASE_HOLD: float=0.6
const Y: float=0.78*H
const R: float=9.0
const FUEL_HALF: Vector2=Vector2(18,38)
const FUEL_RATE: float=48.0
const BRIDGE_SCORE: int=500
const ENEMY_SCORES: Dictionary={"boat":60,"helicopter":100,"jet":150}
var difficulty: int=1
var score: int=0
var lives: int=3
var sector: int=1
var energy: float=100.0
var distance: float=0.0
var length: float=0.0
var x: float=W/2
var vx: float=0.0
var immune: float=0.0
var fire_cd: float=0.0
var elapsed: float=0.0
var next_bonus: int=8000
var bridge_destroyed: bool=false
var bridge_effect: float=0.0
var drag_id: int=-999
var drag_start: float=0.0
var river_capture: int=-1
var river_delta_origin: Vector2=Vector2.ZERO
var river_rebase_capture: int=-1
var speed_factor: float=1.0
var brake_release_remaining: float=0.0
var geometry:=RiverGeometry.new()
# Retain the flat test fixture arrays used by R2.
var centers: Array[float]=[]
var widths: Array[float]=[]
var objects: Array[Dictionary]=[]
var shots: Array[Dictionary]=[]
var consumed: Dictionary={}
var rewarded: Dictionary={}

func create(rng: RandomNumberGenerator,level: String) -> void:
	difficulty=["easy","normal","hard"].find(level)
	score=0
	lives=[4,3,2][difficulty]
	sector=1
	next_bonus=8000
	generate_sector(rng,W/2)

func generate_sector(rng: RandomNumberGenerator,start_center: float) -> void:
	geometry.generate(rng.randi(),sector,start_center)
	centers=geometry.centers
	widths=geometry.widths
	length=geometry.length
	objects.clear()
	consumed.clear()
	rewarded.clear()
	var id: int=0
	var z: float=280.0
	# Reserve fuel approach/exit and island/bridge navigation zones.
	# A separate random stream for geometry keeps object edits from changing its shape.
	while z<length-100.0:
		if absf(z-geometry.bridge_z)>220.0 and (geometry.fork_z<0.0 or absf(z-geometry.fork_z)>330.0):
			id+=1
			var lane:=corridor(z)
			var side: float=-1.0 if id%2==1 else 1.0
			objects.append({"id":id,"kind":"fuel","x":lane.x+side*55.0,"z":z,"side":side})
		z+=320.0
	z=440.0
	var enemy_index: int=0
	while z<length-100.0:
		if absf(z-geometry.bridge_z)>220.0 and (geometry.fork_z<0.0 or absf(z-geometry.fork_z)>330.0):
			id+=1
			var lane:=corridor(z)
			var side: float=-1.0 if rng.randi_range(0,1)==0 else 1.0
			var kind: String=["boat","helicopter","jet"][enemy_index%3]
			objects.append({"id":id,"kind":kind,"x":lane.x+side*105.0,"z":z,"side":side})
			enemy_index+=1
		z+=320.0
	_reset_attempt()

func _reset_attempt() -> void:
	distance=0.0
	elapsed=0.0
	energy=100.0
	x=corridor(0.0).x
	immune=1.2
	fire_cd=0.0
	bridge_destroyed=false
	bridge_effect=0.0
	consumed.clear()
	shots.clear()
	var previous_capture:=river_capture
	reset_touch_controls()
	river_rebase_capture=previous_capture

func corridor(z: float) -> Vector2:
	return geometry.outer_at(z)

func screen_y(z: float) -> float:
	return Y-(z-distance)

func points(value: int) -> void:
	score+=value
	while score>=next_bonus:
		lives=mini(5,lives+1)
		next_bonus+=8000

func reward_once(id: int,value: int) -> void:
	if not rewarded.has(id):
		rewarded[id]=true
		points(value)

func lose(cause: String="collision") -> Dictionary:
	presentation_event.emit("death",Vector2(x,Y+64))
	lives-=1
	if lives<=0:
		return {"score":score,"progress":sector,"reason":"lost","loss_cause":cause}
	# Retry the same checkpoint and restore hazards; keep score ledger.
	_reset_attempt()
	return {}

func scroll_speed() -> float:
	return minf(0.52,float([0.24,0.30,0.36][difficulty])+0.015*(sector-1))*BASE_H*speed_factor

func fuel_drain() -> float:
	return float([4,5,6][difficulty])*(1.0+maxf(0.0,speed_factor-1.0)/0.35*0.25)

func enemy_pos(o: Dictionary,at_distance: float) -> Vector2:
	var ox: float=o.x
	if o.kind=="jet":
		var fraction:=clampf((at_distance-float(o.z)+420.0)/520.0,0.0,1.0)
		ox=lerpf(-24.0,W+24.0,fraction if float(o.side)>0.0 else 1.0-fraction)
	elif o.kind=="helicopter":
		ox+=sin((at_distance-float(o.z))/42.0)*14.0
	return Vector2(ox,float(o.z))

func object_half(o: Dictionary) -> Vector2:
	match str(o.kind):
		"fuel": return FUEL_HALF
		"boat": return Vector2(11,18)
		"helicopter": return Vector2(16,10)
		"jet": return Vector2(17,10)
	return Vector2.ZERO

# Slab interval for a point against an expanded rectangle. Negative x = miss.
# Used for continuous collision and duration of fuel overlap.
static func overlap_interval(start: Vector2,delta: Vector2,center: Vector2,half: Vector2) -> Vector2:
	var lo: float=0.0
	var hi: float=1.0
	for axis: int in [0,1]:
		var p: float=start[axis]-center[axis]
		var d: float=delta[axis]
		if absf(d)<0.000001:
			if absf(p)>half[axis]:
				return Vector2(-1.0,-1.0)
			continue
		var t1: float=(-half[axis]-p)/d
		var t2: float=(half[axis]-p)/d
		lo=maxf(lo,minf(t1,t2))
		hi=minf(hi,maxf(t1,t2))
		if lo>hi:
			return Vector2(-1.0,-1.0)
	return Vector2(lo,hi)

func terrain_clear(p: Vector2) -> bool:
	# Sample the longitudinal footprint as well as the lateral hitbox.
	for z_offset: float in [-R,0.0,R]:
		var found: bool=false
		for lane: Vector2 in geometry.flight_at(p.y+z_offset,R):
			if p.x>=lane.x and p.x<=lane.y:
				found=true
				break
		if not found:
			return false
	return true

func bridge_half() -> Vector2:
	return geometry.bridge_span().size/2.0

func bridge_center() -> Vector2:
	return geometry.bridge_span().get_center()

func _hit_events(old_distance: float,dt: float) -> Array[Dictionary]:
	var hits: Array[Dictionary]=[]
	var dz: float=distance-old_distance
	for i in range(shots.size()):
		var p: Vector2=shots[i].pos
		var start:=Vector2(p.x,old_distance+Y-p.y)
		var delta:=Vector2(0.0,dz+1.6*BASE_H*dt)
		if not bridge_destroyed:
			var span_hit:=overlap_interval(start,delta,bridge_center(),bridge_half()+Vector2.ONE)
			if span_hit.x>=0.0:
				hits.append({"time":span_hit.x,"shot":i,"id":0,"kind":"bridge","point":start+delta*span_hit.x})
		for o: Dictionary in objects:
			if consumed.has(o.id) or absf(float(o.z)-start.y)>80.0:
				continue
			var target_start:=enemy_pos(o,old_distance)
			var target_end:=enemy_pos(o,distance)
			var hit:=overlap_interval(start,delta-(target_end-target_start),target_start,object_half(o)+Vector2.ONE)
			if hit.x>=0.0:
				hits.append({"time":hit.x,"shot":i,"id":o.id,"kind":o.kind,"point":start+delta*hit.x})
		# Shots terminate at banks/islands, rather than travel through land.
		for sample in range(5):
			var fraction: float=float(sample)/4.0
			var at:=start+delta*fraction
			var wet: bool=false
			for lane: Vector2 in geometry.water_at(at.y):
				if at.x>=lane.x and at.x<=lane.y:
					wet=true
					break
			if not wet:
				hits.append({"time":fraction,"shot":i,"id":-1,"kind":"land"})
				break
		shots[i].pos=p-Vector2(0.0,1.6*BASE_H*dt)
	hits.sort_custom(func(a: Dictionary,b: Dictionary) -> bool:
		if a.time!=b.time:
			return a.time<b.time
		if a.shot!=b.shot:
			return a.shot<b.shot
		return a.id<b.id)
	return hits

func _resolve_world(old_player: Vector2,new_player: Vector2,old_distance: float,dt: float) -> bool:
	var movement:=new_player-old_player
	var fatal_at: float=2.0
	# At the fixed 60 Hz step these samples are <=2 logical units apart.
	for sample in range(5):
		var fraction: float=float(sample)/4.0
		if not terrain_clear(old_player+movement*fraction):
			fatal_at=fraction
			break
	var collision_times: Dictionary={}
	var fuel_intervals: Array[Dictionary]=[]
	if not bridge_destroyed:
		var hit:=overlap_interval(old_player,movement,bridge_center(),bridge_half()+Vector2(R,R))
		if hit.x>=0.0:
			collision_times[0]=hit.x
	for o: Dictionary in objects:
		if consumed.has(o.id) or absf(float(o.z)-old_distance)>100.0:
			continue
		var target_start:=enemy_pos(o,old_distance)
		var target_end:=enemy_pos(o,distance)
		var hit:=overlap_interval(old_player,movement-(target_end-target_start),target_start,object_half(o)+Vector2(R,R))
		if hit.x<0.0:
			continue
		if o.kind=="fuel":
			fuel_intervals.append({"id":o.id,"start":hit.x,"end":hit.y})
		elif immune<=0.0:
			collision_times[o.id]=hit.x
	var destroyed_at: Dictionary={}
	var spent: Dictionary={}
	var hits:=_hit_events(old_distance,dt)
	var cursor: float=0.0
	# Advance fuel up to each event, so starvation and equal-time collisions
	# take precedence over a subsequent shot or reward.
	for event: Dictionary in hits:
		var event_time: float=event.time
		for id: int in collision_times:
			if not destroyed_at.has(id) and float(collision_times[id])<=event_time:
				fatal_at=minf(fatal_at,float(collision_times[id]))
		var until_time:=minf(event_time,fatal_at)
		if not _advance_fuel(cursor,until_time,dt,fuel_intervals,destroyed_at):
			return true
		cursor=until_time
		if event_time>=fatal_at:
			return true
		var shot_index: int=event.shot
		var id: int=event.id
		if spent.has(shot_index) or (id>=0 and destroyed_at.has(id)):
			continue
		spent[shot_index]=true
		if id<0:
			continue
		destroyed_at[id]=event_time
		if id==0:
			bridge_destroyed=true
			bridge_effect=0.25
			reward_once(0,BRIDGE_SCORE)
			presentation_event.emit("bridge",bridge_center())
		else:
			consumed[id]=true
			presentation_event.emit("impact",event.point)
			if ENEMY_SCORES.has(event.kind):
				reward_once(id,int(ENEMY_SCORES[event.kind]))
	for id: int in collision_times:
		if not destroyed_at.has(id):
			fatal_at=minf(fatal_at,float(collision_times[id]))
	for i in range(shots.size()-1,-1,-1):
		if spent.has(i) or float(shots[i].pos.y)<0.0:
			shots.remove_at(i)
	return not _advance_fuel(cursor,minf(1.0,fatal_at),dt,fuel_intervals,destroyed_at) or fatal_at<=1.0

# Disjoint generated stations permit a simple chronological fuel integral.
func _advance_fuel(begin: float,end: float,dt: float,intervals: Array[Dictionary],destroyed_at: Dictionary) -> bool:
	var drain:=fuel_drain()*dt
	var cursor: float=begin
	if energy<=0.0:
		return false
	for interval: Dictionary in intervals:
		var start: float=maxf(cursor,float(interval.start))
		var stop: float=minf(end,minf(float(interval.end),float(destroyed_at.get(interval.id,1.0))))
		if stop<=start:
			continue
		energy-=drain*(start-cursor)
		if energy<=0.0:
			return false
		var before_refuel:=energy
		energy=minf(100.0,energy+(FUEL_RATE*dt-drain)*(stop-start))
		if energy>before_refuel:
			presentation_event.emit("fuel",Vector2(x,distance))
		cursor=stop
	energy=maxf(0.0,energy-drain*(end-cursor))
	return energy>0.0

# Lifecycle cancellation is not an intentional brake-and-release gesture.
func reset_touch_controls() -> void:
	drag_id=-999
	drag_start=x
	river_capture=-1
	river_rebase_capture=-1
	river_delta_origin=Vector2.ZERO
	vx=0.0
	speed_factor=1.0
	brake_release_remaining=0.0

# Vertical drag is independent of steering: upward accelerates, downward brakes.
static func gesture_speed(delta_y: float) -> float:
	var amount:=clampf((absf(delta_y)-VERTICAL_DEAD_ZONE)/VERTICAL_RANGE,0.0,1.0)
	return 1.0+amount*(0.35 if delta_y<0.0 else -0.30)
# Compress the usable range close to an edge; retain a minimum travel
# to avoid a one-pixel accidental full-speed change.
static func gesture_speed_at(delta_y: float,origin_y: float) -> float:
	var available:=640.0-origin_y if delta_y>0.0 else origin_y-64.0
	var full_travel:=clampf(available,16.0,VERTICAL_DEAD_ZONE+VERTICAL_RANGE)
	var amount:=clampf((absf(delta_y)-VERTICAL_DEAD_ZONE)/(full_travel-VERTICAL_DEAD_ZONE),0.0,1.0)
	return 1.0+amount*(0.35 if delta_y<0.0 else -0.30)

func step(input: Dictionary,dt: float,rng: RandomNumberGenerator) -> Dictionary:
	if energy<=0.0:
		return lose("fuel")
	var direction:=float(int(input.get("right",false))-int(input.get("left",false)))
	var analog: Dictionary=input.get("analog",{})
	var touch_active: bool=analog.has("river")
	var touch_target: float=x
	var boost: bool=input.get("up",false)
	var brake: bool=input.get("down",false) and not boost
	if touch_active:
		var pointer: Dictionary=analog.river
		var capture: int=int(pointer.get("capture",pointer.id))
		var delta: Vector2=pointer.delta
		if river_capture!=capture:
			river_capture=capture
			drag_start=x
			vx=0.0
			river_delta_origin=delta if river_rebase_capture==capture else Vector2.ZERO
			river_rebase_capture=-1
		var relative:=delta-river_delta_origin
		touch_target=drag_start+relative.x
		if pointer.has("origin"):
			var origin: Vector2=pointer.origin
			speed_factor=gesture_speed_at(relative.y,origin.y+river_delta_origin.y)
		else:
			speed_factor=gesture_speed(relative.y)
		brake_release_remaining=0.0
	elif river_capture>=0:
		# Stop fire immediately; retain a brief brake window to approach FUEL.
		river_capture=-1
		vx=0.0
		brake_release_remaining=BRAKE_RELEASE_HOLD if speed_factor<1.0 else 0.0
	if not touch_active:
		river_rebase_capture=-1
		if boost or brake:
			speed_factor=1.35 if boost else 0.7
			brake_release_remaining=0.0
		elif brake_release_remaining>0.0:
			brake_release_remaining=maxf(0.0,brake_release_remaining-dt)
		else:
			speed_factor=move_toward(speed_factor,1.0,1.5*dt)
		if analog.has("paddle"):
			# Preserve the previous model's analog input for legacy replay tools.
			var pointer: Dictionary=analog.paddle
			if drag_id!=pointer.id:
				drag_id=pointer.id
				drag_start=x
			direction=clampf((drag_start+float(pointer.delta.x)-x)/30,-1,1)
		else:
			drag_id=-999
	else:
		drag_id=-999
	var old_distance:=distance
	var old_player:=Vector2(x,distance)
	distance+=scroll_speed()*dt
	elapsed+=dt
	immune=maxf(0.0,immune-dt)
	bridge_effect=maxf(0.0,bridge_effect-dt)
	fire_cd=maxf(0.0,fire_cd-dt)
	if touch_active:
		var next_x:=move_toward(x,touch_target,0.85*W*dt)
		vx=(next_x-x)/dt
		x=next_x
	else:
		vx=move_toward(vx,direction*0.85*W,3.0*W*dt)
		x+=vx*dt
	if (touch_active or input.get("fire",false)) and fire_cd<=0.0 and shots.size()<12:
		shots.append({"pos":Vector2(x,Y-12)})
		fire_cd=0.24
		presentation_event.emit("shot",Vector2(x,distance+12.0))
	if _resolve_world(old_player,Vector2(x,distance),old_distance,dt):
		return lose("fuel" if energy<=0.0 else "collision")
	if distance>=length:
		if not bridge_destroyed:
			return lose("bridge")
		var old_x:=x
		var old_energy:=energy
		var carry:=river_capture
		sector+=1
		presentation_event.emit("checkpoint",Vector2(x,distance))
		generate_sector(rng,180.0)
		x=old_x
		energy=old_energy
		river_rebase_capture=carry
	return {}
