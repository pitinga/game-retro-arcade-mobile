extends RefCounted
## Original modular pixel atlas; all world positions come from the R3 model.
const Atlas=preload("res://assets/river-shooter/atlas.svg")
const Water=preload("res://assets/river-shooter/water.svg")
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
	var value: String="%06d"%mini(score,999999)
	for i in range(value.length()):
		var glyph: String=DIGITS[int(value.substr(i,1))]
		for bit in range(15):
			if glyph.substr(bit,1)=="1":
				c.draw_rect(Rect2(11.0+i*12.0+float(bit%3)*3.0,29.0+floorf(float(bit)/3.0)*3.0,3,3),GOLD)
	# Scores beyond six digits retain their true value, using the compact font.
	if score>999999:
		c.draw_rect(Rect2(8,27,90,22),INK)
		_text(c,Vector2(10,44),str(score),13,GOLD)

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
	# Nested material ramps share the exact corridor edge. All offsets point inland.
	# Broad shaded grass, irregular mid-tone grass and sunlit near-bank material
	# are separate layers, so wide banks no longer read as one flat polygon.
	for side: int in [-1,1]:
		var bank_edge: PackedVector2Array=edge_left if side<0 else edge_right
		for band: int in [0,1,2]:
			var outer:=PackedVector2Array()
			for i in range(bank_edge.size()):
				var p: Vector2=bank_edge[i]
				var z: float=m.distance+River.Y-(p.y-64.0)
				var variation: float=sin(z*0.043+side)*3.0+sin(z*0.097)*2.0
				var width: float=28.0+variation*1.8 if band==0 else (16.0+variation if band==1 else 8.0+variation*0.5)
				outer.append(Vector2(clampf(p.x+side*width,0.0,360.0),p.y))
			outer.reverse()
			var ribbon:=bank_edge.duplicate()
			ribbon.append_array(outer)
			var shade: Color=Color("#527e37") if band==0 else (Color("#68943b") if band==1 else Color("#8aaa43"))
			c.draw_colored_polygon(ribbon,shade)
	# Sparse authored material patches fill only wider terrestrial areas.
	var patch_first:=floori((m.distance+River.Y-River.H)/28.0)
	for k in range(patch_first,patch_first+23):
		var z: float=k*28.0+float(posmod(k*19,13))
		var y: float=64.0+m.screen_y(z)
		if y<76.0 or y>628.0 or absf(z-m.geometry.bridge_z)<36.0:
			continue
		var lane: Vector2=m.corridor(z)
		for side: int in [-1,1]:
			var edge: float=lane.x+side*lane.y/2.0
			var width: float=edge if side<0 else 360.0-edge
			if width<42.0:
				continue
			var x: float=edge+side*(22.0+float(posmod(k*31+side*7,maxi(1,floori(width)-35))))
			var fits: bool=x>=14.0 and x<=346.0
			for dz: float in [-10.0,-5.0,0.0,5.0,10.0]:
				var sample: Vector2=m.corridor(z+dz)
				fits=fits and (x+14.0<=sample.x-sample.y/2.0 if side<0 else x-14.0>=sample.x+sample.y/2.0)
			if fits:
				sprite(c,"bank_patch",Vector2(x,y),Vector2(24,18))
	# Stable world-space material clusters: move with the terrain, not the screen grid.
	var material_first:=floori((m.distance+River.Y-River.H)/12.0)
	for k in range(material_first,material_first+50):
		var z: float=k*12.0+float(posmod(k*17,5))
		var sy: float=64.0+m.screen_y(z)
		if sy<67.0 or sy>637.0 or absf(z-m.geometry.bridge_z)<=32.0:
			continue
		var lane: Vector2=m.corridor(z)
		for side: int in [-1,1]:
			var edge: float=lane.x-lane.y/2.0 if side<0 else lane.x+lane.y/2.0
			var width: float=edge if side<0 else 360.0-edge
			var x: float=edge+side*(9.0+float(posmod(k*37+side*11,maxi(1,floori(width)-12))))
			var fits: bool=true
			for dz: float in [-3.0,0.0,3.0]:
				var sample: Vector2=m.corridor(z+dz)
				fits=fits and (x+3.0<sample.x-sample.y/2.0 if side<0 else x-3.0>sample.x+sample.y/2.0)
			if fits and x>=3.0 and x<=357.0:
				c.draw_rect(Rect2(x-2.0,sy-1.0,4,2),Color("#91b74b") if posmod(k,3)==0 else Color("#345c31"))
				c.draw_rect(Rect2(x-2.0,sy,2,1),Color("#c1d86d") if posmod(k,3)==0 else Color("#294e30"))
	# A narrow shoreline inside each bank leaves navigable water visually intact.
	var shore_left:=PackedVector2Array()
	var shore_right:=PackedVector2Array()
	for i in range(edge_left.size()):
		shore_left.append(edge_left[i]-Vector2(2,0))
		shore_right.append(edge_right[i]+Vector2(2,0))
	# Material layers follow the exact bank on the land side only.
	var inner_left:=PackedVector2Array()
	var inner_right:=PackedVector2Array()
	for i in range(edge_left.size()):
		var z: float=m.distance+River.Y-(edge_left[i].y-64.0)
		var offset: float=5.5+sin(z*0.13)*1.4
		inner_left.append(edge_left[i]-Vector2(offset,0))
		inner_right.append(edge_right[i]+Vector2(offset,0))
	c.draw_polyline(inner_left,Color("#a0b94c"),3)
	c.draw_polyline(inner_right,Color("#a0b94c"),3)
	c.draw_polyline(shore_left,SAND,3)
	c.draw_polyline(shore_right,SAND,3)
	c.draw_polyline(edge_left,Color("#f2d77b"),1)
	c.draw_polyline(edge_right,Color("#f2d77b"),1)
	# Stable shoreline stones/grass clusters, strictly inside land.
	for k in range(material_first,material_first+50):
		var z: float=k*12.0+float(posmod(k*17,5))
		var y: float=64.0+m.screen_y(z)
		if y<70.0 or y>634.0 or absf(z-m.geometry.bridge_z)<36.0:
			continue
		var lane: Vector2=m.corridor(z)
		for side: int in [-1,1]:
			var edge: float=lane.x+side*lane.y/2.0
			var x: float=edge+side*(8.0+float(posmod(k*13+side*7,5)))
			var fits: bool=x>=4.0 and x<=356.0
			for dz: float in [-4.0,0.0,4.0]:
				var sample: Vector2=m.corridor(z+dz)
				fits=fits and (x+4.0<=sample.x-sample.y/2.0 if side<0 else x-4.0>=sample.x+sample.y/2.0)
			if fits:
				sprite(c,"rock" if posmod(k+side,4)==0 else "grass",Vector2(x,y),Vector2(7,7))
	if il.size()>=2:
		var perimeter:=il.duplicate()
		var reversed:=ir.duplicate()
		reversed.reverse()
		perimeter.append_array(reversed)
		c.draw_colored_polygon(perimeter,LAND)
		c.draw_polyline(il,SAND,2)
		c.draw_polyline(ir,SAND,2)
	# Sparse, stable world-space decoration; never on a road or in a water lane.
	var first:=floori((m.distance+River.Y-River.H)/32.0)
	for index in range(first,first+20):
		var z: float=index*32.0+float(posmod(index*29+m.sector*13,23))
		if absf(z-m.geometry.bridge_z)<32.0:
			continue
		var sy: float=64+m.screen_y(z)
		if sy<78 or sy>626:
			continue
		var lane: Vector2=m.corridor(z)
		var island: Vector2=m.geometry.island_at(z)
		for side: int in [-1,1]:
			var bank: float=lane.x-lane.y/2.0 if side<0 else River.W-lane.x-lane.y/2.0
			var inset: float=minf(bank/2.0,12.0+float(posmod(index*11+side*5,9)))
			var px: float=bank-inset if side<0 else River.W-bank+inset
			var large: bool=posmod(index*7+side*3+m.sector,4)<2
			var name: String=("tree_alt" if posmod(index+side,3)==0 else "tree") if large else ("rock_alt" if posmod(index+side,5)==0 else "grass")
			var extent:=Vector2(18,20) if name=="tree_alt" else (Vector2(15,20) if name=="tree" else Vector2(10,9))
			if bank<extent.x+4.0:
				continue
			var fits: bool=true
			for dz: float in [-extent.y/2.0,0.0,extent.y/2.0]:
				var sample: Vector2=m.corridor(z+dz)
				fits=fits and (px+extent.x/2.0+2.0<=sample.x-sample.y/2.0 if side<0 else px-extent.x/2.0-2.0>=sample.x+sample.y/2.0)
			if fits:
				sprite(c,name,Vector2(px,sy),extent)
		if island.y>=30.0 and posmod(index,2)==0:
			var fits: bool=true
			for dz: float in [-10.0,10.0]:
				var sample: Vector2=m.geometry.island_at(z+dz)
				fits=fits and absf(sample.x-island.x)+8.0<=sample.y/2.0
			if fits:
				sprite(c,"tree",Vector2(island.x,sy),Vector2(12,19))

