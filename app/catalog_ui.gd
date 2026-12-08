extends RefCounted
## Native catalog shell only; concept images are never imported as runtime assets.
const BG:=Color("#0b1829")
const CARD:=Color("#14283e")
const GOLD:=Color("#ffd477")
const MINT:=Color("#64e6cf")
const TEXT:=Color("#f4f5f8")
const MUTED:=Color("#c3d5e3")
const BORDER:=Color("#456986")
const HEADER=preload("res://assets/shell/header.svg")
const CARD_ART=preload("res://assets/shell/catalog-art.webp")
const CARD_ICONS=preload("res://assets/shell/card-icons.svg")

static func region(source: Texture2D,rect: Rect2) -> AtlasTexture:
	var tile:=AtlasTexture.new()
	tile.atlas=source
	tile.region=rect
	tile.filter_clip=true
	return tile

static func box(fill: Color,edge: Color,radius: int=10,width: int=1) -> StyleBoxFlat:
	var s:=StyleBoxFlat.new()
	s.bg_color=fill
	s.border_color=edge
	s.set_border_width_all(width)
	s.set_corner_radius_all(radius)
	s.content_margin_left=8
	s.content_margin_right=8
	s.content_margin_top=6
	s.content_margin_bottom=6
	return s

static func text(parent: Control,value: String,sz: int,color: Color=TEXT,bold: bool=false) -> Label:
	var node:=Label.new()
	node.text=value
	node.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
	node.add_theme_font_size_override("font_size",sz)
	node.add_theme_color_override("font_color",color)
	if bold:
		var font:=FontVariation.new()
		font.base_font=ThemeDB.fallback_font
		font.variation_embolden=0.55
		node.add_theme_font_override("font",font)
	node.mouse_filter=Control.MOUSE_FILTER_IGNORE
	parent.add_child(node)
	return node

static func preview(parent: Control,texture: Texture2D,height: float) -> TextureRect:
	var image:=TextureRect.new()
	image.texture=texture
	image.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
	image.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	image.custom_minimum_size.y=height
	image.mouse_filter=Control.MOUSE_FILTER_IGNORE
	parent.add_child(image)
	return image

static func button_style(b: Button,primary: bool=false) -> void:
	b.add_theme_stylebox_override("normal",box(Color("#eec568") if primary else CARD,GOLD if primary else BORDER))
	b.add_theme_stylebox_override("hover",box(Color("#f5d68c") if primary else Color("#1e3850"),GOLD if primary else MINT))
	b.add_theme_stylebox_override("pressed",box(Color("#d7ab4f") if primary else BG,MINT))
	b.add_theme_stylebox_override("focus",box(Color.TRANSPARENT,MINT,10,2))
	for state: String in ["font_color","font_hover_color","font_pressed_color","font_focus_color"]:
		b.add_theme_color_override(state,BG if primary else TEXT)

static func badge(parent: Control,value: String,accent: Color) -> Label:
	var panel:=PanelContainer.new()
	panel.size_flags_horizontal=Control.SIZE_SHRINK_BEGIN
	panel.size_flags_vertical=Control.SIZE_SHRINK_CENTER
	panel.mouse_filter=Control.MOUSE_FILTER_IGNORE
	var style:=box(BG,accent,7)
	style.content_margin_left=4
	style.content_margin_right=4
	style.content_margin_top=2
	style.content_margin_bottom=2
	panel.add_theme_stylebox_override("panel",style)
	parent.add_child(panel)
	var label:=text(panel,value,10,accent,true)
	label.autowrap_mode=TextServer.AUTOWRAP_OFF
	return label

static func card(parent: Control,id: String,title: String,status: String,description: String,accent: Color,action: Callable) -> Button:
	var b:=Button.new()
	b.name="RiverCard" if id=="G01" else "CatalogCard"+id
	b.size_flags_horizontal=Control.SIZE_EXPAND_FILL
	b.custom_minimum_size.y=108
	b.accessibility_name=title+" · "+status+" · "+description
	b.tooltip_text=title+" · "+status
	button_style(b)
	if id=="G01":
		b.add_theme_stylebox_override("normal",box(Color("#19354b"),GOLD,10,2))
	parent.add_child(b)
	b.pressed.connect(action)
	var margin:=MarginContainer.new()
	margin.mouse_filter=Control.MOUSE_FILTER_IGNORE
	b.add_child(margin)
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for side: String in ["left","right","top","bottom"]:
		margin.add_theme_constant_override("margin_"+side,5)
	var stack:=VBoxContainer.new()
	stack.mouse_filter=Control.MOUSE_FILTER_IGNORE
	stack.add_theme_constant_override("separation",3)
	margin.add_child(stack)
	var index:=id.substr(1).to_int()-1
	var art:=preview(stack,region(CARD_ART,Rect2((index%2)*400,floori(index/2.0)*160,400,160)),69)
	art.name="CardArt"
	art.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.size_flags_vertical=Control.SIZE_EXPAND_FILL
	var row:=HBoxContainer.new()
	row.add_theme_constant_override("separation",3)
	row.mouse_filter=Control.MOUSE_FILTER_IGNORE
	stack.add_child(row)
	var icon:=preview(row,region(CARD_ICONS,Rect2(index*16,0,16,16)),16)
	icon.name="CardIcon"
	icon.custom_minimum_size.x=16
	var name_label:=text(row,title,10 if title.length()>12 else 12,TEXT,true)
	name_label.name="CardTitle"
	name_label.size_flags_horizontal=Control.SIZE_EXPAND_FILL
	name_label.vertical_alignment=VERTICAL_ALIGNMENT_CENTER
	var access:=badge(row,status.get_slice(" · ",0),accent)
	access.name="CardAccess"
	return b
