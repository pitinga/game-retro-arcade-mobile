extends RefCounted
## Original modular pixel atlas; all world positions come from the R3 model.
const Atlas=preload("res://assets/river-shooter/atlas.svg")
const Water=preload("res://assets/river-shooter/water.svg")
const WaterReflections=preload("res://assets/river-shooter/water-reflections.svg")
const Effects=preload("res://assets/river-shooter/effects.svg")
const Scenery=preload("res://assets/river-shooter/scenery.svg")
const REFLECTION_TILE:=768.0
const SCENERY_NAMES: Array[String]=["oak","pine","stone","grass","shrub","patch"]
const BridgeDeck=preload("res://assets/river-shooter/bridge-deck.svg")
const BRIDGE_MODULE:=Vector2(12,24)
const River=preload("res://games/river-shooter/model.gd")
const FIELD:=Rect2(0,64,360,576)
const FRAMES: Dictionary={
	"plane":Rect2(0,0,16,16),"plane_left":Rect2(18,0,16,16),"plane_right":Rect2(36,0,16,16),
	"boat":Rect2(54,0,11,18),"heli0":Rect2(68,0,16,10),"heli1":Rect2(86,0,16,10),"heli2":Rect2(104,0,16,10),
	"jet":Rect2(0,20,18,10),"jet_left":Rect2(20,20,18,10),"fuel":Rect2(42,20,18,38),
	"tree":Rect2(64,20,8,13),"rock":Rect2(76,20,8,8),"grass":Rect2(88,20,6,6),
	"tree_alt":Rect2(96,20,12,13),"rock_alt":Rect2(110,20,12,8),"bank_patch":Rect2(96,36,24,18),
	"blast0":Rect2(0,64,16,16),"blast1":Rect2(18,64,16,16),"blast2":Rect2(36,64,16,16),
	"shot":Rect2(54,64,4,5),"thrust":Rect2(60,64,4,8)}
const DIGITS: Array[String]=["111101101101111","010110010010111","111001111100111","111001111001111","101101111001001","111100111001111","111100111101111","111001010010010","111101111101111","111101111001111"]
const SAND:=Color("#d6b657")
const LAND:=Color("#416f36")
const LIGHT:=Color("#92b45e")
const DARK:=Color("#355c39")
const INK:=Color("#0c1823")
const GOLD:=Color("#ffe24b")
const WATER_TILE:=512.0
const AIRCRAFT_EXTENT:=Vector2(32,32)
const WHITE:=Color("#f4f5ed")

func sprite(c: CanvasItem,name: String,center: Vector2,extent: Vector2,clip: Rect2=FIELD,tint: Color=Color.WHITE) -> void:
	var src: Rect2=FRAMES[name]
	var dst:=Rect2((center-extent/2.0).round(),extent)
	var clipped:=dst.intersection(clip)
	if not clipped.has_area():
		return
	var ratio:=src.size/dst.size
	var region:=Rect2((src.position+(clipped.position-dst.position)*ratio)*2.0,clipped.size*ratio*2.0)
	c.draw_texture_rect_region(Atlas,clipped,region,tint)

func _text(c: CanvasItem,p: Vector2,s: String,size: int,color: Color=WHITE) -> void:
	c.draw_string(ThemeDB.fallback_font,p,s,HORIZONTAL_ALIGNMENT_LEFT,-1,size,color)

func _score(c: CanvasItem,score: int) -> void:
	var value: String="%06d"%maxi(score,0)
	# Preserve original pixel digits at normal scores; fit full values, never truncate.
	var unit: float=minf(3.0, floorf(82.0/(float(value.length())*4.0-1.0)))
	if unit>=2.0:
		for i in range(value.length()):
			var glyph: String=DIGITS[int(value.substr(i,1))]
			for bit in range(15):
				if glyph.substr(bit,1)=="1":
					var x: float=10.0+float(i*4+bit%3)*unit
					var y: float=34.0-floorf(5.0*unit/2.0)+floorf(float(bit)/3.0)*unit
					c.draw_rect(Rect2(x,y+5.0,unit,unit),GOLD)
	else:
		var font:=ThemeDB.fallback_font
		var size: int=15
		while size>8 and font.get_string_size(value,HORIZONTAL_ALIGNMENT_LEFT,-1,size).x>82.0:
			size-=1
		if font.get_string_size(value,HORIZONTAL_ALIGNMENT_LEFT,-1,size).x<=82.0:
			_text(c,Vector2(10,44),value,size,GOLD)
		else:
			var middle: int=ceili(value.length()/2.0)
			_text(c,Vector2(10,34),value.substr(0,middle),12,GOLD)
			_text(c,Vector2(10,50),value.substr(middle),12,GOLD)