func _road(c: CanvasItem,m: RefCounted,world: Rect2,is_span: bool) -> void:
	var full:=Rect2(world.position.x,64+m.screen_y(world.end.y),world.size.x,world.size.y)
	var r:=full.intersection(FIELD)
	if not r.has_area():
		return
	c.draw_rect(r,Color("#83939b") if is_span else Color("#626a6f"))
	for dy: float in [0.0,20.0]:
		var edge:=Rect2(full.position+Vector2(0,dy),Vector2(full.size.x,4)).intersection(FIELD)
		if edge.has_area():
			c.draw_rect(edge,Color("#c7d1d3") if is_span else Color("#9ca6a4"))
	# Lane stripe uses one global phase; land remains identical after destruction.
	for px in range(floori(full.position.x/18.0)*18,ceili(full.end.x),18):
		var mark:=Rect2(float(px)+3.0,full.position.y+11.0,8.0,2.0).intersection(r)
		if mark.has_area():
			c.draw_rect(mark,Color("#f4ca54"))
	if is_span:
		# Highlight and shadow define the steel deck thickness within the span.
		for dy: float in [2.0,19.0]:
			var bevel:=Rect2(full.position+Vector2(0,dy),Vector2(full.size.x,2.0)).intersection(r)
			if bevel.has_area():
				c.draw_rect(bevel,Color("#e1e6df") if dy<10.0 else Color("#364b55"))
		# Steel deck material and diagonal truss bays, clipped to the existing span.
		for px in range(ceili(full.position.x)+3,floori(full.end.x)-10,12):
			var bay:=Rect2(float(px),full.position.y+7,10,2).intersection(r)
			if bay.has_area():
				c.draw_rect(bay,Color("#a6b9bd"))
			var lower:=Rect2(float(px)+4,full.position.y+15,6,2).intersection(r)
			if lower.has_area():
				c.draw_rect(lower,Color("#50636d"))
		# Distinct steel deck and transverse joints; no change to land road pixels.
		for dy: float in [4.0,18.0]:
			var rail:=Rect2(full.position+Vector2(0,dy),Vector2(full.size.x,2)).intersection(r)
			if rail.has_area():
				c.draw_rect(rail,Color("#afbdc0"))
		for px in range(ceili(full.position.x)+12,floori(full.end.x),24):
			var joint:=Rect2(Vector2(px,full.position.y+6),Vector2(1,12)).intersection(r)
			if joint.has_area():
				c.draw_rect(joint,Color("#40545b"))
		for px in range(ceili(full.position.x)+5, floori(full.end.x),12):
			for dy: float in [1.0,21.0]:
				var bolt:=Rect2(float(px),full.position.y+dy,2,2).intersection(r)
				if bolt.has_area():
					c.draw_rect(bolt,Color("#f2f2db"))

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

