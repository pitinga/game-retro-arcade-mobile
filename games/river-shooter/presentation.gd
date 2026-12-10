extends Node
## Presentation-only deterministic synthesized PCM, no third-party audio.
## Separate players bound polyphony and honor existing effects/music switches.
const RATE: int=16000
const MAX_FX: int=12
const FX_DURATION: Dictionary={"shot":0.10,"impact":0.30,"bridge":0.48,"death":0.44,"checkpoint":0.55}
const REDUCED_DURATION: float=0.22
var enabled: bool=true
var music_enabled: bool=true
var reduced: bool=false
var active: bool=false
var players: Dictionary={}
var fx: Array[Dictionary]=[]
var fuel_cd: float=0.0
var fuel_flash: float=0.0
var low_cd: float=0.0

func setup(effects: bool,music: bool,reduce_motion: bool) -> void:
	enabled=effects
	music_enabled=music
	reduced=reduce_motion
	for kind: String in ["shot","impact","bridge","death","fuel","low","engine","music","checkpoint"]:
		if (kind=="music" and not music_enabled) or (kind!="music" and not enabled):
			continue
		var player:=AudioStreamPlayer.new()
		player.name="River_"+kind
		player.stream=_stream(kind)
		player.volume_db=-19.0 if kind=="music" else (-23.0 if kind=="engine" else -13.0)
		add_child(player)
		players[kind]=player

static func _stream(kind: String) -> AudioStreamWAV:
	var duration: float=0.14
	match kind:
		"shot": duration=0.09
		"impact": duration=0.15
		"bridge": duration=0.32
		"death": duration=0.38
		"fuel": duration=0.12
		"low": duration=0.22
		"engine": duration=0.5
		"music": duration=4.0
		"checkpoint": duration=0.30
	var count:=roundi(duration*RATE)
	var data:=PackedByteArray()
	data.resize(count*2)
	for i in range(count):
		var t:=float(i)/RATE
		var u:=t/duration
		var envelope:=minf(1.0,t*180.0)*(1.0-u)*(1.0-u)
		var sample: float=0.0
		var noise:=float(posmod(i*7919+i*i*13,1021))/510.0-1.0
		match kind:
			"shot": sample=sin(TAU*(840.0*t-2400.0*t*t))*envelope*0.52
			"impact","bridge","death":
				var hz: float=105.0 if kind=="impact" else 65.0
				sample=(0.6*noise+0.4*sin(TAU*(hz*t-45.0*t*t)))*envelope*0.65
			"fuel": sample=sin(TAU*(450.0*t+1400.0*t*t))*envelope*0.38
			"low": sample=sin(TAU*440.0*t)*envelope*0.5
			"checkpoint": sample=sin(TAU*(330.0*t+500.0*t*t))*envelope*0.5
			"engine":
				sample=(sin(TAU*68.0*t)+0.45*sin(TAU*136.0*t)+0.15*sin(TAU*204.0*t))*0.21
			"music":
				# Original sparse four-second ambient ostinato, no historical melody.
				var beat:=fmod(t,0.5)
				var note: float=[110.0,164.81,130.81,196.0,110.0,146.83,130.81,164.81][mini(7,floori(t*2.0))]
				var env:=minf(1.0,beat*18.0)*pow(1.0-beat/0.5,2)
				sample=(sin(TAU*note*beat)+0.32*sin(TAU*note*2.0*beat))*env*0.20
		data.encode_s16(i*2,roundi(clampf(sample,-0.95,0.95)*32767.0))
	var stream:=AudioStreamWAV.new()
	stream.format=AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate=RATE
	stream.stereo=false
	stream.data=data
	if kind in ["engine","music"]:
		stream.loop_mode=AudioStreamWAV.LOOP_FORWARD
		stream.loop_begin=0
		stream.loop_end=count
	return stream

func _play(kind: String) -> void:
	if active and players.has(kind):
		var player: AudioStreamPlayer=players[kind]
		player.play()

func resume() -> void:
	active=true
	_play("engine")
	_play("music")

func suspend() -> void:
	active=false
	for player: AudioStreamPlayer in players.values():
		player.stop()

# One bounded visual queue; screen anchors survive sector/attempt resets.
func on_event(kind: String,point: Vector2) -> void:
	if not active:
		return
	if kind in ["death","checkpoint"]:
		fx.clear()
	if FX_DURATION.has(kind) and not (reduced and kind=="shot"):
		if fx.size()>=MAX_FX:
			fx.pop_front()
		var screen: bool=kind in ["death","checkpoint"]
		var anchor: Vector2=point
		if kind=="checkpoint":
			anchor=Vector2(point.x,64.0+0.78*576.0)
		fx.append({"kind":kind,"point":anchor,"screen":screen,"age":0.0,"duration":REDUCED_DURATION if reduced else float(FX_DURATION[kind])})
	if kind=="fuel":
		fuel_flash=0.20
		if fuel_cd<=0.0:
			_play(kind)
			fuel_cd=0.35
	else:
		_play(kind)

func advance(dt: float,m: RefCounted) -> void:
	if not active:
		return
	fuel_cd=maxf(0.0,fuel_cd-dt)
	fuel_flash=maxf(0.0,fuel_flash-dt)
	low_cd=maxf(0.0,low_cd-dt)
	if m.energy<=25.0 and low_cd<=0.0:
		_play("low")
		low_cd=1.5
	if m.energy>25.0:
		low_cd=0.0
	if players.has("engine"):
		var engine: AudioStreamPlayer=players.engine
		engine.pitch_scale=clampf(float(m.speed_factor),0.7,1.35)
	for i in range(fx.size()-1,-1,-1):
		fx[i].age+=dt
		if fx[i].age>=fx[i].duration:
			fx.remove_at(i)