# Explicit source wrapping, anchored to world distance, never wall-clock time.
func _water_layer(c: CanvasItem,texture: Texture2D,distance: float,period: float) -> void:
	var offset: float=fposmod(-floorf(distance),period)
	var remaining: float=FIELD.size.y
	var y: float=FIELD.position.y
	while remaining>0.0:
		var height: float=minf(remaining,period-offset)
		c.draw_texture_rect_region(texture,Rect2(0,y,FIELD.size.x,height),Rect2(0,offset,FIELD.size.x,height),Color.WHITE,false,true)
		remaining-=height
		y+=height
		offset=0.0

func _water(c: CanvasItem,distance: float) -> void:
	_water_layer(c,Water,distance,WATER_TILE)
	_water_layer(c,WaterReflections,distance,REFLECTION_TILE)

func scenery_sprite(c: CanvasItem,name: String,center: Vector2,extent: Vector2) -> void:
	var index: int=SCENERY_NAMES.find(name)
	if index<0:
		return
	var dst:=Rect2((center-extent/2.0).round(),extent)
	var visible:=dst.intersection(FIELD)
	if not visible.has_area():
		return
	var ratio:=Vector2(16,20)/extent
	var region:=Rect2((Vector2(index*16,0)+(visible.position-dst.position)*ratio)*2.0,visible.size*ratio*2.0)
	c.draw_texture_rect_region(Scenery,visible,region)

# Check padded footprint at endpoints and <=4u samples. Side 0 = island.
static func scenery_fits(m: RefCounted,x: float,z: float,extent: Vector2,side: int) -> bool:
	var half: Vector2=extent/2.0+Vector2(2,2)
	if x-half.x<0.0 or x+half.x>360.0 or absf(z-m.geometry.bridge_z)<half.y+16.0:
		return false
	var samples: int=maxi(1,ceili(half.y*2.0/4.0))
	for i in range(samples+1):
		var world_z: float=z-half.y+2.0*half.y*float(i)/float(samples)
		if side==0:
			var island: Vector2=m.geometry.island_at(world_z)
			if island.y<=0.0 or x-half.x<island.x-island.y/2.0 or x+half.x>island.x+island.y/2.0:
				return false
		else:
			var lane: Vector2=m.corridor(world_z)
			if (side<0 and x+half.x>lane.x-lane.y/2.0) or (side>0 and x-half.x<lane.x+lane.y/2.0):
				return false
	return true

func _bank_band(c: CanvasItem,edge: PackedVector2Array,waves: PackedFloat64Array,side: int,width: float,variation: float,shade: Color) -> void:
	var inland:=PackedVector2Array()
	for i in range(edge.size()):
		var p: Vector2=edge[i]
		var w: float=maxf(0.5,width+variation*waves[i])
		inland.append(Vector2(clampf(p.x+side*w,0.0,360.0),p.y))
	inland.reverse()
	var ribbon:=edge.duplicate()
	ribbon.append_array(inland)
	c.draw_colored_polygon(ribbon,shade)

func _island_band(c: CanvasItem,left: PackedVector2Array,right: PackedVector2Array,inset: float,shade: Color) -> void:
	var a:=PackedVector2Array()
	var b:=PackedVector2Array()
	for i in range(left.size()):
		var d: float=minf(inset,(right[i].x-left[i].x)*0.44)
		a.append(left[i]+Vector2(d,0))
		b.append(right[i]-Vector2(d,0))
	b.reverse()
	a.append_array(b)
	if a.size()>=4:
		c.draw_colored_polygon(a,shade)