func draw(c: CanvasItem,m: RefCounted,reduced: bool,fx: Array[Dictionary],portuguese: bool,refueling: bool) -> void:
	# Tile is anchored to world distance, not elapsed real time; pause is static.
	c.draw_texture_rect_region(Water,FIELD,Rect2(0,fposmod(-m.distance,WATER_TILE),360,576),Color.WHITE,false,false)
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
			if not reduced and p.y+23.0<640.0:
				var wake_color:=Color(0.57,0.81,0.86,0.36)
				c.draw_line(p+Vector2(-4,17),p+Vector2(-8,23),wake_color,1)
				c.draw_line(p+Vector2(4,17),p+Vector2(8,23),wake_color,1)
		elif o.kind=="helicopter":
			var frame:=0 if reduced else posmod(floori(m.elapsed*12.0),3)
			sprite(c,"heli%d"%frame,p,half*2)
		elif o.kind=="jet":
			sprite(c,"jet" if float(o.side)>0.0 else "jet_left",p,half*2)
	for shot: Dictionary in m.shots:
		sprite(c,"shot",Vector2(shot.pos)+Vector2(0,64),Vector2(4,10))
	var plane:=Vector2(m.x,River.Y+64)
	var bank: String="plane" if reduced or absf(m.vx)<30.0 else ("plane_left" if m.vx<0.0 else "plane_right")
	# Compact decorative 32x32 silhouette; collision model unchanged.
	if not reduced:
		var flame: float=12.0+floorf(fposmod(m.elapsed*24.0,3.0))*2.0
		for side: int in [-1,1]:
			sprite(c,"thrust",plane+Vector2(side*3.0,17),Vector2(4,flame))
	sprite(c,bank,plane,AIRCRAFT_EXTENT)
	if m.immune>0.0:
		c.draw_arc(plane,18,0,TAU,24,Color("#a9d9d3"),1)
	for event: Dictionary in fx:
		var p: Vector2=event.point
		if not event.screen:
			p.y=64+m.screen_y(p.y)
		var phase: float=clampf(float(event.age)/float(event.duration),0.0,0.999)
		var frame:=0 if reduced else floori(phase*3.0)
		var extent: float=24.0 if reduced else (32.0 if event.kind=="bridge" else 24.0)
		sprite(c,"blast%d"%frame,p,Vector2.ONE*extent,FIELD,Color(1,1,1,1.0-phase*0.55))
	# Bridge flash is decorative and centered on the removed span, never opaque.
	if m.bridge_destroyed and m.bridge_effect>0.0 and fx.is_empty() and not reduced:
		var center: Vector2=m.bridge_center()
		var p:=Vector2(center.x,64+m.screen_y(center.y))
		sprite(c,"blast1",p,Vector2(24,24),FIELD,Color(1,1,1,0.6))
	_hud(c,m,portuguese,refueling)

