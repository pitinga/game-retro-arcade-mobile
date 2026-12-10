extends RefCounted
## G01-specific native UI helpers. No gameplay, storage or commerce ownership.
const ThemeFactory=preload("res://app/arcade_theme.gd")
const Hero=preload("res://assets/river-shooter/card.svg")
const GOLD:=Color("#ffd46c")
const TutorialArt=preload("res://assets/river-shooter/ui-tutorial.svg")
const DefeatArt=preload("res://assets/river-shooter/ui-defeat.svg")
const RecordArt=preload("res://assets/river-shooter/ui-record.svg")
const Icons: Dictionary={"play":preload("res://assets/river-shooter/ui-play.svg"),"restart":preload("res://assets/river-shooter/ui-restart.svg"),"exit":preload("res://assets/river-shooter/ui-exit.svg"),"cancel":preload("res://assets/river-shooter/ui-cancel.svg")}
const TEXT:=Color("#f4f5ed")
const MUTED:=Color("#b7c9d4")
const INK:=Color("#101a2b")
const PANEL:=Color("#17263a")
const BORDER:=Color("#728b95")
static func label(parent: Control,value: String,sz: int=16,color: Color=TEXT,center: bool=false) -> Label:
	var node:=Label.new()
	node.text=value
	node.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
	node.horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER if center else HORIZONTAL_ALIGNMENT_LEFT
	node.add_theme_font_size_override("font_size",sz)
	node.add_theme_color_override("font_color",color)
	node.mouse_filter=Control.MOUSE_FILTER_IGNORE
	parent.add_child(node)
	return node

static func preview(parent: Control,height: float) -> TextureRect:
	var image:=TextureRect.new()
	image.texture=Hero
	image.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
	image.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	image.texture_filter=CanvasItem.TEXTURE_FILTER_NEAREST
	image.custom_minimum_size.y=height
	image.mouse_filter=Control.MOUSE_FILTER_IGNORE
	parent.add_child(image)
	return image

static func action(parent: Control,caption: String,callback: Callable,primary: bool=false) -> Button:
	var b:=Button.new()
	b.text=caption
	b.accessibility_name=caption
	b.custom_minimum_size.y=52
	b.size_flags_horizontal=Control.SIZE_EXPAND_FILL
	b.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
	b.add_theme_font_size_override("font_size",16)
	var fill:=Color("#f6cf70") if primary else PANEL
	var foreground:=INK if primary else TEXT
	for state: String in ["normal","hover","pressed"]:
		b.add_theme_stylebox_override(state,ThemeFactory.box(fill,Color("#fff1bc") if state!="normal" else BORDER))
	for state: String in ["font_color","font_hover_color","font_pressed_color","font_focus_color"]:
		b.add_theme_color_override(state,foreground)
	var focus:=ThemeFactory.box(Color.TRANSPARENT,Color("#78ead0"))
	focus.set_border_width_all(3)
	b.add_theme_stylebox_override("focus",focus)
	parent.add_child(b)
	b.pressed.connect(callback)
	return b

static func panel(parent: Control) -> VBoxContainer:
	var box:=PanelContainer.new()
	var style:=ThemeFactory.box(INK,BORDER)
	style.content_margin_left=14
	style.content_margin_right=14
	style.content_margin_top=12
	style.content_margin_bottom=12
	box.add_theme_stylebox_override("panel",style)
	parent.add_child(box)
	var content:=VBoxContainer.new()
	content.add_theme_constant_override("separation",8)
	box.add_child(content)
	return content

static func focus_loop(buttons: Array[Button]) -> void:
	for i in range(buttons.size()):
		var b: Button=buttons[i]
		var prev: Button=buttons[posmod(i-1,buttons.size())]
		var next: Button=buttons[(i+1)%buttons.size()]
		b.focus_neighbor_top=b.get_path_to(prev)
		b.focus_neighbor_bottom=b.get_path_to(next)
		b.focus_neighbor_left=b.get_path_to(prev)
		b.focus_neighbor_right=b.get_path_to(next)
		b.focus_previous=b.get_path_to(prev)
		b.focus_next=b.get_path_to(next)
	if not buttons.is_empty():
		buttons[0].grab_focus()