func _land(c: CanvasItem,m: RefCounted) -> void:
	var left:=PackedVector2Array([Vector2(0,64)])
	var right:=PackedVector2Array([Vector2(360,64)])
	var edge_left:=PackedVector2Array()
	var edge_right:=PackedVector2Array()
	var il:=PackedVector2Array()
	var ir:=PackedVector2Array()
	for sy in range(0,577,4):
		var z: float=m.distance+River.Y-float(sy)
		var lane: Vector2=m.corridor(z)
		var a:=Vector2(lane.x-lane.y/2.0,64+sy)
		var b:=Vector2(lane.x+lane.y/2.0,64+sy)
		left.append(a)
		right.append(b)
		edge_left.append(a)
		edge_right.append(b)
		var island: Vector2=m.geometry.island_at(z)
		if island.y>0.0:
			il.append(Vector2(island.x-island.y/2.0,64+sy))
			ir.append(Vector2(island.x+island.y/2.0,64+sy))
	left.append(Vector2(0,640))
	right.append(Vector2(360,640))
	c.draw_colored_polygon(left,LAND)
	c.draw_colored_polygon(right,LAND)
	for side: int in [-1,1]:
		var edge: PackedVector2Array=edge_left if side<0 else edge_right
		# Identical world-space wave shared by all five ribbons; retain float64 precision.
		var waves:=PackedFloat64Array()
		waves.resize(edge.size())
		for i in range(edge.size()):
			var z: float=m.distance+River.Y-(edge[i].y-64.0)
			waves[i]=sin(z*0.043+side)+0.5*sin(z*0.097)
		_bank_band(c,edge,waves,side,31.0,3.0,Color("#527e37"))
		_bank_band(c,edge,waves,side,17.0,2.2,Color("#68943b"))
		_bank_band(c,edge,waves,side,8.0,1.4,Color("#8aaa43"))
		_bank_band(c,edge,waves,side,3.5,0.65,SAND)
		_bank_band(c,edge,waves,side,1.0,0.2,Color("#f2d77b"))
	if il.size()>=2:
		_island_band(c,il,ir,0.0,Color("#f2d77b"))
		_island_band(c,il,ir,1.0,SAND)
		_island_band(c,il,ir,3.5,Color("#8aaa43"))
		_island_band(c,il,ir,7.0,Color("#68943b"))
		_island_band(c,il,ir,13.0,LAND)
	var first: int=floori((m.distance+River.Y-River.H)/28.0)
	for k in range(first,first+23):
		var z: float=k*28.0+float(posmod(k*19,13))
		var y: float=64.0+m.screen_y(z)
		if y<74.0 or y>630.0:
			continue
		var lane: Vector2=m.corridor(z)
		for side: int in [-1,1]:
			var edge: float=lane.x+side*lane.y/2.0
			var width: float=edge if side<0 else 360.0-edge
			if width<40.0:
				continue
			var x: float=edge+side*(22.0+float(posmod(k*31+side*7,maxi(1,floori(width)-35))))
			if scenery_fits(m,x,z,Vector2(22,16),side):
				scenery_sprite(c,"patch",Vector2(x,y),Vector2(22,16))
		var island: Vector2=m.geometry.island_at(z)
		if island.y>=28.0 and scenery_fits(m,island.x,z,Vector2(18,13),0):
			scenery_sprite(c,"patch",Vector2(island.x,y),Vector2(18,13))
	first=floori((m.distance+River.Y-River.H)/18.0)
	for k in range(first,first+34):
		var z: float=k*18.0+float(posmod(k*17,7))
		var y: float=64.0+m.screen_y(z)
		if y<70.0 or y>634.0:
			continue
		var lane: Vector2=m.corridor(z)
		for side: int in [-1,1]:
			var x: float=lane.x+side*(lane.y/2.0+9.0+float(posmod(k*13+side*7,5)))
			if scenery_fits(m,x,z,Vector2(9,9),side):
				scenery_sprite(c,"stone" if posmod(k+side,5)==0 else "grass",Vector2(x,y),Vector2(9,9))
	first=floori((m.distance+River.Y-River.H)/40.0)
	for k in range(first,first+17):
		var z: float=k*40.0+float(posmod(k*29+m.sector*13,27))
		var y: float=64.0+m.screen_y(z)
		if y<78.0 or y>626.0:
			continue
		var lane: Vector2=m.corridor(z)
		for side: int in [-1,1]:
			var edge: float=lane.x+side*lane.y/2.0
			var width: float=edge if side<0 else 360.0-edge
			var x: float=edge+side*minf(width/2.0,14.0+float(posmod(k*11+side*5,9)))
			var choice: int=posmod(k*7+side*3+m.sector,5)
			var name: String=["oak","pine","oak","shrub","stone"][choice]
			var extent:=Vector2(17,22) if choice<3 else Vector2(12,13)
			if scenery_fits(m,x,z,extent,side):
				scenery_sprite(c,name,Vector2(x,y),extent)
		var island: Vector2=m.geometry.island_at(z)
		var ix: float=island.x+float(posmod(k*7,9)-4)
		var name: String=["pine","oak","shrub"][posmod(k,3)]
		if island.y>=26.0 and scenery_fits(m,ix,z,Vector2(15,20),0):
			scenery_sprite(c,name,Vector2(ix,y),Vector2(15,20))

