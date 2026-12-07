extends RefCounted
const SCHEMA: int = 1
var path: String
var prefs: Dictionary = defaults()
var records: Dictionary = {}
func _init(file_path: String = "user://arcade.json") -> void:
	path = file_path
static func defaults() -> Dictionary:
	return {"language":"pt","music":true,"effects":true,"vibration":true,"reduced_motion":false,"left_handed":false,"control_size":100,"control_opacity":100}
var load_status: String="new"
func load_data() -> void:
	prefs=defaults()
	records={}
	load_status="new"
	var damaged: bool=false
	var salvage: Array[Dictionary]=[]
	for candidate: String in [path,path+".bak"]:
		if not FileAccess.file_exists(candidate):
			continue
		var raw: Variant=JSON.parse_string(FileAccess.get_file_as_string(candidate))
		if raw is Dictionary and raw.get("schema",0)==SCHEMA:
			if _valid_payload(raw):
				_read_payload(raw)
				load_status="recovered" if candidate!=path else "ok"
				return
			salvage.append(raw)
		damaged=true
	if damaged:
		load_status="damaged"
		# Preserve individually valid records from both copies without rewriting on load.
		for raw: Dictionary in salvage:
			var prior: Dictionary=records.duplicate()
			_read_payload(raw)
			for key: String in prior:
				if records.has(key) or records.size()<300:
					records[key]=maxi(int(records.get(key,0)),int(prior[key]))
		if not salvage.is_empty():
			var merged: Dictionary=records
			_read_payload(salvage[0])
			records=merged

static func _valid_pref(key: String,value: Variant) -> bool:
	if key=="language":
		return value in ["pt","en"]
	if key in ["control_size","control_opacity"]:
		return (value is float or value is int) and is_finite(float(value)) and floor(float(value))==float(value) and float(value)>=50 and float(value)<=(150 if key=="control_size" else 100)
	return value is bool

static func _valid_record(key: Variant,value: Variant) -> bool:
	return key is String and valid_key(key) and (value is float or value is int) and is_finite(float(value)) and value>=0 and value<=9007199254740991 and floor(float(value))==float(value)

static func _valid_payload(raw: Dictionary) -> bool:
	var p: Variant=raw.get("prefs")
	var r: Variant=raw.get("records")
	if not p is Dictionary or not r is Dictionary or r.size()>300:
		return false
	for key: String in defaults():
		if not p.has(key) or not _valid_pref(key,p[key]):
			return false
	for key: Variant in r:
		if not _valid_record(key,r[key]):
			return false
	return true

func _read_payload(raw: Dictionary) -> void:
	prefs=defaults()
	records={}
	var p: Variant=raw.get("prefs",{})
	if p is Dictionary:
		for key: String in prefs:
			if p.has(key) and _valid_pref(key,p[key]):
				prefs[key]=int(p[key]) if key in ["control_size","control_opacity"] else p[key]
	var r: Variant=raw.get("records",{})
	if r is Dictionary:
		for key: Variant in r:
			if records.size()<300 and _valid_record(key,r[key]):
				records[key]=int(r[key])
static func valid_key(key: String) -> bool:
	var parts := key.split(":")
	if key.length() > 80 or parts.size() != 3 or preload("res://core/catalog.gd").find(parts[0]).is_empty() or not parts[1] in ["easy","normal","hard"] or parts[2].is_empty():
		return false
	for code: int in parts[2].to_ascii_buffer():
		if not ((code >= 48 and code <= 57) or (code >= 65 and code <= 90) or (code >= 97 and code <= 122) or code in [45,46,95]):
			return false
	return true
func _write_atomic(target: String, payload: String) -> bool:
	var tmp := target+".tmp"
	var file := FileAccess.open(tmp,FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(payload)
	file.flush()
	file.close()
	if FileAccess.get_file_as_string(tmp) != payload:
		return false
	return DirAccess.rename_absolute(ProjectSettings.globalize_path(tmp),ProjectSettings.globalize_path(target)) == OK
func save() -> bool:
	var payload := JSON.stringify({"schema":SCHEMA,"prefs":prefs,"records":records})
	# Primary commit is authoritative. Mirror newest committed data into backup atomically.
	if not _write_atomic(path,payload):
		return false
	if not _write_atomic(path+".bak",payload):
		push_warning("Backup refresh failed; primary committed successfully.")
	return true
func record(id: String, difficulty: String, rules: String, score: int) -> bool:
	if not valid_key(id+":"+difficulty+":"+rules) or score < 0 or score > 9007199254740991:
		return false
	var key := id+":"+difficulty+":"+rules
	if not records.has(key) and records.size() >= 300:
		return false
	var previous: int = records.get(key,0)
	if score <= previous:
		return true
	records[key] = score
	if save():
		return true
	if previous == 0:
		records.erase(key)
	else:
		records[key] = previous
	return false