static func difficulty_name(level: String,pt: bool) -> String:
	match level:
		"easy": return "Fácil" if pt else "Easy"
		"hard": return "Difícil" if pt else "Hard"
	return "Normal"

# RV06-B session-only UI. Do not restyle the approved shared catalogue.
static func menu_art(parent: Control,kind: String) -> TextureRect:
	var image:=TextureRect.new()
	image.name="RiverMenuArt"
	image.texture=TutorialArt if kind=="intro" else (RecordArt if kind=="record" else DefeatArt)
	image.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
	image.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	image.custom_minimum_size.y=112 if kind=="intro" else 128
	image.mouse_filter=Control.MOUSE_FILTER_IGNORE
	parent.add_child(image)
	return image

static func arcade_title(parent: Control,value: String,sz: int,color: Color=GOLD) -> Label:
	var node:=label(parent,value,sz,color,true)
	var heavy:=FontVariation.new()
	heavy.base_font=node.get_theme_font("font")
	heavy.variation_embolden=1.1
	node.add_theme_font_override("font",heavy)
	node.add_theme_color_override("font_outline_color",Color("#080f20"))
	node.add_theme_constant_override("outline_size",5)
	node.add_theme_color_override("font_shadow_color",Color("#462a18"))
	node.add_theme_constant_override("shadow_offset_y",2)
	return node

static func modal_panel(parent: Control,record: bool=false) -> VBoxContainer:
	var content:=panel(parent)
	var frame: PanelContainer=content.get_parent() as PanelContainer
	var style:=ThemeFactory.box(Color("#0b1b32"),GOLD if record else Color("#80b8e5"))
	style.set_corner_radius_all(8)
	style.set_border_width_all(3)
	style.shadow_color=Color("#050b16")
	style.shadow_size=5
	style.shadow_offset=Vector2(0,4)
	style.content_margin_left=14
	style.content_margin_right=14
	style.content_margin_top=14
	style.content_margin_bottom=14
	frame.add_theme_stylebox_override("panel",style)
	content.add_theme_constant_override("separation",8)
	return content

static func modal_rule(parent: Control,accent: Color=GOLD) -> void:
	var line:=ColorRect.new()
	line.color=accent
	line.custom_minimum_size.y=2
	line.mouse_filter=Control.MOUSE_FILTER_IGNORE
	parent.add_child(line)

static func modal_line(parent: Control,value: String,warning: bool=false,compact: bool=false) -> Label:
	var row:=HBoxContainer.new()
	row.add_theme_constant_override("separation",8)
	row.mouse_filter=Control.MOUSE_FILTER_IGNORE
	parent.add_child(row)
	var marker:=ColorRect.new()
	marker.color=Color("#f0af86") if warning else Color("#648c9b")
	marker.custom_minimum_size=Vector2(3,0)
	marker.mouse_filter=Control.MOUSE_FILTER_IGNORE
	row.add_child(marker)
	var copy:=label(row,value,14 if compact else 15,TEXT)
	copy.size_flags_horizontal=Control.SIZE_EXPAND_FILL
	return copy

static func modal_action(parent: Control,caption: String,callback: Callable,primary: bool=false,warning: bool=false,icon_key: String="") -> Button:
	var b:=action(parent,caption,callback,false)
	var fill:=Color("#216337") if primary else Color("#174b83")
	var border:=Color("#a9e585") if primary else (Color("#e7a07e") if warning else Color("#a5d5f7"))
	if Icons.has(icon_key):
		b.icon=Icons[icon_key]
		b.add_theme_constant_override("icon_max_width",24)
		b.add_theme_constant_override("h_separation",10)
	for state: String in ["normal","hover","pressed"]:
		var shade: Color=fill.lightened(0.12) if state=="hover" else (fill.darkened(0.14) if state=="pressed" else fill)
		var style:=bevel(shade,border)
		b.add_theme_stylebox_override(state,style)
	for state: String in ["font_color","font_hover_color","font_pressed_color","font_focus_color"]:
		b.add_theme_color_override(state,TEXT)
	var heavy:=FontVariation.new()
	heavy.base_font=b.get_theme_font("font")
	heavy.variation_embolden=0.65
	b.add_theme_font_override("font",heavy)
	b.add_theme_color_override("font_outline_color",Color("#081729"))
	b.add_theme_constant_override("outline_size",3)
	var disabled:=ThemeFactory.box(Color("#293745"),Color("#647582"))
	b.add_theme_stylebox_override("disabled",disabled)
	b.add_theme_color_override("font_disabled_color",MUTED)
	return b