func _road(c: CanvasItem,m: RefCounted,world: Rect2,is_span: bool) -> void:
	var full:=Rect2(world.position.x,64+m.screen_y(world.end.y),world.size.x,world.size.y)
	var r:=full.intersection(FIELD)
	if not r.has_area():
		return
	if is_span:
		# Repeat original steel modules relative to the span origin, not screen phase.
		# Clip source and destination together; never paint beyond the actual bridge.
		for i in range(ceili(full.size.x/BRIDGE_MODULE.x)):
			var cell:=Rect2(full.position+Vector2(i*BRIDGE_MODULE.x,0),Vector2(BRIDGE_MODULE.x,full.size.y))
			var visible:=cell.intersection(r)
			if visible.has_area():
				var ratio:=BridgeDeck.get_size()/cell.size
				var src:=Rect2((visible.position-cell.position)*ratio,visible.size*ratio)
				c.draw_texture_rect_region(BridgeDeck,visible,src)
	else:
		c.draw_rect(r,Color("#626a6f"))
		for dy: float in [0.0,20.0]:
			var edge:=Rect2(full.position+Vector2(0,dy),Vector2(full.size.x,4)).intersection(FIELD)
			if edge.has_area():
				c.draw_rect(edge,Color("#9ca6a4"))
	# Lane stripe uses the same global phase on land and steel.
	for px in range(floori(full.position.x/18.0)*18,ceili(full.end.x),18):
		var mark:=Rect2(float(px)+3.0,full.position.y+11.0,8.0,2.0).intersection(r)
		if mark.has_area():
			c.draw_rect(mark,Color("#f4ca54"))

