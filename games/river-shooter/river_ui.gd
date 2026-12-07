extends RefCounted
## G01-specific native UI helpers. No gameplay, storage or commerce ownership.
const ThemeFactory=preload("res://app/arcade_theme.gd")
const Hero=preload("res://assets/river-shooter/card.svg")
const GOLD:=Color("#ffd46c")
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
