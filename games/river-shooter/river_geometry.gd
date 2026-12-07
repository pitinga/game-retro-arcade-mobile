extends RefCounted
## R3 world-space geometry. No render nodes, no gameplay RNG mutation.
## x grows right; z grows forward. A Vector2 interval stores inclusive x endpoints.
const W: float=360.0
const SEG: float=154.6666666667
const MIN_BANK: float=8.0
const OPEN_MIN: float=306.0
const OPEN_MAX: float=328.0
const BRIDGE_WIDTH: float=144.0
const ROAD_HALF: float=12.0
const APPROACH: float=148.0
const FORK_HALF: float=144.0
const ISLAND_WIDTH: float=52.0
var centers: Array[float]=[]
var widths: Array[float]=[]
var length: float=0.0
var bridge_z: float=0.0
var bridge_center: float=180.0
var fork_z: float=-1.0

func generate(seed_value: int,sector_index: int,start_center: float=180.0) -> void:
	var rng:=RandomNumberGenerator.new()
	rng.seed=seed_value
	var count:=rng.randi_range(12,18)
	length=count*SEG
	centers.clear()
	widths.clear()
	for i in range(count+4):
		var width:=rng.randf_range(OPEN_MIN,OPEN_MAX)
		var margin:=W/2.0-width/2.0-MIN_BANK
		var center:=clampf(start_center if i==0 else centers[i-1]+rng.randf_range(-12.0,12.0),W/2.0-margin,W/2.0+margin)
		widths.append(width)
		centers.append(center)
	# A symmetric approach and a continuous neutral sector seam.
	for index: int in [0,count-2,count-1,count,count+1,count+2,count+3]:
		centers[index]=180.0
		widths[index]=320.0
	bridge_z=length-SEG
	bridge_center=180.0
	fork_z=length*0.5 if sector_index>=3 else -1.0

func _base_lane(z: float) -> Vector2:
	var pos:=clampf(z/SEG,0.0,float(centers.size()-1))
	var i:=mini(floori(pos),centers.size()-2)
	var t:=smoothstep(0.0,1.0,pos-float(i))
	return Vector2(lerpf(centers[i],centers[i+1],t),lerpf(widths[i],widths[i+1],t))

func outer_at(z: float) -> Vector2:
	var lane:=_base_lane(z)
	var blend:=1.0-smoothstep(ROAD_HALF,APPROACH,absf(z-bridge_z))
	# Symmetric, flat-sided span at the road; taper both banks into it.
	return Vector2(lerpf(lane.x,bridge_center,blend),lerpf(lane.y,BRIDGE_WIDTH,blend))

func island_at(z: float) -> Vector2:
	var lane:=outer_at(z)
	if fork_z<0.0:
		return Vector2(lane.x,0.0)
	var blend:=1.0-smoothstep(0.0,FORK_HALF,absf(z-fork_z))
	return Vector2(lane.x,ISLAND_WIDTH*blend)

func water_at(z: float) -> Array[Vector2]:
	var lane:=outer_at(z)
	var island:=island_at(z)
	var left:=lane.x-lane.y/2.0
	var right:=lane.x+lane.y/2.0
	if island.y<=0.0:
		return [Vector2(left,right)]
	return [Vector2(left,island.x-island.y/2.0),Vector2(island.x+island.y/2.0,right)]

func flight_at(z: float,clearance: float) -> Array[Vector2]:
	var allowed: Array[Vector2]=[]
	for interval: Vector2 in water_at(z):
		if interval.y-interval.x>=2.0*clearance:
			allowed.append(Vector2(interval.x+clearance,interval.y-clearance))
	return allowed

# All three rectangles use the same immutable geometry. Destruction affects
# only the span, never these coordinates or the land roads.
func bridge_span() -> Rect2:
	return Rect2(bridge_center-BRIDGE_WIDTH/2.0,bridge_z-ROAD_HALF,BRIDGE_WIDTH,ROAD_HALF*2.0)

func land_roads() -> Array[Rect2]:
	var span:=bridge_span()
	return [Rect2(0.0,span.position.y,span.position.x,span.size.y),Rect2(span.end.x,span.position.y,W-span.end.x,span.size.y)]