func _abutment(c: CanvasItem,m: RefCounted,road: Rect2,side: int) -> void:
	# Foundation is terrestrial and independent of bridge damage.
	var z: float=road.position.y-5.0
	var edge: float=road.end.x if side<0 else road.position.x
	var x: float=edge+side*22.0
	var fits: bool=x>=12.0 and x<=348.0
	for dz: float in [-7.0,0.0,7.0]:
		var lane: Vector2=m.corridor(z+dz)
		fits=fits and (x+11.0<=lane.x-lane.y/2.0 if side<0 else x-11.0>=lane.x+lane.y/2.0)
	if not fits:
		return
	var y: float=64.0+m.screen_y(z)
	var base:=Rect2(x-10.0,y-7.0,20,14).intersection(FIELD)
	if not base.has_area():
		return
	c.draw_rect(base,Color("#634329"))
	for part: Rect2 in [Rect2(x-8.0,y-6.0,16,10),Rect2(x-10.0,y+4.0,20,2),Rect2(x-8.0,y-6.0,16,2)]:
		var clipped:=part.intersection(FIELD)
		if clipped.has_area():
			c.draw_rect(clipped,Color("#db9b4e") if part.size.y>2.0 else Color("#ffe19a"))

	# Tiered footing details stay within the same terrestrial foundation.
	for part: Rect2 in [Rect2(x+5.0,y-4.0,3,8),Rect2(x-8.0,y+1.0,16,2),Rect2(x-10.0,y+6.0,20,1)]:
		var clipped:=part.intersection(base)
		if clipped.has_area():
			c.draw_rect(clipped,Color("#a26b36"))
	var lip:=Rect2(x-10.0,y-1.0,20,2).intersection(base)
	if lip.has_area():
		c.draw_rect(lip,Color("#efbb6c"))

func _fuel_ripples(c: CanvasItem,m: RefCounted) -> void:
	# Under terrain and roads, so the decoration never hides collision edges.
	for o: Dictionary in m.objects:
		if o.kind!="fuel" or m.consumed.has(o.id):
			continue
		var world: Vector2=m.enemy_pos(o,m.distance)
		var p:=Vector2(world.x,64.0+m.screen_y(world.y))
		if p.y<100.0 or p.y>604.0:
			continue
		for side: int in [-1,1]:
			for ring: int in [0,1]:
				var x: float=p.x+side*(20.0+ring*4.0)
				var points:=PackedVector2Array([Vector2(x-side*6.0,p.y-27),Vector2(x-side*2.0,p.y-19),Vector2(x,p.y-8),Vector2(x,p.y+8),Vector2(x-side*2.0,p.y+19),Vector2(x-side*6.0,p.y+27)])
				c.draw_polyline(points,Color(0.28,0.79,0.98,0.63 if ring==0 else 0.36),1)

# Presentation-only frames; preserve approved gameplay sprites and pivots.
static func bank_frame(vx: float,reduced: bool) -> String:
	return "plane" if reduced or absf(vx)<30.0 else ("plane_left" if vx<0.0 else "plane_right")

static func rotor_frame(elapsed: float,reduced: bool) -> int:
	return 0 if reduced else posmod(floori(elapsed*12.0),3)

static func effect_frame(phase: float,reduced: bool) -> int:
	return 1 if reduced else mini(3,floori(clampf(phase,0.0,0.999)*4.0))

func _burst(c: CanvasItem,frame: int,center: Vector2,extent: Vector2,clip: Rect2,alpha: float) -> void:
	var dst:=Rect2((center-extent/2.0).round(),extent)
	var visible:=dst.intersection(clip).intersection(FIELD)
	if not visible.has_area():
		return
	var ratio:=Vector2(16,16)/extent
	var src:=Rect2((Vector2(frame*18+1,1)+(visible.position-dst.position)*ratio)*2.0,visible.size*ratio*2.0)
	c.draw_texture_rect_region(Effects,visible,src,Color(1,1,1,alpha))

func _mark(c: CanvasItem,rect: Rect2,clip: Rect2,color: Color) -> void:
	var visible:=rect.intersection(clip).intersection(FIELD)
	if visible.has_area():
		c.draw_rect(visible,color)

func _wake(c: CanvasItem,p: Vector2,m: RefCounted) -> void:
	# Small fading foam streaks, entirely within the water lane and below hull.
	var phase: float=fposmod(m.elapsed*13.0,3.0)
	for i: int in [0,1,2]:
		var dy: float=18.0+i*4.0+phase
		var z: float=m.distance+River.Y-(p.y+dy-64.0)
		for side: int in [-1,1]:
			var x: float=p.x+side*(5.0+i*2.0)
			for lane: Vector2 in m.geometry.water_at(z):
				if x-2.0>=lane.x and x+2.0<=lane.y:
					_mark(c,Rect2(x-1.0,p.y+dy,3,1),FIELD,Color(0.55,0.80,0.89,0.43-i*0.11))
					break