func _hud(c: CanvasItem,m: RefCounted,_pt: bool,refueling: bool) -> void:
	c.draw_rect(Rect2(0,0,360,64),INK)
	c.draw_rect(Rect2(5,5,92,54),Color("#162b3c"))
	c.draw_rect(Rect2(100,5,86,54),Color("#162b3c"))
	c.draw_rect(Rect2(189,5,100,54),Color("#162b3c"))
	for panel: Rect2 in [Rect2(5,5,92,54),Rect2(100,5,86,54),Rect2(189,5,100,54)]:
		c.draw_rect(Rect2(panel.position,Vector2(panel.size.x,1)),Color("#708d9b"))
		c.draw_rect(Rect2(panel.position+Vector2(0,panel.size.y-1),Vector2(panel.size.x,1)),Color("#263e4b"))
	_score(c,m.score)
	for i in range(mini(m.lives,5)):
		sprite(c,"plane",Vector2(110+i*15,38),Vector2(12,16),Rect2(100,5,86,54))
	c.draw_rect(Rect2(194,27,90,18),Color("#384a59"))
	var amount: float=clampf(float(m.energy)/100.0,0.0,1.0)
	var color:=Color("#de604c") if m.energy<=25.0 else (Color("#9fdab1") if refueling else GOLD)
	c.draw_rect(Rect2(196,29,86.0*amount,14),color)
	if amount>0.0:
		c.draw_rect(Rect2(196,29,86.0*amount,2),Color(1.0,1.0,1.0,0.4))
	for mark in [0.125,0.25,0.375,0.5,0.625,0.75,0.875]:
		c.draw_line(Vector2(196+86*mark,29),Vector2(196+86*mark,43),INK,1)
	c.draw_line(Vector2(0,63),Vector2(360,63),Color("#bbac77"),1)