static func style_pause(b: Button) -> void:
	for state: String in ["normal","hover","pressed","disabled"]:
		var fill:=Color("#172e41") if state=="normal" else (Color("#28495d") if state=="hover" else Color("#142235"))
		var style:=ThemeFactory.box(fill,Color("#a6bbc4") if state=="normal" else GOLD)
		style.set_corner_radius_all(7)
		style.content_margin_left=0
		style.content_margin_right=0
		style.content_margin_top=0
		style.content_margin_bottom=0
		b.add_theme_stylebox_override(state,style)
	for state: String in ["font_color","font_hover_color","font_pressed_color","font_focus_color"]:
		b.add_theme_color_override(state,TEXT)
	var focus:=ThemeFactory.box(Color.TRANSPARENT,Color("#78ead0"))
	focus.set_border_width_all(3)
	b.add_theme_stylebox_override("focus",focus)

# Nine-slice gradient keeps the original button bounds and native focus overlay.
static func bevel(fill: Color,border: Color) -> StyleBoxTexture:
	var img:=Image.create_empty(24,24,false,Image.FORMAT_RGBA8)
	for y in range(24):
		for x in range(24):
			var edge: int=mini(mini(x,23-x),mini(y,23-y))
			var color: Color=fill.lightened(0.30).lerp(fill.darkened(0.32),float(y)/23.0)
			if edge==0:
				color=border.darkened(0.48)
			elif edge==1:
				color=border if y<20 else border.darkened(0.32)
			elif y==2:
				color=border.lightened(0.15)
			elif y>=20:
				color=fill.darkened(0.48)
			if (x<2 or x>21) and (y<2 or y>21):
				color=Color.TRANSPARENT
			img.set_pixel(x,y,color)
	var style:=StyleBoxTexture.new()
	style.texture=ImageTexture.create_from_image(img)
	for side: int in [SIDE_LEFT,SIDE_TOP,SIDE_RIGHT,SIDE_BOTTOM]:
		style.set_texture_margin(side,4)
		style.set_content_margin(side,8 if side in [SIDE_TOP,SIDE_BOTTOM] else 10)
	return style

static func fuel_warning(parent: Control) -> Label:
	var node:=Label.new()
	node.name="RiverFuelWarning"
	node.mouse_filter=Control.MOUSE_FILTER_IGNORE
	node.focus_mode=Control.FOCUS_NONE
	node.horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
	node.vertical_alignment=VERTICAL_ALIGNMENT_CENTER
	node.add_theme_font_size_override("font_size",20)
	node.add_theme_color_override("font_color",Color.WHITE)
	node.add_theme_color_override("font_outline_color",Color("#3d0d10"))
	node.add_theme_constant_override("outline_size",3)
	node.add_theme_stylebox_override("normal",reference_gloss(Color("#bd1308"),Color("#ffab36")))
	var icon:=TextureRect.new()
	icon.texture=preload("res://assets/river-shooter/ui-fuel-warning.svg")
	icon.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.mouse_filter=Control.MOUSE_FILTER_IGNORE
	icon.position=Vector2(18,14)
	icon.size=Vector2(34,38)
	node.add_child(icon)
	node.hide()
	parent.add_child(node)
	return node

# R1-specific presentation: no shared catalogue styles or gameplay ownership.
static func reference_panel(parent: Control,kind: String) -> VBoxContainer:
	var frame:=PanelContainer.new()
	var style:=ThemeFactory.box(Color("#061521"),Color("#667c8a") if kind=="pause" else Color("#26394a"))
	style.set_corner_radius_all(9)
	style.set_border_width_all(2)
	for side: int in [SIDE_LEFT,SIDE_TOP,SIDE_RIGHT,SIDE_BOTTOM]:
		style.set_content_margin(side,14)
	frame.add_theme_stylebox_override("panel",style)
	parent.add_child(frame)
	var content:=VBoxContainer.new()
	content.add_theme_constant_override("separation",5)
	frame.add_child(content)
	return content