func _feedback(c: CanvasItem,m: RefCounted,event: Dictionary,reduced: bool) -> void:
	var p: Vector2=event.point
	if not event.screen:
		p.y=64.0+m.screen_y(p.y)
	var phase: float=clampf(float(event.age)/maxf(0.001,float(event.duration)),0.0,0.999)
	var frame: int=effect_frame(phase,reduced)
	var alpha: float=0.72 if reduced else 0.94-phase*0.55
	match str(event.kind):
		"shot":
			if not reduced:
				_mark(c,Rect2(p.x-2.0,p.y-2.0,4,5),FIELD,Color(1.0,0.85,0.48,alpha))
		"impact":
			_burst(c,frame,p,Vector2.ONE*(20.0 if reduced else 20.0+phase*8.0),FIELD,alpha)
		"death":
			_burst(c,frame,p,Vector2.ONE*(24.0 if reduced else 26.0+phase*10.0),FIELD,alpha)
		"bridge":
			# Feedback may never paint on surviving land roads or abutments.
			var span: Rect2=m.geometry.bridge_span()
			var clip:=Rect2(span.position.x,64.0+m.screen_y(span.end.y),span.size.x,span.size.y).intersection(FIELD)
			if not clip.has_area() or not m.bridge_destroyed:
				return
			if reduced:
				_burst(c,frame,clip.get_center(),Vector2(20,20),clip,alpha)
			else:
				for i: int in [-1,0,1]:
					var offset: float=float(i)*(16.0+phase*20.0)
					var center:=Vector2(span.get_center().x+offset,p.y+float(i)*2.0)
					_burst(c,frame,center,Vector2(24,24),clip,alpha)
		"checkpoint":
			# Discrete cyan side brackets, no screen flash, text or camera shake.
			var reach: float=20.0 if reduced else 20.0+phase*8.0
			for side: int in [-1,1]:
				var x: float=p.x+side*reach
				var tint:=Color(0.55,0.91,0.83,alpha)
				_mark(c,Rect2(x-1.0,p.y-7.0,2,14),FIELD,tint)
				_mark(c,Rect2(x-3.0,p.y-7.0,6,2),FIELD,tint)
				_mark(c,Rect2(x-3.0,p.y+5.0,6,2),FIELD,tint)

func _refuel_feedback(c: CanvasItem,plane: Vector2,elapsed: float) -> void:
	var phase: float=fposmod(elapsed*2.0,1.0)
	for side: int in [-1,1]:
		var x: float=plane.x+side*(17.0+floorf(phase*3.0))
		var y: float=plane.y-9.0+floorf(phase*7.0)
		_mark(c,Rect2(x-1.0,y,2,10),FIELD,Color(0.45,0.91,0.76,0.50-phase*0.20))
		_mark(c,Rect2(x-3.0,y+4.0,6,2),FIELD,Color(0.45,0.91,0.76,0.50-phase*0.20))

