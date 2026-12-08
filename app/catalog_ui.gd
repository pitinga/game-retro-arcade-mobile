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
const ART={
	"G01":preload("res://assets/shell/G01.svg"),
	"G02":preload("res://assets/shell/G02.svg"),
	"G03":preload("res://assets/shell/G03.svg"),
	"G04":preload("res://assets/shell/G04.svg"),
	"G05":preload("res://assets/shell/G05.svg"),
	"G06":preload("res://assets/shell/G06.svg"),
	"G07":preload("res://assets/shell/G07.svg"),
	"G08":preload("res://assets/shell/G08.svg"),
	"G09":preload("res://assets/shell/G09.svg"),
	"G10":preload("res://assets/shell/G10.svg")
}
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
	panel.mouse_filter=Control.MOUSE_FILTER_IGNORE
	var style:=box(BG,accent,7)
	style.content_margin_left=7
	style.content_margin_right=7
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
	b.custom_minimum_size.y=147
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
		margin.add_theme_constant_override("margin_"+side,7)
	var stack:=VBoxContainer.new()
	stack.mouse_filter=Control.MOUSE_FILTER_IGNORE
	stack.add_theme_constant_override("separation",3)
	margin.add_child(stack)
	var art:=preview(stack,ART[id],58)
	art.name="CardArt"
	var name_label:=text(stack,title,14,TEXT,true)
	name_label.name="CardTitle"
	name_label.custom_minimum_size.y=19
	name_label.vertical_alignment=VERTICAL_ALIGNMENT_CENTER
	var access:=badge(stack,status,accent)
	access.name="CardAccess"
	var desc:=text(stack,description,11,MUTED)
	desc.name="CardDescription"
	return b