static func reference_heading(parent: Control,value: String,sz: int,color: Color=Color("#fff125")) -> Label:
	var node:=arcade_title(parent,value,sz,color)
	node.name="RiverMenuHeading"
	return node

static func reference_caption(parent: Control,value: String,position: Vector2,extent: Vector2,sz: int=13) -> Label:
	var node:=label(parent,value,sz,Color.WHITE,true)
	node.vertical_alignment=VERTICAL_ALIGNMENT_CENTER
	node.position=position
	node.size=extent
	return node

static func reference_tutorial(parent: Control,up: String,left: String,right: String,down: String,fire: String) -> void:
	var stage:=Control.new()
	stage.custom_minimum_size=Vector2(284,196)
	stage.mouse_filter=Control.MOUSE_FILTER_IGNORE
	parent.add_child(stage)
	var art:=TextureRect.new()
	art.name="RiverMenuArt"
	art.texture=TutorialArt
	art.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	art.mouse_filter=Control.MOUSE_FILTER_IGNORE
	stage.add_child(art)
	art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	reference_caption(stage,up,Vector2(72,0),Vector2(140,43))
	reference_caption(stage,left,Vector2(0,105),Vector2(85,43),12)
	reference_caption(stage,right,Vector2(199,105),Vector2(85,43),12)
	reference_caption(stage,down,Vector2(86,147),Vector2(112,43))
	var fire_label:=label(parent,fire,15,Color("#fff125"),true)
	fire_label.name="RiverFireInstruction"

static func reference_result(parent: Control,value: String,highlight: String,record: bool) -> void:
	var art:=menu_art(parent,"record" if record else "defeat")
	art.custom_minimum_size.y=126
	var heading:=reference_heading(parent,value,32,Color("#fff125") if record else Color.WHITE)
	if not record:
		heading.add_theme_color_override("font_outline_color",Color("#b32618"))
	var parts:=highlight.split("  ",false,1)
	if parts.size()==2:
		label(parent,parts[0],16,Color.WHITE,true)
	var score:=arcade_title(parent,"%06d"%int(parts[-1]),40,Color("#fff125"))
	score.name="RiverResultScore"

static func reference_action(parent: Control,caption: String,callback: Callable,primary: bool,warning: bool,icon_key: String) -> Button:
	var b:=modal_action(parent,caption,callback,primary,warning,icon_key)
	b.text=caption.to_upper()
	b.add_theme_font_size_override("font_size",17)
	var edge:=Color("#ffe431") if primary else Color("#e1efff")
	for state: String in ["normal","hover","pressed"]:
		var fill:=Color("#218b08") if primary else Color("#08479e")
		if state=="hover":
			fill=fill.lightened(0.16)
		elif state=="pressed":
			fill=fill.darkened(0.23)
		b.add_theme_stylebox_override(state,reference_gloss(fill,edge))
	return b

static func reference_gloss(fill: Color,edge: Color) -> StyleBoxTexture:
	var img:=Image.create_empty(64,52,false,Image.FORMAT_RGBA8)
	for y in range(52):
		for x in range(64):
			var d: int=mini(mini(x,63-x),mini(y,51-y))
			var corner:=Vector2(maxf(0,8-mini(x,63-x)),maxf(0,8-mini(y,51-y)))
			var c:=fill.lightened(0.45).lerp(fill.darkened(0.55),float(y)/51.0)
			if y>21:
				c=fill.darkened(0.38).lerp(fill.darkened(0.13),float(y-22)/29.0)
			if d<2:
				c=edge
			elif d==2:
				c=fill.darkened(0.6)
			elif y==3:
				c=edge.lightened(0.2)
			if corner.length()>8.5:
				c=Color.TRANSPARENT
			img.set_pixel(x,y,c)
	var style:=StyleBoxTexture.new()
	style.texture=ImageTexture.create_from_image(img)
	for side: int in [SIDE_LEFT,SIDE_TOP,SIDE_RIGHT,SIDE_BOTTOM]:
		style.set_texture_margin(side,12)
		style.set_content_margin(side,8 if side in [SIDE_TOP,SIDE_BOTTOM] else 12)
	return style