func draw(c: CanvasItem,m: RefCounted,reduced: bool,fx: Array[Dictionary],portuguese: bool,refueling: bool) -> void:
	# Tile is anchored to world distance, not elapsed real time; pause is static.
	_water(c,m.distance)
	if not reduced:
		_fuel_ripples(c,m)
	_land(c,m)
	for road: Rect2 in m.geometry.land_roads():
		_abutment(c,m,road,-1 if road.position.x<180.0 else 1)
		_road(c,m,road,false)
	if not m.bridge_destroyed:
		_road(c,m,m.geometry.bridge_span(),true)
	for o: Dictionary in m.objects:
		if m.consumed.has(o.id):
			continue
		var world: Vector2=m.enemy_pos(o,m.distance)
		var p:=Vector2(world.x,64+m.screen_y(world.y))
		var half: Vector2=m.object_half(o)
		if not Rect2(p-half,half*2).intersects(FIELD):
			continue
		if o.kind=="fuel":
			sprite(c,"fuel",p,half*2)
		elif o.kind=="boat":
			sprite(c,"boat",p,half*2)
			if not reduced:
				_wake(c,p,m)
		elif o.kind=="helicopter":
			var frame: int=rotor_frame(m.elapsed,reduced)
			sprite(c,"heli%d"%frame,p,half*2)
		elif o.kind=="jet":
			sprite(c,"jet" if float(o.side)>0.0 else "jet_left",p,half*2)
	for shot: Dictionary in m.shots:
		sprite(c,"shot",Vector2(shot.pos)+Vector2(0,64),Vector2(4,10))
	var plane:=Vector2(m.x,River.Y+64)
	var bank: String=bank_frame(m.vx,reduced)
	# Compact decorative 32x32 silhouette; collision model unchanged.
	if not reduced:
		var flame: float=12.0+floorf(fposmod(m.elapsed*24.0,3.0))*2.0
		for side: int in [-1,1]:
			sprite(c,"thrust",plane+Vector2(side*3.0,17),Vector2(4,flame))
	sprite(c,bank,plane,AIRCRAFT_EXTENT)
	if m.immune>0.0:
		c.draw_arc(plane,18,0,TAU,24,Color("#a9d9d3"),1)
	if refueling and not reduced:
		_refuel_feedback(c,plane,m.elapsed)
	for event: Dictionary in fx:
		_feedback(c,m,event,reduced)
	_hud(c,m,portuguese,refueling)

func _hud(c: CanvasItem,m: RefCounted,_pt: bool,refueling: bool) -> void:
	c.draw_rect(Rect2(0,0,360,64),INK)
	var panels: Array[Rect2]=[Rect2(5,5,92,54),Rect2(100,5,86,54),Rect2(189,5,100,54)]
	for panel: Rect2 in panels:
		c.draw_rect(panel,Color("#10243d"))
		c.draw_rect(Rect2(panel.position+Vector2(2,2),Vector2(panel.size.x-4,19)),Color("#224668"))
		c.draw_rect(panel,Color("#729bbb"),false,2)
		c.draw_rect(Rect2(panel.position+Vector2(1,1),Vector2(panel.size.x-2,1)),Color("#8aa4a8"))
		c.draw_rect(Rect2(panel.position+Vector2(1,panel.size.y-3),Vector2(panel.size.x-2,2)),Color("#263e4b"))
	_score(c,m.score)
	for i in range(mini(m.lives,5)):
		sprite(c,"plane",Vector2(110+i*15,39),Vector2(12,16),panels[1])
	c.draw_rect(Rect2(194,25,90,17),Color("#0e1926"))
	c.draw_rect(Rect2(194,25,90,17),Color("#64818e"),false,1)
	var amount: float=clampf(float(m.energy)/100.0,0.0,1.0)
	var low: bool=m.energy<=25.0
	var color:=Color("#ff5149") if low else (Color("#9fdab1") if refueling else GOLD)
	if amount>0.0:
		c.draw_rect(Rect2(196,27,86.0*amount,13),color)
		c.draw_rect(Rect2(196,27,86.0*amount,2),Color(1.0,1.0,1.0,0.34))
	for mark: float in [0.125,0.25,0.375,0.5,0.625,0.75,0.875]:
		c.draw_line(Vector2(196+86*mark,27),Vector2(196+86*mark,40),INK,1)
	if low:
		c.draw_rect(panels[2],Color("#ff6b51"),false,2)
		c.draw_rect(Rect2(191,43,96,14),Color("#982b29"))
		# Compact fuel-pump pictogram, kept inside the HUD; status text remains native.
		c.draw_rect(Rect2(273,45,6,9),Color("#fff0de"))
		c.draw_rect(Rect2(274,46,4,3),Color("#982b29"))
		c.draw_line(Vector2(279,48),Vector2(282,49),Color("#fff0de"),1)
		c.draw_line(Vector2(282,49),Vector2(282,54),Color("#fff0de"),1)
	elif refueling:
		c.draw_rect(panels[2],Color("#9fdab1"),false,1)
	c.draw_line(Vector2(0,63),Vector2(360,63),Color("#bbac77"),1)
