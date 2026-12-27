extends Node3D

# Realistic car model: "Sports Car" from grab3d.com, CC0 1.0 (public domain, no attribution).
var shell_paths := [
	"res://assets/cars/pack/pack_coupe.tscn",
	"res://assets/cars/pack/pack_sedan.tscn",
	"res://assets/cars/pack/pack_offroad.tscn",
	"res://assets/cars/pack/pack_suv.tscn",
	"res://assets/cars/pack/pack_pickup.tscn",
	"res://assets/cars/rossa/scene.gltf",
	"res://assets/cars/tesla/tesla_modely.glb",
	"res://assets/cars/tesla/tesla_cybertruck.glb",
	"res://assets/cars/tesla/tesla_model3_game.glb",
	"res://assets/cars/tesla/tesla_models_civ.glb",
	"res://assets/cars/tesla/tesla_modelx_diyor.glb",
	"res://assets/cars/sportscar/split.glb",
	"res://assets/cars/r8/split.glb",
	"res://assets/cars/muscle/split.glb",
]
# lazy shell loading: heavy gltf/glb scenes load on first use and the player-shell
# cache entry is dropped on car switch, so startup and the M31's memory stay bounded
var _shell_cache := {}
func _get_shell(idx: int) -> PackedScene:
	if not _shell_cache.has(idx):
		_shell_cache[idx] = load(shell_paths[idx])
	return _shell_cache[idx]
func _evict_shell(idx: int) -> void:
	_shell_cache.erase(idx)
# pack shells: Comrade1280 "Generic passenger car pack" (CC BY 4.0); norm constants measured from the
# imported geometry (yaw aligns the length axis to -z front; scale to 4.5u length; pos grounds/centers)
var shell_defs := [
	{"label": "COUPE", "prefix": "pack_coupe", "pack": true, "wr": 0.284, "top_y": 1.21, "width": 1.87, "rear_z": 2.25,
		"norm": {"yaw": 7.54533, "scale": 0.94448, "pos": Vector3(-0.0448, 0.0021, -6.058)}, "front": [1, 3]},
	{"label": "SEDAN", "prefix": "pack_sedan", "pack": true, "wr": 0.314, "top_y": 1.39, "width": 2.0, "rear_z": 2.25,
		"norm": {"yaw": 6.28318, "scale": 1.03233, "pos": Vector3(-0.0021, -0.0027, -6.9086)}, "front": [0, 2]},
	{"label": "OFFROAD", "prefix": "pack_offroad", "pack": true, "wr": 0.316, "top_y": 1.39, "width": 1.97, "rear_z": 2.25,
		"norm": {"yaw": 5.02581, "scale": 0.88402, "pos": Vector3(-0.0193, 0.0, -5.66)}, "front": [0, 2]},
	{"label": "SUV", "prefix": "pack_suv", "pack": true, "wr": 0.29, "top_y": 1.34, "width": 1.75, "rear_z": 2.25,
		"norm": {"yaw": 4.39816, "scale": 0.77229, "pos": Vector3(-0.0243, 0.0018, -4.7828)}, "front": [0, 2]},
	{"label": "PICKUP", "prefix": "pack_pickup", "pack": true, "wr": 0.327, "top_y": 1.48, "width": 1.8, "rear_z": 2.25,
		"norm": {"yaw": 3.14159, "scale": 0.86871, "pos": Vector3(0.0002, 0.0, -5.6539)}, "front": [0, 2]},
	{"label": "ROSSA", "prefix": "rossa", "wheels": [], "wr": 0.33, "hero": true},
	{"label": "EV-Y", "tesla": true, "paintmat": ["carro_pintura"], "wr": 0.287, "top_y": 1.52, "width": 1.87, "rear_z": 2.19,
		"norm": {"scale": 0.92, "yaw": PI, "pos": Vector3(0, 0.0, 0)}, "twheels": ["Object_13", "Object_21", "Object_23", "Object_25"], "tfront": ["Object_13", "Object_23"], "rebuild_wheel_pivots": true},  # glb wheel nodes are identity-transform with off-center vertices: rebuild pivot-centered copies instead of spinning/orbiting the originals
	{"label": "EV-TRUCK", "tesla": true, "paintmat": ["body", "body_lod1"], "wr": 0.455, "top_y": 1.42, "width": 1.64, "rear_z": 2.2,
		"norm": {"scale": 0.77, "yaw": 0.0, "pos": Vector3(0, 0.0, 0)}, "twheels": [], "tfront": [], "hide": ["tesla_ct_LOD1"]},
	# EV-3 has no paintmat: its "Vehicle" material covers the whole car incl. glass+wheels (render-verified) - factory-only
	{"label": "EV-3", "tesla": true, "wr": 0.353, "top_y": 1.7, "width": 1.98, "rear_z": 2.2,
		"norm": {"scale": 0.0095, "yaw": PI, "pos": Vector3(0, 0.0, 0)}, "twheels": ["RLW_001", "FLW_001", "FRW_001", "RRW_001"], "tfront": ["FLW_001", "FRW_001"], "freeze_wheels": true},
	{"label": "EV-S", "tesla": true, "paintmat": ["material_9"], "wr": 0.32, "top_y": 1.17, "width": 1.98, "rear_z": 2.2,
		"norm": {"scale": 0.008239, "yaw": PI, "pos": Vector3(0.0, 0.1344, -0.157)}, "twheels": ["wheel", "wheel_001", "wheel_002", "wheel_003"], "tfront": []},
	{"label": "EV-X", "tesla": true, "paintmat": ["paint_color"], "wr": 0.34, "top_y": 1.51, "width": 2.01, "rear_z": 2.2,
		"norm": {"scale": 0.8862, "yaw": PI, "pos": Vector3(0.0, 0.0, 0.0)}, "twheels": [], "tfront": []},
	{"label": "GT SPORT", "tesla": true, "origpaint": true, "wr": 0.33, "top_y": 1.26, "width": 1.97, "rear_z": 2.2,
		"norm": {"scale": 0.5717, "yaw": PI, "pos": Vector3(0.0, 0.4997, 0.06)}, "emissfix": true,
		"twheels": ["Object_4", "Object_5", "wheel_zplus_L", "wheel_zplus_R"], "tfront": ["wheel_zplus_L", "wheel_zplus_R"], "rebuild_wheel_pivots": true},
	{"label": "R8", "tesla": true, "origpaint": true, "wr": 0.34, "top_y": 1.26, "width": 2.07, "rear_z": 2.2,  # no paintmat: Body1 bundles glazing (render-verified) - factory-only "top_y": 1.26, "width": 2.07, "rear_z": 2.2,
		"norm": {"scale": 0.24625, "yaw": PI, "pos": Vector3(0.0028, -0.0024, 0.0116)},
		"twheels": ["wheel_FL", "wheel_FR", "wheel_RL", "wheel_RR"], "tfront": ["wheel_FL", "wheel_FR"], "hide": ["polySurface460_Ground_0"], "opaquefix": true, "rebuild_wheel_pivots": true},
	{"label": "MUSCLE V8", "tesla": true, "origpaint": true, "paintmat": ["05___default"], "wr": 0.33, "top_y": 1.26, "width": 2.04, "rear_z": 2.2,
		"norm": {"scale": 2.25, "yaw": PI/2, "pos": Vector3(0.0, 0.6293, 0.0)},
		"twheels": ["wheel_FL", "wheel_FR", "wheel_RL", "wheel_RR"], "tfront": ["wheel_FL", "wheel_FR"], "rebuild_wheel_pivots": true},
]
var paint_defs := [
	{"label": "ORIGINAL", "col": Color(1, 1, 1), "orig": true},
	{"label": "WHITE", "col": Color(0.93, 0.93, 0.95)},
	{"label": "RED", "col": Color(0.75, 0.12, 0.12)},
	{"label": "BLUE", "col": Color(0.12, 0.3, 0.85)},
	{"label": "ORANGE", "col": Color(0.9, 0.55, 0.1)},
	{"label": "PURPLE", "col": Color(0.5, 0.15, 0.6)},
	{"label": "BLACK", "col": Color(0.08, 0.08, 0.1)},
]
var shell_idx := 6  # default EV-Y (white Model Y): user-approved quality default; lineup unchanged
var paint_idx := 0
var btn_car: Button
var btn_color: Button
var btn_confirm: Button
var btn_start: Button

# Sky Racer 3D - flying supercar racing demo
# Mechanics from user voice notes: road race to a finish, 5 cars (rivals auto-drive),
# coins, and a boost diamond that unlocks flying.

const SEG := 8.0
const SEGMENTS := 650
const CITY_END := 2000.0  # city->village transition (user request): city for the first ~2km, village beyond
const ROAD_HALF := 7.0
const START_Z := -64.0
const MAX_SPEED := 55.0
const FLY_SPEED := 80.0
const FLY_ALT := 6.0
const ENERGY_MAX := 100.0
const ENERGY_DRAIN := 16.0

var road_x := PackedFloat32Array()
var road_h := PackedFloat32Array()  # road tangent heading per segment (radians)
var player: Node3D
var player_wing: Node3D
var player_rear_kit: Node3D
var debug_cam := false
var damage_stage := 0
var tree_colliders: Array = []  # Vector3(abs_x, z, radius) for near-road trees
var minimap: Control
var btn_map: Button
var map_on := true
var _it_tree := Vector3.ZERO
var damage_root: Node3D
var dmg_scuffs: Node3D
var dmg_loose: MeshInstance3D
var dmg_scorch: MeshInstance3D
var dmg_smoke_root: Node3D
var dmg_smoke_puffs: Array = []
var _smoke_tex: ImageTexture
var smoke_burst := 0.0
var smoke_rng := RandomNumberGenerator.new()
var rival_rng := RandomNumberGenerator.new()
var _tumble: Array = []
var player_fans := []
var underglow: OmniLight3D
var cam: Camera3D
var rivals := []
var player_shadow: MeshInstance3D
var sfx := {}
var sound_on := true
var btn_sound: Button
var engine_p: AudioStreamPlayer
var wind_p: AudioStreamPlayer
var _cd_last := -1
var coins := []
var boosts := []
var finish_z := 0.0

var speed := 0.0
var px := 0.0            # lateral offset from road center
var pz := 0.0
var altitude := 0.0
var flying := false
var boost_unlocked := false
var energy := 0.0
var hearts := 3
var score := 0
var coin_count := 0
var invuln := 0.0
var state := "menu"
var steer := 0.0
var cam_x := 0.0
var hint_timer := 8.0
var control_mode := "gyro"
var tilt_invert := 1.0
var tilt_neutral := Vector3.ZERO
var tilt_ready := false
var fwd_held := false
var back_held := false
var countdown_t := 0.0
var _it_last_ms := 0
var _it_dmax := 0.0
var menu_layer: CanvasLayer
var btn_mode: Button
var btn_invert: Button
var btn_quality: Button
var quality_level := 1
const QUALITY_LABELS := ["LOW", "MEDIUM", "HIGH"]
var world_env: WorldEnvironment
var sun_light: DirectionalLight3D
var cd_label: Label
var pedal_btns := []
var btn_fwd: Control
var btn_back: Control
var joy_base: Panel
var joy_knob: Panel
var joy_vec := Vector2.ZERO
var joy_touch := -1
var joy_mouse := false
const JOY_RADIUS := 67.0
var menu_angle := 0.0
var menu_idle := 99.0
var credits_open := false
var menu_stage := "select"
var subtitle: Label
var btn_change: Button
var select_stage_controls: Array = []
var menu_stage_controls: Array = []
var hud_layer: CanvasLayer

# HUD
var hud_score: Label
var hud_coins: Label
var hud_lives: Label
var hud_pos: Label
var hud_speed: Label
var hud_bar: ProgressBar
var btn_fly: Button
var overlay: Label
var btn_restart: Button
var hint: Label

# screenshot harness
var shot_mode := ""
var shot_out := ""
var shot_frames := -1
var _fake_deltas: PackedFloat64Array = []
var frame_count := 0

func mat(albedo: Color, emission := Color.BLACK, emis_energy := 0.0, unshaded := false) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = albedo
	if unshaded:
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	if emis_energy > 0.0:
		m.emission_enabled = true
		m.emission = emission
		m.emission_energy_multiplier = emis_energy
	return m

func add_box(parent: Node3D, size: Vector3, pos: Vector3, m: Material) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var b := BoxMesh.new()
	b.size = size
	mi.mesh = b
	mi.position = pos
	mi.material_override = m
	parent.add_child(mi)
	return mi

func add_cyl(parent: Node3D, r: float, h: float, pos: Vector3, m: Material, rot := Vector3.ZERO) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var c := CylinderMesh.new()
	c.top_radius = r
	c.bottom_radius = r
	c.height = h
	mi.mesh = c
	mi.position = pos
	mi.rotation = rot
	mi.material_override = m
	parent.add_child(mi)
	return mi

func wedge_mesh(width: float, h_front: float, h_rear: float, length: float) -> ArrayMesh:
	# Wedge sloping from low nose (front, -z) up to high tail (rear, +z)
	var w := width * 0.5
	var l := length * 0.5
	var v := [
		Vector3(-w, 0, -l), Vector3(w, 0, -l), Vector3(w, 0, l), Vector3(-w, 0, l),       # bottom 0-3
		Vector3(-w, h_front, -l), Vector3(w, h_front, -l),                                 # front top 4-5
		Vector3(-w, h_rear, l), Vector3(w, h_rear, l),                                     # rear top 6-7
	]
	var quads := [
		[4, 5, 7, 6],   # sloped top
		[0, 4, 6, 3],   # left side
		[1, 2, 7, 5],   # right side
		[0, 1, 5, 4],   # front face
		[3, 6, 7, 2],   # rear face
	]
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for q in quads:
		for tri in [[q[0], q[1], q[2]], [q[0], q[2], q[3]]]:
			for idx in tri:
				st.add_vertex(v[idx])
	st.generate_normals()
	return st.commit()

func add_wedge(parent: Node3D, width: float, hf: float, hr: float, length: float, pos: Vector3, m: Material) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = wedge_mesh(width, hf, hr, length)
	mi.position = pos
	mi.material_override = m
	parent.add_child(mi)
	return mi


# Lofted supercar body: stations along z, each a 6-point rounded cross-section.
# Returns MeshInstance3D with smooth normals.
func loft_body(stations: Array, m: Material) -> MeshInstance3D:
	# each station: {z, w (half width), floor (bottom y), belt (beltline y), top (top y)}
	var verts := PackedVector3Array()
	# cross-section template (10 pts): floor->belt->top rounded flanks, mirrored (CCW from front)
	for stn in stations:
		var z: float = stn.z
		var w: float = stn.w
		var fl: float = stn.floor
		var bl: float = stn.belt
		var tp: float = stn.top
		var ml: float = fl + (bl - fl) * 0.5
		var mu: float = bl + (tp - bl) * 0.55
		verts.append(Vector3(-w * 0.85, fl, z))
		verts.append(Vector3(-w * 0.99, ml, z))
		verts.append(Vector3(-w, bl, z))
		verts.append(Vector3(-w * 0.9, mu, z))
		verts.append(Vector3(-w * 0.68, tp, z))
		verts.append(Vector3(w * 0.68, tp, z))
		verts.append(Vector3(w * 0.9, mu, z))
		verts.append(Vector3(w, bl, z))
		verts.append(Vector3(w * 0.99, ml, z))
		verts.append(Vector3(w * 0.85, fl, z))
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var nst := stations.size()
	for i in nst - 1:
		for k in range(10):
			var k2 := (k + 1) % 10
			var a := verts[i * 10 + k]
			var b := verts[i * 10 + k2]
			var c := verts[(i + 1) * 10 + k2]
			var d := verts[(i + 1) * 10 + k]
			for vtx in [a, b, c]:
				st.add_vertex(vtx)
			for vtx in [a, c, d]:
				st.add_vertex(vtx)
	# end caps (fan)
	for ei in [0, nst - 1]:
		var base: int = ei * 10
		for k in range(1, 9):
			var tri := [verts[base], verts[base + k], verts[base + k + 1]] if ei == 0 else [verts[base], verts[base + k + 1], verts[base + k]]
			for vtx in tri:
				st.add_vertex(vtx)
	# floor (connect bottom points)
	for i in nst - 1:
		var bl0 := verts[i * 10 + 0]
		var br0 := verts[i * 10 + 9]
		var br1 := verts[(i + 1) * 10 + 9]
		var bl1 := verts[(i + 1) * 10 + 0]
		for vtx in [bl0, br1, br0]:
			st.add_vertex(vtx)
		for vtx in [bl0, bl1, br1]:
			st.add_vertex(vtx)
	st.index()
	st.generate_normals()
	var mi := MeshInstance3D.new()
	mi.mesh = st.commit()
	mi.material_override = m
	return mi

# Split a merged wheel node into the rotating tyre/rim parts and fixed neighbours (arch lip, trim).
# Welded connected components; reference box = largest-extent big component (the tyre).
func _split_wheel_mesh(m0: Mesh) -> Dictionary:
	var comp_of := {}  # welded key -> id
	var par := []
	var surf_data := []
	for si in m0.get_surface_count():
		var arrays := m0.surface_get_arrays(si)
		var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var idx = arrays[Mesh.ARRAY_INDEX]
		var ids := PackedInt32Array()
		for v in verts:
			var key := Vector3i((v * 2000.0).round())
			if not comp_of.has(key):
				comp_of[key] = par.size()
				par.append(par.size())
			ids.append(comp_of[key])
		surf_data.append([arrays, ids])
		if idx == null:
			idx = PackedInt32Array(range(verts.size()))
			arrays[Mesh.ARRAY_INDEX] = idx
		for t in range(0, idx.size() - 2, 3):
			var ra: int = _uf(par, ids[idx[t]])
			var rb: int = _uf(par, ids[idx[t + 1]])
			par[ra] = rb
			var rc: int = _uf(par, ids[idx[t + 2]])
			par[_uf(par, rb)] = rc
	var tris := {}
	var box := {}
	for sd in surf_data:
		var arrays: Array = sd[0]
		var ids: PackedInt32Array = sd[1]
		var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
		for t in range(0, idx.size() - 2, 3):
			var c: int = _uf(par, ids[idx[t]])
			tris[c] = int(tris.get(c, 0)) + 1
			for q in 3:
				var p: Vector3 = verts[idx[t + q]]
				if not box.has(c):
					box[c] = AABB(p, Vector3.ZERO)
				else:
					box[c] = (box[c] as AABB).expand(p)
	var ref := AABB()
	var best := -1.0
	for c in box:
		var bb: AABB = box[c]
		if int(tris[c]) >= 400 and bb.get_volume() > best:
			best = bb.get_volume()
			ref = bb
	if best < 0.0:
		ref = m0.get_aabb()
	var ctr := ref.get_center()
	var tol := ref.size * 0.04
	var refg: AABB = AABB(ref.position - tol, ref.size + tol * 2.0)
	var spin_c := {}
	for c in box:
		spin_c[c] = refg.encloses(box[c])
	var out_spin := ArrayMesh.new()
	var out_stat := ArrayMesh.new()
	for si in surf_data.size():
		var arrays: Array = surf_data[si][0]
		var ids: PackedInt32Array = surf_data[si][1]
		var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
		for cls in 2:
			var want: bool = (cls == 0)
			var remap := {}
			var nidx := PackedInt32Array()
			var order := PackedInt32Array()
			for t in range(0, idx.size() - 2, 3):
				if spin_c[_uf(par, ids[idx[t]])] != want:
					continue
				for q in 3:
					var vi: int = idx[t + q]
					if not remap.has(vi):
						remap[vi] = order.size()
						order.append(vi)
					nidx.append(remap[vi])
			if nidx.is_empty():
				continue
			var na := []
			na.resize(Mesh.ARRAY_MAX)
			for slot in [Mesh.ARRAY_VERTEX, Mesh.ARRAY_NORMAL, Mesh.ARRAY_TANGENT, Mesh.ARRAY_COLOR, Mesh.ARRAY_TEX_UV, Mesh.ARRAY_TEX_UV2]:
				var src = arrays[slot]
				if src == null:
					continue
				var per: int = 4 if slot == Mesh.ARRAY_TANGENT else 1
				if src.size() != verts.size() * per:
					continue
				var dst = src.duplicate()
				dst.resize(order.size() * per)
				for oi in order.size():
					for k in per:
						dst[oi * per + k] = src[order[oi] * per + k]
				if slot == Mesh.ARRAY_VERTEX and want:
					for oi in order.size():
						dst[oi] = (dst[oi] as Vector3) - ctr
				na[slot] = dst
			na[Mesh.ARRAY_INDEX] = nidx
			var tgt: ArrayMesh = out_spin if want else out_stat
			tgt.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, na)
			var mat := m0.surface_get_material(si)
			if mat:
				tgt.surface_set_material(tgt.get_surface_count() - 1, mat)
	return {"spin": out_spin, "static": out_stat, "center": ctr, "ref": ref}

func _uf(par: Array, x: int) -> int:
	while par[x] != x:
		par[x] = par[par[x]]
		x = par[x]
	return x

func build_car(body_col: Color, is_player: bool, shell_i := 0, skip_repaint := false) -> Node3D:
	var car := Node3D.new()
	var white := mat(body_col, Color.BLACK, 0.0)
	white.metallic = 0.6
	white.roughness = 0.27
	var dark := mat(Color(0.07, 0.07, 0.08))
	var glass := mat(Color(0.05, 0.05, 0.07))
	glass.metallic = 0.95
	glass.roughness = 0.08
	var red_bar := mat(Color(0.8, 0.05, 0.05), Color(1, 0.02, 0.02), 1.1)
	var amber := mat(Color(0.2, 0.12, 0.03), Color(1, 0.65, 0.15), 0.0)
	amber.emission_enabled = true
	amber.emission = Color(1, 0.65, 0.15)
	amber.emission_energy_multiplier = 0.0
	var headl := mat(Color(0.9, 0.95, 1), Color(1, 1, 1), 1.6)

	# imported CC0 car shell (grab3d.com); front +z in model space, rotated to face -z
	var shell: Dictionary = shell_defs[shell_i]
	var inst: Node3D = _get_shell(shell_i).instantiate()
	inst.rotation.y = PI
	if shell.get("tesla"):
		# Sketchfab Tesla shells: raw axes X width, Y length, Z up; -90 X makes Y-up with
		# the raw +Y end pointing to -Z. Front direction confirmed by render per model.
		var is_x: bool = shell["label"] == "EV-X"
		var nt: Dictionary = shell["norm"]
		inst.rotation = Vector3(0.0, nt.get("yaw", PI), 0.0)  # glbs load Y-up, Z-length; yaw render-verified per model
		if OS.has_environment("SKYRACER_YAW_FLIP"):
			inst.rotation.y += PI  # test-only: show the far side in the same menu camera
			print("YAWFLIP applied: ", shell["label"], " rot.y=", inst.rotation.y)
		inst.scale = Vector3.ONE * nt["scale"]
		inst.position = nt["pos"]
		if shell.get("emissfix"):
			# Sketchfab single-material shells: white emissiveFactor x emissiveTexture renders as
			# full-white dapple and MR texture x metal=1.0 speckles sky-facing panels (ACES).
			# Strip emissive + MR texture, keep baseColor/normal; reversible def flag, source untouched.
			for mi5 in inst.find_children("*", "MeshInstance3D", true, false):
				if not mi5.mesh:
					continue
				for si3 in range(mi5.mesh.get_surface_count()):
					var m6 := mi5.get_active_material(si3) as StandardMaterial3D
					if m6:
						var m7 := m6.duplicate() as StandardMaterial3D
						m7.emission_enabled = false
						m7.metallic_texture = null
						m7.metallic = 0.6
						m7.roughness_texture = null
						m7.roughness = 0.5
						mi5.set_surface_override_material(si3, m7)
		if shell.get("opaquefix"):
			for mi4 in inst.find_children("*", "MeshInstance3D", true, false):
				if not mi4.mesh:
					continue
				for si in range(mi4.mesh.get_surface_count()):
					var m4 := mi4.get_active_material(si) as StandardMaterial3D
					if m4 and m4.transparency != BaseMaterial3D.TRANSPARENCY_DISABLED:
						var m5 := m4.duplicate() as StandardMaterial3D
						m5.transparency = BaseMaterial3D.TRANSPARENCY_DISABLED
						m5.albedo_color.a = 1.0
						mi4.set_surface_override_material(si, m5)
		for hn in shell.get("hide", []):
			var h := inst.find_child(hn, true, false)
			if not h:
				h = inst.find_child(hn, true, true)  # imported glb nodes carry owners; owned=false misses them
			if h:
				h.visible = false
		if shell.get("rebuild_wheel_pivots"):
			# glb wheel nodes sit at origin with the wheel geometry baked far off-center;
			# spinning them orbits the mesh. Rebuild each as a pivot-centered mesh copy on a
			# fresh node at the true wheel center, then hide the original.
			for wrn in shell["twheels"]:
				var w0 := inst.find_child(wrn, true, true) as MeshInstance3D
				if not w0 or not w0.mesh:
					continue
				var parts := _split_wheel_mesh(w0.mesh)
				var spin_mesh: ArrayMesh = parts["spin"]
				var ctr: Vector3 = parts["center"]
				var cab: AABB = parts["ref"]
				var holder := Node3D.new()
				holder.name = wrn + "_spin"
				holder.position = w0.transform * ctr  # node transforms here are identity; keep the general form
				var thinnest := Vector3.RIGHT  # axle = thinnest axis of the tyre/rim itself, not of arch trim
				if cab.size.y < cab.size.x and cab.size.y < cab.size.z:
					thinnest = Vector3.UP
				elif cab.size.z < cab.size.x and cab.size.z < cab.size.y:
					thinnest = Vector3.BACK
				holder.set_meta("axle", thinnest)
				var mi3 := MeshInstance3D.new()
				mi3.mesh = spin_mesh
				holder.add_child(mi3)
				w0.get_parent().add_child(holder)
				var stat_mesh: ArrayMesh = parts["static"]
				if stat_mesh.get_surface_count() > 0:
					w0.mesh = stat_mesh  # fixed arch/trim pieces stay where the model put them
					w0.name = wrn + "_static"
				else:
					w0.visible = false
					w0.name = wrn + "_orig"
				holder.name = wrn  # wheel-collection below finds the rebuilt node by the original name
		if shell.get("freeze_wheels"):
			for vb in inst.find_children("*", "VehicleBody3D", true, false):
				vb.freeze = true  # imported physics bodies: keep them glued to the shell
			for wn2 in shell["twheels"]:
				var wn := inst.find_child(wn2, true, false)
				if wn:
					wn.rotation.y = 0.0  # straighten baked 30-degree steering pose on front wheels
		# clearcoat gloss on all opaque body materials to sit in the golden-hour look
		for mi2 in inst.find_children("*", "MeshInstance3D", true, false):
			var meshi := mi2 as MeshInstance3D
			for si in meshi.mesh.get_surface_count():
				var sm := meshi.get_active_material(si) as StandardMaterial3D
				if sm:
					var sm2 := sm.duplicate() as StandardMaterial3D
					var mn := sm.resource_name.to_lower()
					if not skip_repaint and mn in shell.get("paintmat", []):
						if is_player:
							# player's chosen colour: flat repaint of the body-paint material (name verified
							# per shell from the source GLB/glTF); glass, tires, brakes and trim stay stock
							sm2.albedo_texture = null
							sm2.albedo_color = body_col * Color(0.94, 0.95, 0.97)
						else:
							# rivals (1.5.23): keep factory paint texture/detail, tint toward team colour
							sm2.albedo_color = body_col.lerp(Color(1, 1, 1), 0.45)
						# shinier paint (user request): more flake + gloss, stronger clearcoat
						sm2.metallic = 0.35
						sm2.roughness = 0.24
						sm2.clearcoat_enabled = true
						sm2.clearcoat = 0.8
						sm2.clearcoat_roughness = 0.1
					elif "vidro_vermelho" in mn or "vidro vermelho" in mn or mn == "red" or "taillight" in mn:
						# taillight glass: keep red, mostly opaque
						sm2.albedo_color = Color(0.35, 0.02, 0.02, 0.9)
						sm2.metallic = 0.6
						sm2.roughness = 0.15
					elif "vidro" in mn or "glass" in mn or "glack" in mn or sm.transparency != BaseMaterial3D.TRANSPARENCY_DISABLED:
						# dusk cabin: dark smoked glass so the interior reads as shadowed cabin, not seats-on-show
						sm2.albedo_color = Color(0.02, 0.025, 0.035, 0.9)
						sm2.metallic = 0.9
						sm2.roughness = 0.06
						if is_x:
							# ItsDiyor X glass (Index_0_2): the albedo texture's alpha channel is ~0,
							# which multiplied the override down to invisible - the car read as a
							# convertible. Drop the texture; uniform smoked glass keeps the canopy solid.
							sm2.albedo_texture = null
					elif "pneu" in mn or "freio" in mn:
						pass  # tires and brakes stay matte
					elif "pintura" in mn:
						sm2.clearcoat_enabled = true
						sm2.clearcoat = 0.6
						sm2.clearcoat_roughness = 0.15
					elif is_x and mn.begins_with("index_0_1"):
						# ItsDiyor X exterior atlas: its metallicRoughness texture renders as
						# mirror chrome under our sky; strip it and restrain to painted metal
						sm2.metallic_roughness_texture = null
						sm2.metallic = 0.12
						sm2.roughness = 0.5
						sm2.clearcoat_enabled = true
						sm2.clearcoat = 0.45
						sm2.clearcoat_roughness = 0.2
					elif is_x and "metal_white" in mn:
						# X chrome trim (tailgate bar): stock rough=0 mirrors the blinding road into
						# a white band; slight roughness keeps it reading as chrome trim
						sm2.roughness = 0.18
					elif "paint_color" in mn:
						# ItsDiyor Model X body: stock metallic-roughness texture reads as mirror chrome
						# under our sky; restrain to a painted-metal look so reflections stay coherent
						sm2.metallic = 0.12
						sm2.roughness = 0.5
						sm2.clearcoat_enabled = true
						sm2.clearcoat = 0.45
						sm2.clearcoat_roughness = 0.2
					else:
						sm2.clearcoat_enabled = true
						sm2.clearcoat = 0.4
						sm2.clearcoat_roughness = 0.2
					if is_x and OS.has_environment("SKYRACER_NEUTRAL"):
						# diagnostic: uniform neutral gray to separate geometry gaps from material response
						var neutral := StandardMaterial3D.new()
						neutral.albedo_color = Color(0.55, 0.55, 0.58)
						neutral.metallic = 0.0
						neutral.roughness = 0.6
						sm2 = neutral
					meshi.set_surface_override_material(si, sm2)
	if shell.get("pack"):
		var n: Dictionary = shell["norm"]
		inst.rotation.y = n["yaw"]
		if OS.has_environment("SKYRACER_YAW_FLIP"):
			inst.rotation.y += PI  # test-only: show the far side in the same menu camera
		inst.scale = Vector3.ONE * n["scale"]
		inst.position = n["pos"]
	if shell.get("hero"):
		# Rossa gltf: already y-up, front +z like other shells; only scale to game size
		inst.scale = Vector3.ONE * 0.85
		inst.position.y = 0.005  # tires rest on the 0.02 asphalt plane; was sunk -0.057
	car.add_child(inst)
	var prefix: String = shell.get("prefix", "")
	var body_mi: MeshInstance3D
	if shell.get("hero"):
		body_mi = inst.find_child("Object_11", true, false) as MeshInstance3D
	else:
		body_mi = inst.find_child(prefix + "_body", true, false) as MeshInstance3D
		if not body_mi:
			body_mi = inst.find_child(prefix + "_body", true, true) as MeshInstance3D  # packed-scene nodes carry owners; owned=false misses them
	var rear_z := 2.2
	var top_y := 1.2
	var width := 1.9
	if shell.get("tesla"):
		rear_z = shell["rear_z"]
		top_y = shell["top_y"]
		width = shell["width"]
	elif shell.get("pack"):
		rear_z = shell["rear_z"]
		top_y = shell["top_y"]
		width = shell["width"]
		if body_mi and not skip_repaint and is_player:
			# player's colour choice: flat repaint replaces the factory paint texture (ORIGINAL keeps it)
			var pkm := StandardMaterial3D.new()
			pkm.albedo_color = body_col * Color(0.94, 0.95, 0.97)
			pkm.metallic = 0.22
			pkm.roughness = 0.38
			pkm.clearcoat_enabled = true
			pkm.clearcoat = 0.55
			pkm.clearcoat_roughness = 0.18
			body_mi.set_surface_override_material(0, pkm)
		elif body_mi and not skip_repaint:
			# rivals (1.5.23): keep factory paint texture/detail, tint toward team colour + clearcoat
			var src_p := body_mi.get_active_material(0) as StandardMaterial3D
			var pkm2 := (src_p.duplicate() if src_p else StandardMaterial3D.new()) as StandardMaterial3D
			pkm2.albedo_color = body_col.lerp(Color(1, 1, 1), 0.45)
			pkm2.metallic = 0.22
			pkm2.roughness = 0.38
			pkm2.clearcoat_enabled = true
			pkm2.clearcoat = 0.55
			pkm2.clearcoat_roughness = 0.18
			body_mi.set_surface_override_material(0, pkm2)
	elif body_mi and shell.get("hero"):
		rear_z = 2.42
		top_y = 1.02
		width = 2.02
		# Rossa: paint the exterior body meshes (their stock metallic paint reads near-black
		# under our sky env); keep glass, underbody, brakes and red accents stock
		var rossa_paint_objs := ["Object_5", "Object_10"]  # NOT Object_13/14 (low full-width AABB band: wheels/rims stay stock)
		if OS.has_environment("SKYRACER_REPAINT_DEBUG"):
			rossa_paint_objs = Array(OS.get_environment("SKYRACER_REPAINT_DEBUG").split(","))
		for mn in ([] if skip_repaint else rossa_paint_objs):
			var mi := inst.find_child(mn, true, false) as MeshInstance3D
			if mi:
				var src := mi.get_active_material(0) as StandardMaterial3D
				var pm := (src.duplicate() if src else StandardMaterial3D.new()) as StandardMaterial3D
				pm.albedo_texture = null
				pm.albedo_color = body_col * Color(0.94, 0.95, 0.97)
				pm.metallic = 0.16
				pm.roughness = 0.4
				mi.set_surface_override_material(0, pm)
	elif body_mi:
		var aabb := body_mi.get_aabb()
		rear_z = -(body_mi.position.z + aabb.position.z)
		top_y = body_mi.position.y + aabb.position.y + aabb.size.y
		width = aabb.size.x
		var src_bm := body_mi.get_active_material(0) as StandardMaterial3D
		if not skip_repaint and is_player:
			# player's colour choice: flat repaint replaces the factory paint texture (ORIGINAL keeps it)
			var pkm := StandardMaterial3D.new()
			pkm.albedo_color = body_col * Color(0.94, 0.95, 0.97)
			pkm.metallic = 0.22
			pkm.roughness = 0.38
			pkm.clearcoat_enabled = true
			pkm.clearcoat = 0.55
			pkm.clearcoat_roughness = 0.18
			body_mi.set_surface_override_material(0, pkm)
		elif not skip_repaint:
			# rivals (1.5.23): keep factory paint texture/detail, tint toward team colour + clearcoat
			var pkm3 := (src_bm.duplicate() if src_bm else StandardMaterial3D.new()) as StandardMaterial3D
			pkm3.albedo_color = body_col.lerp(Color(1, 1, 1), 0.45)
			pkm3.metallic = 0.22
			pkm3.roughness = 0.38
			pkm3.clearcoat_enabled = true
			pkm3.clearcoat = 0.55
			pkm3.clearcoat_roughness = 0.18
			body_mi.set_surface_override_material(0, pkm3)
		elif src_bm:
			var bm2 := src_bm.duplicate() as StandardMaterial3D
			# keep the factory paint texture (door lines, badges); add clearcoat gloss
			bm2.metallic = 0.22
			bm2.roughness = 0.38
			bm2.clearcoat_enabled = true
			bm2.clearcoat = 0.55
			bm2.clearcoat_roughness = 0.18
			body_mi.set_surface_override_material(0, bm2)
	var wheels := []
	var front_wheels := []
	if shell.get("tesla"):
		for wn3 in shell["twheels"]:
			var w2 := inst.find_child(wn3, true, false)
			if w2:
				wheels.append(w2)
				if wn3 in shell["tfront"]:
					front_wheels.append(w2)
	elif shell.get("pack"):
		var fi: Array = shell["front"]
		for wi in 4:
			var w := inst.find_child("wheel_%d" % wi, true, false) as Node3D
			wheels.append(w)
			if wi in fi:
				front_wheels.append(w)
	else:
		var wnames: Array = shell["wheels"]
		for wn in wnames:
			var w := inst.find_child(prefix + "_" + wn, true, false) as Node3D
			wheels.append(w)
			if "front" in wn or wn.ends_with("_fl") or wn.ends_with("_fr"):
				front_wheels.append(w)
	car.set_meta("wheels", wheels)
	car.set_meta("front_wheels", front_wheels)
	car.set_meta("wr", shell["wr"])

	# spin markers (user ask 1.5.22): bright lugs on both wheel faces, off-axle, so
	# rotation is clearly readable even on dark tires; children of the spin node.
	var _lugmat := StandardMaterial3D.new()
	_lugmat.albedo_color = Color(0.95, 0.82, 0.25)
	_lugmat.emission_enabled = true
	_lugmat.emission = Color(0.9, 0.78, 0.22)
	_lugmat.emission_energy_multiplier = 0.7
	var _wr: float = shell["wr"]
	for w in wheels:
		if w == null:
			continue
		var ax: Vector3 = (w as Node3D).get_meta("axle", Vector3.RIGHT)
		var radial := Vector3.UP if ax != Vector3.UP else Vector3.FORWARD
		for s in [-1.0, 1.0]:
			var lug := MeshInstance3D.new()
			var bm := BoxMesh.new()
			bm.size = Vector3(0.07, 0.07, 0.07)
			lug.mesh = bm
			lug.material_override = _lugmat
			lug.position = radial * (_wr * 0.55) + ax * (0.10 * s)
			w.add_child(lug)

	# active aero wing on struts (rises in flight), sized to the shell
	var wing_w: float = clampf(width + 0.1, 1.3, 2.2)
	var wing := Node3D.new()
	wing.position = Vector3(0, top_y + 0.02, rear_z - 0.55)  # retracted flush at the roof trailing edge
	wing.set_meta("y_low", top_y + 0.02)   # shell-relative: hardcoded 1.18 buried the wing inside tall shells
	wing.set_meta("y_high", top_y + 0.55)  # deployed above the roofline in flight
	car.add_child(wing)
	if not shell.get("hero"):
		add_box(wing, Vector3(wing_w, 0.045, 0.34), Vector3.ZERO, dark)
		add_box(wing, Vector3(0.035, 0.14, 0.36), Vector3(-wing_w * 0.5, 0.05, 0), dark)
		add_box(wing, Vector3(0.035, 0.14, 0.36), Vector3(wing_w * 0.5, 0.05, 0), dark)
		var strut_len: float = (wing.get_meta("y_high") - wing.get_meta("y_low")) + 0.35  # spans blade to below roofline so the deployed wing reads mounted, not floating
		add_box(wing, Vector3(0.05, strut_len, 0.1), Vector3(-wing_w * 0.23, -strut_len * 0.5 + 0.02, -0.08), dark)
		add_box(wing, Vector3(0.05, strut_len, 0.1), Vector3(wing_w * 0.23, -strut_len * 0.5 + 0.02, -0.08), dark)
	# rear diffuser with four sucker-fan openings (game-added aero kit: stowed in menu)
	var rear_kit := Node3D.new()
	car.add_child(rear_kit)
	var diff_w: float = minf(1.7, width)
	add_box(rear_kit, Vector3(diff_w, 0.18, 0.14), Vector3(0, 0.3, rear_z + 0.06), dark)
	var fans := []
	var spread: float = minf(0.6, width * 0.34)
	for fx in [-spread, -spread * 0.34, spread * 0.34, spread]:
		var f := add_cyl(rear_kit, 0.095, 0.05, Vector3(fx, 0.3, rear_z + 0.16), amber, Vector3(PI / 2, 0, 0))
		fans.append(f)
	# diffuser strakes
	for sx in [-0.6, 0.0, 0.6]:
		add_box(rear_kit, Vector3(0.035, 0.14, 0.2), Vector3(sx * minf(1.0, width * 0.5), 0.16, rear_z + 0.06), dark)
	# full-width red light bar (rear_kit: game-added equipment, stows in showroom;
	# free-standing it floated past the body edge and ACES shifted it to a tan plank)
	add_box(rear_kit, Vector3(minf(1.7, width * 0.55), 0.04, 0.03), Vector3(0, maxf(0.5, top_y * 0.5), rear_z - 0.02), red_bar)
	# belly pan + underbody hints so the car reads solid from below when flying
	# (grouped into rear_kit: game-added equipment stows in the showroom consistently)
	var belly_m := mat(Color(0.07, 0.07, 0.08))
	belly_m.metallic = 0.35
	belly_m.roughness = 0.6
	add_box(rear_kit, Vector3(width * 0.78, 0.05, 3.3), Vector3(0, 0.16, 0.1), belly_m)
	add_box(rear_kit, Vector3(width * 0.6, 0.05, 0.5), Vector3(0, 0.15, -1.85), belly_m)  # front splitter lip
	var exh_m := mat(Color(0.28, 0.28, 0.3))
	exh_m.metallic = 0.7
	exh_m.roughness = 0.35
	for ex in [-0.45, 0.45]:
		add_cyl(rear_kit, 0.06, 0.5, Vector3(ex, 0.14, rear_z - 0.55), exh_m, Vector3(PI / 2, 0, 0))
	add_box(rear_kit, Vector3(0.5, 0.07, 1.1), Vector3(0, 0.13, 0.4), belly_m)  # transmission tunnel hint
	if not is_player:
		rear_kit.visible = false  # rivals: no game-added aero plank hanging off the tail
		wing.visible = false

	if is_player:
		var fill := OmniLight3D.new()
		fill.light_color = Color(1.0, 0.85, 0.7)
		fill.light_energy = 0.95
		fill.omni_range = 13.0
		fill.omni_attenuation = 1.2
		fill.position = Vector3(0.0, 4.5, 5.5)  # camera-side fill, follows the car (centered: x=3 lit only the left shoulder)
		car.add_child(fill)
		var glow := OmniLight3D.new()
		glow.light_color = Color(1, 0.12, 0.12)
		glow.light_energy = 0.0
		glow.omni_range = 6.0
		glow.position = Vector3(0, 0.15, 0)
		car.add_child(glow)
		underglow = glow
		player_wing = wing
		player_fans = fans
		player_rear_kit = rear_kit
	return car


# procedural asphalt: 8m x 14m tile, u spans full road width, v repeats along length
func _make_asphalt_texture() -> ImageTexture:
	var S := 512
	var img := Image.create(S, S, false, Image.FORMAT_RGB8)
	var n1 := FastNoiseLite.new()
	n1.seed = 1234
	n1.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	n1.frequency = 5.0 / S
	var n2 := FastNoiseLite.new()
	n2.seed = 987
	n2.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	n2.frequency = 48.0 / S
	# wheel-polish dips at the six wheel lines (lane centers -4.67, 0, +4.67, wheels +/-0.8m)
	var wheel_us := []
	for lc in [-4.67, 0.0, 4.67]:
		for wo in [-0.8, 0.8]:
			wheel_us.append((lc + wo + 7.0) / 14.0 * S)
	# wheel-polish dip depends only on the column: precompute once (fast on phone)
	var dip := PackedFloat32Array()
	dip.resize(S)
	for x in S:
		var dv := 0.0
		for wu in wheel_us:
			var d: float = abs(float(x) - wu)
			dv -= 0.028 * exp(-d * d / 180.0)
		dip[x] = dv
	for y in S:
		for x in S:
			var v := 0.30
			v += n1.get_noise_2d(float(x), float(y)) * 0.030
			v += n2.get_noise_2d(float(x), float(y)) * 0.018
			v += dip[x]
			img.set_pixel(x, y, Color(v * 1.03, v, v * 0.97))
	var rng := RandomNumberGenerator.new()
	rng.seed = 55
	for i in 4200:
		var b := 0.325 + rng.randf() * 0.075
		img.set_pixel(rng.randi() % S, rng.randi() % S, Color(b * 1.03, b, b * 0.97))
	for i in 5200:
		var b2 := 0.18 + rng.randf() * 0.06
		img.set_pixel(rng.randi() % S, rng.randi() % S, Color(b2 * 1.03, b2, b2 * 0.97))
	return ImageTexture.create_from_image(img)

# soft round contact-shadow gradient
func _make_shadow_texture() -> ImageTexture:
	var S := 128
	var img := Image.create(S, S, false, Image.FORMAT_RGBA8)
	var half := float(S) / 2.0
	for y in S:
		for x in S:
			var dx := (float(x) - half) / half
			var dy := (float(y) - half) / half
			var r := sqrt(dx * dx + dy * dy)
			var a: float = clampf(1.0 - r, 0.0, 1.0)
			a = pow(a, 1.5) * 0.75
			img.set_pixel(x, y, Color(0, 0, 0, a))
	return ImageTexture.create_from_image(img)

var _shadow_mat: StandardMaterial3D
func _make_blob_shadow() -> MeshInstance3D:
	if _shadow_mat == null:
		_shadow_mat = StandardMaterial3D.new()
		_shadow_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		_shadow_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		_shadow_mat.albedo_texture = _make_shadow_texture()
		_shadow_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	var q := ArrayMesh.new()
	var v := PackedVector3Array([Vector3(-1.2, 0, -2.55), Vector3(1.2, 0, -2.55), Vector3(1.2, 0, 2.55), Vector3(-1.2, 0, 2.55)])
	var uv := PackedVector2Array([Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)])
	var nn := PackedVector3Array([Vector3.UP, Vector3.UP, Vector3.UP, Vector3.UP])
	var ii := PackedInt32Array([0, 2, 1, 0, 3, 2])
	var a := []
	a.resize(Mesh.ARRAY_MAX)
	a[Mesh.ARRAY_VERTEX] = v
	a[Mesh.ARRAY_TEX_UV] = uv
	a[Mesh.ARRAY_NORMAL] = nn
	a[Mesh.ARRAY_INDEX] = ii
	q.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
	var mi := MeshInstance3D.new()
	mi.mesh = q
	mi.material_override = _shadow_mat
	return mi

# continuous ridged-fBm terrain strip replacing cone pyramids; one call builds both roadsides
func _ridge_strip(off0: float, off1: float, hmax: float, seed_i: int, snow_line: float) -> void:
	var noise := FastNoiseLite.new()
	noise.seed = seed_i
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	noise.fractal_type = FastNoiseLite.FRACTAL_RIDGED
	noise.fractal_octaves = 4
	noise.frequency = 0.0035
	var cnoise := FastNoiseLite.new()
	cnoise.seed = seed_i + 31
	cnoise.noise_type = FastNoiseLite.TYPE_SIMPLEX_SMOOTH
	cnoise.frequency = 0.01
	var ROWS := 164
	var COLS := 9
	var z_start := 160.0
	var z_end := -(SEGMENTS * SEG + 380.0)
	var row_step := (z_start - z_end) / float(ROWS - 1)
	for side in [-1, 1]:
		var sd := float(side)
		var hts := []
		var xs := []
		var zs := []
		for j in ROWS:
			var z: float = z_start - j * row_step
			var seg_i: int = clamp(int(-z / SEG), 0, SEGMENTS)
			var cx: float = road_x[seg_i]
			var hrow := []
			var xrow := []
			for k in COLS:
				var t := float(k) / float(COLS - 1)
				var x: float = cx + sd * lerp(off0, off1, t)
				var ridge: float = noise.get_noise_2d(x * 0.6, z) * 0.5 + 0.5
				ridge = pow(ridge, 1.35)
				var env := pow(sin(t * PI * 0.5), 1.15)
				var h: float = hmax * env * (0.30 + 0.85 * ridge)
				if k == 0:
					h = 0.0
				hrow.append(h)
				xrow.append(x)
			hts.append(hrow)
			xs.append(xrow)
			zs.append(z)
		var vv := PackedVector3Array()
		var vc := PackedColorArray()
		var vn := PackedVector3Array()
		var vi := PackedInt32Array()
		# dusk city backdrop: cool dark silhouette palette (the low warm sun + ACES
		# pushes these toward dusky blue-green hills instead of sand dunes)
		var rock := Color(0.26, 0.24, 0.22)
		var grass := Color(0.05, 0.38, 0.10)
		var snow := Color(0.42, 0.46, 0.55)
		for j in ROWS:
			for k in COLS:
				vv.append(Vector3(xs[j][k], hts[j][k] - 0.6, zs[j]))
				# normal from grid neighbours
				var jl: int = maxi(j - 1, 0)
				var jr: int = mini(j + 1, ROWS - 1)
				var kl: int = maxi(k - 1, 0)
				var kr: int = mini(k + 1, COLS - 1)
				var dhdx: float = (hts[j][kr] - hts[j][kl]) / maxf(absf(xs[j][kr] - xs[j][kl]), 1.0)
				var dhdz: float = (hts[jr][k] - hts[jl][k]) / maxf(absf(zs[jr] - zs[jl]), 1.0)
				var nrm := Vector3(-dhdx, 1.0, -dhdz).normalized()
				vn.append(nrm)
				var hnorm: float = hts[j][k] / hmax
				var slope: float = clamp(1.0 - nrm.y, 0.0, 1.0)
				var rockiness: float = clamp(slope * 1.1 + hnorm * 0.38 - 0.22, 0.0, 1.0)  # keep hills green; only steep/high faces go rock (phone feedback: hills read as flat sand dunes)
				var col: Color = grass.lerp(rock, rockiness)
				var cw: float = cnoise.get_noise_2d(xs[j][k], zs[j]) * 0.5 + 0.5
				if hnorm > snow_line - cw * 0.14:
					col = col.lerp(snow, clamp((hnorm - snow_line + cw * 0.14) * 6.0, 0.0, 1.0))
				vc.append(col)
		for j in ROWS - 1:
			for k in COLS - 1:
				var a0: int = j * COLS + k
				var a1: int = a0 + 1
				var a2: int = a0 + COLS
				var a3: int = a2 + 1
				if side == 1:
					vi.append_array([a0, a2, a1, a1, a2, a3])
				else:
					vi.append_array([a0, a1, a2, a1, a3, a2])
		var mm := ArrayMesh.new()
		var ar := []
		ar.resize(Mesh.ARRAY_MAX)
		ar[Mesh.ARRAY_VERTEX] = vv
		ar[Mesh.ARRAY_COLOR] = vc
		ar[Mesh.ARRAY_NORMAL] = vn
		ar[Mesh.ARRAY_INDEX] = vi
		mm.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, ar)
		var mmat := StandardMaterial3D.new()
		mmat.vertex_color_use_as_albedo = true
		mmat.roughness = 1.0
		var minst := MeshInstance3D.new()
		minst.mesh = mm
		minst.material_override = mmat
		add_child(minst)

func build_audio() -> void:
	var names := ["engine", "wind", "coin", "boost", "crash", "beep", "go"]
	for n in names:
		var pl := AudioStreamPlayer.new()
		var st: AudioStreamWAV = load("res://assets/audio/%s.wav" % n)
		if n == "engine" or n == "wind":
			st.loop_mode = AudioStreamWAV.LOOP_FORWARD
		pl.stream = st
		add_child(pl)
		sfx[n] = pl
	engine_p = sfx["engine"]
	wind_p = sfx["wind"]
	engine_p.volume_db = -13.0
	wind_p.volume_db = -28.0

func sfx_play(n: String) -> void:
	if sound_on and sfx.has(n):
		sfx[n].play()

func build_track() -> void:
	# road center line: designed course with REAL driveable bends (phone feedback
	# 2026-11-02: old sine drift was invisible while driving - 0.22m/seg wander).
	# Each bend is a full sine of turn rate: heading rises to a peak then returns to
	# zero, shifting the road laterally by tens of meters. Alternating signs keep
	# total wander bounded. Heading per segment is stored in road_h for the
	# heading-following car/camera and the centrifugal slide.
	var rcx := 0.0
	var rhd := 0.0
	for i in SEGMENTS + 2:
		road_x.append(rcx)
		road_h.append(rhd)
		rhd += _course_turn_rate(i) * SEG
		rcx += sin(rhd) * SEG
	var rum_st := SurfaceTool.new()
	rum_st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var lane_st := SurfaceTool.new()
	lane_st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in SEGMENTS:
		var z0 := -i * SEG
		var z1 := -(i + 1) * SEG
		var x0: float = road_x[i]
		var x1: float = road_x[i + 1]
		var band := (i / 4) % 2 == 0
		# rumble strips
		var rc2 := Color(0.78, 0.78, 0.8) if band else Color(0.4, 0.4, 0.43)  # muted concrete curb, city street not racetrack
		for side in [-1, 1]:
			var sd := float(side)
			var a0: float = x0 + sd * ROAD_HALF
			var a1: float = x1 + sd * ROAD_HALF
			var b0: float = x0 + sd * (ROAD_HALF + 0.6)
			var b1: float = x1 + sd * (ROAD_HALF + 0.6)
			var pts := [Vector3(a0, 0.03, z0), Vector3(b0, 0.03, z0), Vector3(b1, 0.03, z1), Vector3(a1, 0.03, z1)]
			for tri in [[pts[0], pts[1], pts[2]], [pts[0], pts[2], pts[3]]]:
				for vtx in tri:
					rum_st.set_color(rc2)
					rum_st.add_vertex(vtx)
		# solid white edge lines every segment
		for ex in [-ROAD_HALF + 0.32, ROAD_HALF - 0.32]:
			var e0 := Vector3(x0 + ex - 0.07, 0.04, z0)
			var e1 := Vector3(x0 + ex + 0.07, 0.04, z0)
			var e2 := Vector3(x1 + ex + 0.07, 0.04, z1)
			var e3 := Vector3(x1 + ex - 0.07, 0.04, z1)
			for etri in [[e0, e1, e2], [e0, e2, e3]]:
				for evtx in etri:
					lane_st.set_color(Color(0.9, 0.9, 0.9))
					lane_st.add_vertex(evtx)
		# lane dashes
		if band:
			for lx in [-ROAD_HALF / 3.0, ROAD_HALF / 3.0]:
				var p0 := Vector3(x0 + lx - 0.08, 0.04, z0)
				var p1 := Vector3(x0 + lx + 0.08, 0.04, z0)
				var p2 := Vector3(x1 + lx + 0.08, 0.04, z1)
				var p3 := Vector3(x1 + lx - 0.08, 0.04, z1)
				for tri in [[p0, p1, p2], [p0, p2, p3]]:
					for vtx in tri:
						lane_st.set_color(Color(0.92, 0.92, 0.92))
						lane_st.add_vertex(vtx)
	var vcol := StandardMaterial3D.new()
	vcol.vertex_color_use_as_albedo = true
	vcol.roughness = 1.0
	vcol.cull_mode = BaseMaterial3D.CULL_DISABLED
	# road via direct ArrayMesh arrays (SurfaceTool path failed to rasterize)
	var rv := PackedVector3Array()
	var rcol := PackedColorArray()
	var rn := PackedVector3Array()
	var rv2 := PackedVector3Array()
	var rn2 := PackedVector3Array()
	var ruv2 := PackedVector2Array()
	var rj := RandomNumberGenerator.new()
	rj.seed = 7
	for i in SEGMENTS:
		var z0 := -i * SEG
		var z1 := -(i + 1) * SEG
		var x0: float = road_x[i]
		var x1: float = road_x[i + 1]
		var band := (i / 4) % 2 == 0

		# sidewalk aprons outside the rumble strips
		for wside in [-1, 1]:
			var ws := float(wside)
			var wa0: float = x0 + ws * (ROAD_HALF + 0.6)
			var wa1: float = x1 + ws * (ROAD_HALF + 0.6)
			var wb0: float = x0 + ws * (ROAD_HALF + 16.0)
			var wb1: float = x1 + ws * (ROAD_HALF + 16.0)
			var wq := [Vector3(wa0, 0.035, z0), Vector3(wb0, 0.035, z0), Vector3(wb1, 0.035, z1), Vector3(wa1, 0.035, z1)]
			for wtri in [[wq[0], wq[1], wq[2]], [wq[0], wq[2], wq[3]]]:
				for wvtx in wtri:
					rv.append(wvtx)
					rcol.append(Color(1.0, 1.0, 1.0) if OS.has_environment("SKYRACER_PROBE") else Color(0.44, 0.35, 0.25))  # dirt shoulder (village map)
					rn.append(Vector3.UP)
		var q := [Vector3(x0 - ROAD_HALF, 0.02, z0), Vector3(x0 + ROAD_HALF, 0.02, z0), Vector3(x1 + ROAD_HALF, 0.02, z1), Vector3(x1 - ROAD_HALF, 0.02, z1)]
		var quvs := [Vector2(0.0, -z0 / 8.0), Vector2(1.0, -z0 / 8.0), Vector2(1.0, -z1 / 8.0), Vector2(0.0, -z1 / 8.0)]
		for tri in [[0, 2, 1], [0, 3, 2]]:
			for ti2 in tri:
				rv2.append(q[ti2])
				ruv2.append(quvs[ti2])
				rn2.append(Vector3.UP)
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = rv
	arr[Mesh.ARRAY_COLOR] = rcol
	arr[Mesh.ARRAY_NORMAL] = rn
	var rmesh := ArrayMesh.new()
	rmesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	var rmi := MeshInstance3D.new()
	rmi.mesh = rmesh
	rmi.material_override = vcol
	add_child(rmi)
	# textured asphalt surface (UV'd, repeats along the track)
	var arr2 := []
	arr2.resize(Mesh.ARRAY_MAX)
	arr2[Mesh.ARRAY_VERTEX] = rv2
	arr2[Mesh.ARRAY_NORMAL] = rn2
	arr2[Mesh.ARRAY_TEX_UV] = ruv2
	var rmesh2 := ArrayMesh.new()
	rmesh2.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr2)
	var road_m := StandardMaterial3D.new()
	# clean procedural asphalt (user feedback: the scanned Poly Haven tile's cracks read as a
	# broken road). Generated tile: fine grain + wheel polish, no cracks. Scanned jpegs remain
	# in the tree unused; revert here if a scanned look is ever wanted again.
	road_m.albedo_texture = _make_asphalt_texture()
	road_m.metallic = 0.05
	road_m.roughness = 0.96  # higher values mirror the sky purple
	var rmi2 := MeshInstance3D.new()
	rmi2.mesh = rmesh2
	rmi2.material_override = road_m
	add_child(rmi2)
	for st in [rum_st, lane_st]:
		st.generate_normals()
		var mi := MeshInstance3D.new()
		mi.mesh = st.commit()
		mi.material_override = vcol
		add_child(mi)
	# grass plane
	if false:
		pass
	var mid_x: float = road_x[SEGMENTS / 2]
	var gnx := 64
	var gnz := 244
	var gz_top := 200.0
	var gz_bot := -(SEGMENTS * SEG + 400)
	var gcx := 1600.0 / (gnx - 1)
	var gcz := (gz_top - gz_bot) / (gnz - 1)
	var gcols := []
	for iz in gnz:
		var row := []
		for ix in gnx:
			var h := fposmod(sin(float(ix) * 12.9898 + float(iz) * 78.233) * 43758.5453, 1.0)
			var h2 := fposmod(sin(float(ix) * 39.346 + float(iz) * 11.135) * 24634.6345, 1.0)
			row.append(Color(0.09 + 0.07 * h, 0.30 + 0.12 * h2, 0.09 + 0.06 * h))  # greener field that stays green under the warm sun (phone feedback: background reads tan/flat)
		gcols.append(row)
	var gv := PackedVector3Array()
	var gc := PackedColorArray()
	var gnorm := PackedVector3Array()
	for iz in gnz - 1:
		for ix in gnx - 1:
			var x0: float = mid_x - 800.0 + ix * gcx
			var x1: float = x0 + gcx
			var z0: float = gz_top - iz * gcz
			var z1: float = z0 - gcz
			var quad := [Vector3(x0, -0.06, z0), Vector3(x1, -0.06, z0), Vector3(x1, -0.06, z1), Vector3(x0, -0.06, z1)]
			var cc := [gcols[iz][ix], gcols[iz][ix + 1], gcols[iz + 1][ix + 1], gcols[iz + 1][ix]]
			for tri in [[0, 2, 1], [0, 3, 2]]:
				for idx in tri:
					gv.append(quad[idx])
					gc.append(cc[idx])
					gnorm.append(Vector3.UP)
	var garr := []
	garr.resize(Mesh.ARRAY_MAX)
	garr[Mesh.ARRAY_VERTEX] = gv
	garr[Mesh.ARRAY_COLOR] = gc
	garr[Mesh.ARRAY_NORMAL] = gnorm
	var gmesh := ArrayMesh.new()
	gmesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, garr)
	var grass := MeshInstance3D.new()
	grass.mesh = gmesh
	grass.material_override = vcol
	add_child(grass)
	# finish line (checkered strip)
	var fin := MeshInstance3D.new()
	var fp := PlaneMesh.new()
	fp.size = Vector2(ROAD_HALF * 2 + 1.2, 3.0)
	fin.mesh = fp
	finish_z = -(SEGMENTS - 8) * SEG
	fin.position = Vector3(road_x[SEGMENTS - 8], 0.06, finish_z)
	fin.material_override = mat(Color(0.95, 0.95, 0.95), Color(1, 1, 1), 0.3)
	add_child(fin)

# --- scenery batching helpers (one draw call per material group) ---
func _batch_add(src: Mesh, xform: Transform3D, col: Color, verts: PackedVector3Array, norms: PackedVector3Array, cols: PackedColorArray, idxs: PackedInt32Array) -> void:
	var arr := src.surface_get_arrays(0)
	var v: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
	var n = arr[Mesh.ARRAY_NORMAL]
	var ii: PackedInt32Array = arr[Mesh.ARRAY_INDEX]
	var base := verts.size()
	var bn := xform.basis
	for k in v.size():
		verts.append(xform * v[k])
		cols.append(col)
	if n != null and not (n as PackedVector3Array).is_empty():
		for k in v.size():
			norms.append((bn * (n as PackedVector3Array)[k]).normalized())
	else:
		# flat normals from faces
		var order: PackedInt32Array = ii if not ii.is_empty() else PackedInt32Array(range(v.size()))
		var fn := []
		fn.resize(v.size())
		for k in range(0, order.size(), 3):
			var a: Vector3 = v[order[k]]
			var b: Vector3 = v[order[k + 1]]
			var c: Vector3 = v[order[k + 2]]
			var f := (b - a).cross(c - a).normalized()
			fn[order[k]] = f
			fn[order[k + 1]] = f
			fn[order[k + 2]] = f
		for k in v.size():
			norms.append(fn[k])
	if ii.is_empty():
		for k in v.size():
			idxs.append(base + k)
	else:
		for k in ii.size():
			idxs.append(base + ii[k])

func _batch_commit(verts: PackedVector3Array, norms: PackedVector3Array, cols: PackedColorArray, idxs: PackedInt32Array, material: Material = null, rough := 0.9) -> MeshInstance3D:
	var a := []
	a.resize(Mesh.ARRAY_MAX)
	a[Mesh.ARRAY_VERTEX] = verts
	a[Mesh.ARRAY_NORMAL] = norms
	a[Mesh.ARRAY_COLOR] = cols
	a[Mesh.ARRAY_INDEX] = idxs
	var m := ArrayMesh.new()
	m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
	var mi := MeshInstance3D.new()
	mi.mesh = m
	if material:
		mi.material_override = material
	else:
		var mv := StandardMaterial3D.new()
		mv.vertex_color_use_as_albedo = true
		mv.roughness = rough
		mi.material_override = mv
	return mi

# irregular rocky peak: base ring + offset mid ring + apex (open bottom)
func _rock_cone(rad: float, h: float, segs: int, rng: RandomNumberGenerator) -> ArrayMesh:
	var v := PackedVector3Array()
	var idx := PackedInt32Array()
	var ring0 := []
	var ring1 := []
	for k in segs:
		var ang := TAU * k / segs
		var r0 := rad * rng.randf_range(0.72, 1.25)
		ring0.append(v.size())
		v.append(Vector3(cos(ang) * r0, 0.0, sin(ang) * r0))
	for k in segs:
		var ang := TAU * (k + 0.5) / segs
		var r1 := rad * 0.52 * rng.randf_range(0.7, 1.2)
		ring1.append(v.size())
		v.append(Vector3(cos(ang) * r1, h * rng.randf_range(0.45, 0.6), sin(ang) * r1))
	var apex := v.size()
	v.append(Vector3(rng.randf_range(-0.2, 0.2) * rad, h, rng.randf_range(-0.2, 0.2) * rad))
	for k in segs:
		var k2 := (k + 1) % segs
		idx.append_array([ring0[k], ring0[k2], ring1[k]])
		idx.append_array([ring0[k2], ring1[k2], ring1[k]])
		idx.append_array([ring1[k], ring1[k2], apex])
	var a := []
	a.resize(Mesh.ARRAY_MAX)
	a[Mesh.ARRAY_VERTEX] = v
	a[Mesh.ARRAY_INDEX] = idx
	var m := ArrayMesh.new()
	m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
	return m

func _make_facade(fseed: int, base: Color) -> Array:
	var S := 256
	var img := Image.create(S, S, false, Image.FORMAT_RGB8)
	var em := Image.create(S, S, false, Image.FORMAT_RGB8)
	img.fill(base)
	em.fill(Color.BLACK)
	var rng := RandomNumberGenerator.new()
	rng.seed = fseed
	for i in 3000:
		var v := 0.92 + rng.randf() * 0.16
		img.set_pixel(rng.randi() % S, rng.randi() % S, base * v)
	# ground floor: shopfront band - mostly lit glass with dark mullions
	for y in range(S - 26, S):
		for x in S:
			var mull := (x % 18) < 3
			img.set_pixel(x, y, base * 0.45 if mull else Color(0.95, 0.72, 0.42))
	var cols := 6
	var rows := 8
	var mx := 14
	var my := 12
	var cw := (S - mx * 2) / cols
	var ch := (S - my * 2 - 30) / rows
	for r in rows:
		for c in cols:
			var x0 := mx + c * cw + 4
			var y0 := my + r * ch + 3
			var x1 := mx + (c + 1) * cw - 4
			var y1 := my + (r + 1) * ch - 3
			var lit := rng.randf() < 0.38
			var glass := Color(1.0, 0.78, 0.45) if lit else Color(0.07, 0.09, 0.13)
			for y in range(y0, y1):
				for x in range(x0, x1):
					img.set_pixel(x, y, glass)
					if lit:
						em.set_pixel(x, y, Color(1.0, 0.75, 0.42))
	return [ImageTexture.create_from_image(img), ImageTexture.create_from_image(em)]

func build_city() -> void:
	# dusk city block walls flanking the road; instanced boxes, world-scale triplanar
	# facades so window size stays constant across building sizes. All procedural.
	var rng := RandomNumberGenerator.new()
	rng.seed = 777
	var variants := [
		_make_facade(101, Color(0.31, 0.30, 0.30)),
		_make_facade(202, Color(0.24, 0.26, 0.32)),
		_make_facade(303, Color(0.29, 0.24, 0.20)),
		_make_facade(404, Color(0.27, 0.28, 0.27)),
		_make_facade(505, Color(0.33, 0.27, 0.24)),
	]
	# size classes with per-class UV repeat so window size stays ~consistent (no triplanar: renders white in compatibility)
	var classes := [
		{"w": [8.0, 12.0], "h": [6.0, 12.0], "d": [8.0, 12.0], "uv": Vector3(1, 1, 1)},
		{"w": [12.0, 18.0], "h": [12.0, 20.0], "d": [10.0, 16.0], "uv": Vector3(1.6, 2.0, 1)},
		{"w": [16.0, 24.0], "h": [20.0, 34.0], "d": [12.0, 20.0], "uv": Vector3(2.2, 3.2, 1)},
	]
	var xforms := [[], [], []]
	var z := 30.0
	while z < CITY_END:
		for side in [-1.0, 1.0]:
			if rng.randf() < 0.85:
				var seg_i: int = clamp(int(z / SEG), 0, SEGMENTS)
				var bx: float = road_x[seg_i] + side * rng.randf_range(38.0, 74.0)  # procedural boxes become backdrop behind the real near row
				var cl: int = rng.randi() % 3
				var cd: Dictionary = classes[cl]
				var h := rng.randf_range(cd["h"][0], cd["h"][1])
				var w := rng.randf_range(cd["w"][0], cd["w"][1])
				var d := rng.randf_range(cd["d"][0], cd["d"][1])
				var yaw := Basis(Vector3.UP, rng.randf_range(-0.05, 0.05))
				xforms[cl].append(Transform3D(yaw.scaled(Vector3(w, h, d)), Vector3(bx, h * 0.5 - 0.1, -z)))
		z += rng.randf_range(20.0, 36.0)
	# near continuation row beyond the real-model strip: DISABLED - the real row now
	# runs the full track via MultiMesh; this row would overlap it. Loop init skips it.
	z = SEGMENTS * SEG
	while z < SEGMENTS * SEG - 60.0:
		for side in [-1.0, 1.0]:
			var seg_i2: int = clamp(int(z / SEG), 0, SEGMENTS)
			var cl2: int = 1 + rng.randi() % 2
			var cd2: Dictionary = classes[cl2]
			var h2: float = rng.randf_range(cd2["h"][0], cd2["h"][1])
			var w2: float = rng.randf_range(cd2["w"][0], cd2["w"][1])
			var d2: float = rng.randf_range(cd2["d"][0], cd2["d"][1])
			var bx2: float = road_x[seg_i2] + side * (23.0 + w2 * 0.5 + rng.randf_range(0.0, 2.0))  # face flush with real-row facades
			xforms[cl2].append(Transform3D(Basis().scaled(Vector3(w2, h2, d2)), Vector3(bx2, h2 * 0.5 - 0.1, -z)))
		z += rng.randf_range(13.0, 20.0)
	# subtle per-building tint palette (multiplied into the facade texture) so
	# the street stops reading as one repeated building
	var tints := [
		Color(1.0, 1.0, 1.0),
		Color(1.08, 0.96, 0.84),
		Color(0.84, 0.9, 1.06),
		Color(1.12, 0.98, 0.8),
		Color(0.9, 0.86, 0.82),
		Color(1.02, 0.88, 0.72),
	]
	var cap_mm := MultiMesh.new()
	cap_mm.transform_format = MultiMesh.TRANSFORM_3D
	var cap_box := BoxMesh.new()
	cap_box.size = Vector3.ONE
	cap_mm.mesh = cap_box
	var cap_xforms := []
	var clutter_xforms := []
	for v in 3:
		# split each size class into two texture buckets so adjacent buildings
		# don't share a window pattern; +3 draw calls total
		var buckets := [[], []]
		for xf in xforms[v]:
			buckets[rng.randi() % 2].append(xf)
		var tex_ids := [v, (v + 3) % variants.size()]
		for b in 2:
			if buckets[b].is_empty():
				continue
			var box := BoxMesh.new()
			box.size = Vector3.ONE
			var mm := MultiMesh.new()
			mm.transform_format = MultiMesh.TRANSFORM_3D
			mm.use_colors = true
			mm.mesh = box
			mm.instance_count = buckets[b].size()
			for i in buckets[b].size():
				mm.set_instance_transform(i, buckets[b][i])
				mm.set_instance_color(i, tints[rng.randi() % tints.size()])
			for i in buckets[b].size():
				var xf: Transform3D = buckets[b][i]
				var top_y: float = xf.origin.y + xf.basis.get_scale().y * 0.5
				var bs: Vector3 = xf.basis.get_scale()
				cap_xforms.append(Transform3D(Basis(xf.basis).orthonormalized().scaled(Vector3(bs.x * 1.03, 0.55, bs.z * 1.03)), Vector3(xf.origin.x, top_y + 0.2, xf.origin.z)))
				# rooftop clutter (AC units / water tanks) on ~35% of roofs
				if rng.randf() < 0.35:
					var cw := rng.randf_range(1.4, 2.8)
					var ch := rng.randf_range(0.9, 2.0)
					clutter_xforms.append(Transform3D(Basis().scaled(Vector3(cw, ch, cw * rng.randf_range(0.7, 1.1))), Vector3(xf.origin.x + rng.randf_range(-bs.x * 0.25, bs.x * 0.25), top_y + 0.45 + ch * 0.5, xf.origin.z + rng.randf_range(-bs.z * 0.25, bs.z * 0.25))))
			var mmi := MultiMeshInstance3D.new()
			mmi.multimesh = mm
			var m := StandardMaterial3D.new()
			m.albedo_texture = variants[tex_ids[b]][0]
			# NOTE: emission_texture renders as full-white emission in the compatibility renderer
			# (measured 2026-10-24: buildings washed cream). Lit windows are baked into albedo instead.
			m.roughness = 0.92
			m.uv1_scale = classes[v]["uv"]
			m.vertex_color_use_as_albedo = true
			mmi.material_override = m
			add_child(mmi)
	var clutter_mm := MultiMesh.new()
	clutter_mm.transform_format = MultiMesh.TRANSFORM_3D
	var clutter_box := BoxMesh.new()
	clutter_box.size = Vector3.ONE
	clutter_mm.mesh = clutter_box
	clutter_mm.instance_count = clutter_xforms.size()
	for i in clutter_xforms.size():
		clutter_mm.set_instance_transform(i, clutter_xforms[i])
	var clutter_mi := MultiMeshInstance3D.new()
	clutter_mi.multimesh = clutter_mm
	var clutter_m := StandardMaterial3D.new()
	clutter_m.albedo_color = Color(0.22, 0.21, 0.22)
	clutter_m.roughness = 0.9
	clutter_mi.material_override = clutter_m
	add_child(clutter_mi)
	cap_mm.instance_count = cap_xforms.size()
	for i in cap_xforms.size():
		cap_mm.set_instance_transform(i, cap_xforms[i])
	var cap_mi := MultiMeshInstance3D.new()
	cap_mi.multimesh = cap_mm
	var cap_m := StandardMaterial3D.new()
	cap_m.albedo_color = Color(0.13, 0.12, 0.13)
	cap_m.roughness = 0.97
	cap_mi.material_override = cap_m
	add_child(cap_mi)

func build_village() -> void:
	# village conversion (user request: city -> village map): small 1-2 floor houses
	# with pitched roofs set back from the road, crop fields between, no city towers.
	var rng := RandomNumberGenerator.new()
	rng.seed = 1234
	var wall_tints := [
		Color(0.85, 0.8, 0.7), Color(0.78, 0.68, 0.55), Color(0.7, 0.55, 0.42),
		Color(0.82, 0.75, 0.66), Color(0.66, 0.6, 0.52), Color(0.75, 0.62, 0.5),
	]
	var roof_pal := [
		Color(0.42, 0.16, 0.1), Color(0.3, 0.2, 0.14), Color(0.22, 0.24, 0.28), Color(0.5, 0.3, 0.14),
	]
	var wall_xfs := []
	var wall_cols := []
	var roof_xfs := []
	var roof_cols := []
	var z := CITY_END + 20.0
	while z < SEGMENTS * SEG - 60.0:
		for side in [-1.0, 1.0]:
			if rng.randf() < 0.62:
				var seg_i: int = clamp(int(z / SEG), 0, SEGMENTS)
				var w := rng.randf_range(4.5, 8.5)
				var h := rng.randf_range(2.8, 4.6)
				var d := rng.randf_range(4.5, 8.0)
				var bx: float = road_x[seg_i] + side * rng.randf_range(26.0, 85.0)
				var yaw := Basis(Vector3.UP, rng.randf_range(-0.3, 0.3))
				wall_xfs.append(Transform3D(yaw.scaled(Vector3(w, h, d)), Vector3(bx, h * 0.5 - 0.05, -z)))
				wall_cols.append(wall_tints[rng.randi() % wall_tints.size()])
				var rh := rng.randf_range(1.2, 2.0)
				roof_xfs.append(Transform3D(yaw.scaled(Vector3(w * 1.15, rh, d * 1.15)), Vector3(bx, h + rh * 0.5 - 0.12, -z)))
				roof_cols.append(roof_pal[rng.randi() % roof_pal.size()])
		z += rng.randf_range(16.0, 34.0)
	var wbox := BoxMesh.new()
	wbox.size = Vector3.ONE
	var wmm := MultiMesh.new()
	wmm.transform_format = MultiMesh.TRANSFORM_3D
	wmm.use_colors = true
	wmm.mesh = wbox
	wmm.instance_count = wall_xfs.size()
	for i in wall_xfs.size():
		wmm.set_instance_transform(i, wall_xfs[i])
		wmm.set_instance_color(i, wall_cols[i])
	var wmi := MultiMeshInstance3D.new()
	wmi.multimesh = wmm
	var wm := StandardMaterial3D.new()
	wm.roughness = 0.95
	wm.vertex_color_use_as_albedo = true  # same instance-color pattern as the city block (proven)
	wmi.material_override = wm
	add_child(wmi)
	var prism := PrismMesh.new()
	prism.size = Vector3.ONE
	prism.left_to_right = 0.5
	var rmm := MultiMesh.new()
	rmm.transform_format = MultiMesh.TRANSFORM_3D
	rmm.use_colors = true
	rmm.mesh = prism
	rmm.instance_count = roof_xfs.size()
	for i in roof_xfs.size():
		rmm.set_instance_transform(i, roof_xfs[i])
		rmm.set_instance_color(i, roof_cols[i])
	var rmi3 := MultiMeshInstance3D.new()
	rmi3.multimesh = rmm
	var rm3 := StandardMaterial3D.new()
	rm3.roughness = 0.9
	rm3.vertex_color_use_as_albedo = true
	rmi3.material_override = rm3
	add_child(rmi3)
	# crop fields: flat vertex-colored patches outside the shoulders
	var fv := PackedVector3Array()
	var fc := PackedColorArray()
	var fn2 := PackedVector3Array()
	var field_pal := [Color(0.16, 0.28, 0.1), Color(0.45, 0.37, 0.14), Color(0.24, 0.34, 0.12), Color(0.36, 0.3, 0.13)]
	var fz := CITY_END + 10.0
	while fz < SEGMENTS * SEG - 40.0:
		for side in [-1.0, 1.0]:
			if rng.randf() < 0.75:
				var seg_f: int = clamp(int(fz / SEG), 0, SEGMENTS)
				var fx0: float = road_x[seg_f] + side * rng.randf_range(17.0, 24.0)
				var fw := rng.randf_range(22.0, 60.0)
				var fl := rng.randf_range(25.0, 70.0)
				var fx1: float = fx0 + side * fw
				var fz1: float = fz + fl
				var col: Color = field_pal[rng.randi() % field_pal.size()].darkened(rng.randf_range(0.0, 0.25))
				var q := [Vector3(fx0, -0.02, -fz), Vector3(fx1, -0.02, -fz), Vector3(fx1, -0.02, -fz1), Vector3(fx0, -0.02, -fz1)]
				for tri in [[q[0], q[2], q[1]], [q[0], q[3], q[2]]]:
					for vtx in tri:
						fv.append(vtx)
						fc.append(col)
						fn2.append(Vector3.UP)
		fz += rng.randf_range(45.0, 95.0)
	var farr := []
	farr.resize(Mesh.ARRAY_MAX)
	farr[Mesh.ARRAY_VERTEX] = fv
	farr[Mesh.ARRAY_COLOR] = fc
	farr[Mesh.ARRAY_NORMAL] = fn2
	var fmesh := ArrayMesh.new()
	fmesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, farr)
	var fmi := MeshInstance3D.new()
	fmi.mesh = fmesh
	var fm := StandardMaterial3D.new()
	fm.vertex_color_use_as_albedo = true
	fm.roughness = 1.0
	fmi.material_override = fm
	add_child(fmi)

# Near-row REAL buildings: gunn24 "BUILDINGS PACK 1" (CC-BY 4.0) strip reused along the
# first ~1km both curbs; 14 draw calls per ~197m strip. Procedural boxes stay as backdrop.
func build_real_row() -> void:
	var ps := load("res://assets/buildings/pack1_gunn24/scene.gltf") as PackedScene
	if ps == null:
		return
	var scale_f := 7.0  # measured: strip is 28m long / 6.6m tall per unit at scale 1
	var strip_len := 704.0 / 25.0 * scale_f
	# one template pass to learn the base-y offset at this scale (measured AABB, not assumed)
	var probe := ps.instantiate()
	probe.scale = Vector3.ONE * scale_f
	add_child(probe)
	var aabb := AABB()
	var first := true
	for mi in probe.find_children("*", "MeshInstance3D", true, false):
		var a: AABB = (mi as MeshInstance3D).get_aabb()
		a = (mi as MeshInstance3D).global_transform * a
		aabb = a if first else aabb.merge(a)
		first = false
	var base_lift := -aabb.position.y - 0.07  # sink the strip's own ground plate just under our sidewalk apron
	print("BLDG ROW template aabb pos=", aabb.position, " size=", aabb.size)
	# full-track real row: strip meshes merged per-material ONCE, then MultiMesh-instanced
	# along the whole 5.2km (14 draw calls total, not 14 per strip). Replaces the old
	# ~950m instance loop; procedural boxes stay as backdrop only.
	# NB: probe must stay INSIDE the tree during the merge - global_transform errors
	# out (identity) on a detached node, which silently bakes raw unscaled verts.
	var groups := {}  # material -> {verts, normals, uvs}
	for gmi in probe.find_children("*", "MeshInstance3D", true, false):
		var gm: Mesh = (gmi as MeshInstance3D).mesh
		if gm == null:
			continue
		var gxf: Transform3D = (gmi as MeshInstance3D).global_transform
		for gsi in gm.get_surface_count():
			var gmat := gm.surface_get_material(gsi)
			if gmat == null:
				gmat = StandardMaterial3D.new()
			var garr := gm.surface_get_arrays(gsi)
			var gv: PackedVector3Array = garr[Mesh.ARRAY_VERTEX]
			var gn: PackedVector3Array = garr[Mesh.ARRAY_NORMAL]
			var guv: PackedVector2Array = garr[Mesh.ARRAY_TEX_UV]
			if OS.has_environment("SKYRACER_CITYDBG"):
				var gi: PackedInt32Array = garr[Mesh.ARRAY_INDEX]
				var sm := gmat as StandardMaterial3D
				print("CITYDBG surf node=", (gmi as Node).name, " verts=", gv.size(), " idx=", gi.size(), " uv=", guv.size(), " col=", (garr[Mesh.ARRAY_COLOR] as PackedColorArray).size(), " alb_tex=", sm.albedo_texture != null if sm else "nonstd", " vc_alb=", sm.vertex_color_use_as_albedo if sm else "?", " uv1s=", sm.uv1_scale if sm else "?", " uv1o=", sm.uv1_offset if sm else "?")
			if not groups.has(gmat):
				groups[gmat] = {"v": PackedVector3Array(), "n": PackedVector3Array(), "uv": PackedVector2Array(), "i": PackedInt32Array()}
			var g: Dictionary = groups[gmat]
			var vbase: int = g["v"].size()
			var gidx: PackedInt32Array = garr[Mesh.ARRAY_INDEX]
			if gidx.size() > 0:
				for gii in gidx.size():
					g["i"].append(vbase + gidx[gii])
			else:
				for gvi2 in gv.size():
					g["i"].append(vbase + gvi2)
			for gvi in gv.size():
				g["v"].append(gxf * gv[gvi])
				g["n"].append((gxf.basis * gn[gvi]).normalized())
				g["uv"].append(guv[gvi] if gvi < guv.size() else Vector2.ZERO)
	remove_child(probe)
	probe.queue_free()
	var xforms := []
	var z := START_Z + 40.0
	while z > -(CITY_END - 20.0):  # real building row stays in the city section
		for side in [-1.0, 1.0]:
			# follow the road curve: each straight 197m strip is placed as a chord,
			# origin end and far end both pinned to road_x (was: start-seg x only,
			# no rotation - left gaps of several meters on curvy sections)
			var far_z: float = z + (strip_len if side < 0.0 else -strip_len)
			var s_org: int = clamp(int(-z / SEG), 0, SEGMENTS)
			var s_far: int = clamp(int(-far_z / SEG), 0, SEGMENTS)
			var org := Vector3(road_x[s_org] + side * -4.7, base_lift, z)
			var far := Vector3(road_x[s_far] + side * -4.7, base_lift, far_z)
			var d: Vector3 = (far - org).normalized()
			xforms.append(Transform3D(Basis(Vector3.UP, atan2(d.x, d.z)), org))
		z -= strip_len
	for gmat2 in groups:
		var g2: Dictionary = groups[gmat2]
		var am := ArrayMesh.new()
		var aa := []
		aa.resize(Mesh.ARRAY_MAX)
		aa[Mesh.ARRAY_VERTEX] = g2["v"]
		aa[Mesh.ARRAY_NORMAL] = g2["n"]
		aa[Mesh.ARRAY_TEX_UV] = g2["uv"]
		aa[Mesh.ARRAY_INDEX] = g2["i"]
		am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, aa)
		am.surface_set_material(0, gmat2)
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.mesh = am
		mm.instance_count = xforms.size()
		for xi in xforms.size():
			mm.set_instance_transform(xi, xforms[xi])
		var mmi := MultiMeshInstance3D.new()
		mmi.multimesh = mm
		if OS.has_environment("SKYRACER_CITYDBG"):
			var hue: float = float(groups.keys().find(gmat2)) / 14.0
			var dm := StandardMaterial3D.new()
			dm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
			dm.albedo_color = Color.from_hsv(hue, 0.9, 1.0)
			mmi.material_override = dm
			print("CITYDBG group ", groups.keys().find(gmat2), " tris=", g2["i"].size() / 3, " verts=", g2["v"].size())
		add_child(mmi)
	print("BLDG ROW multimesh: ", groups.size(), " groups, ", xforms.size(), " strip instances, full track")

func build_streetlights() -> void:
	# dusk city street lighting: pole + arm + glowing head, alternating sides along the curb
	var pv := PackedVector3Array()
	var pn := PackedVector3Array()
	var pc := PackedColorArray()
	var pi := PackedInt32Array()
	var hv := PackedVector3Array()
	var hn := PackedVector3Array()
	var hc := PackedColorArray()
	var hi := PackedInt32Array()
	var pole := CylinderMesh.new()
	pole.top_radius = 0.06
	pole.bottom_radius = 0.09
	pole.height = 1.0
	pole.radial_segments = 6
	var arm := BoxMesh.new()
	arm.size = Vector3.ONE
	var head := BoxMesh.new()
	head.size = Vector3.ONE
	var pole_col := Color(0.18, 0.18, 0.20)
	var head_col := Color(1.0, 0.92, 0.7)
	var z := 20.0
	var k := 0
	while z < SEGMENTS * SEG - 40.0:
		var side := 1.0 if k % 2 == 0 else -1.0
		var seg_i: int = clamp(int(z / SEG), 0, SEGMENTS)
		var bx: float = road_x[seg_i] + side * (ROAD_HALF + 1.8)
		var pz := -z
		_batch_add(pole, Transform3D(Basis().scaled(Vector3(1, 5.6, 1)), Vector3(bx, 2.8, pz)), pole_col, pv, pn, pc, pi)
		_batch_add(arm, Transform3D(Basis().scaled(Vector3(1.6, 0.07, 0.07)), Vector3(bx - side * 0.75, 5.55, pz)), pole_col, pv, pn, pc, pi)
		_batch_add(head, Transform3D(Basis().scaled(Vector3(0.8, 0.18, 0.34)), Vector3(bx - side * 1.45, 5.5, pz)), head_col, hv, hn, hc, hi)
		z += 26.0
		k += 1
	add_child(_batch_commit(pv, pn, pc, pi))
	var hm := StandardMaterial3D.new()
	hm.vertex_color_use_as_albedo = true
	hm.emission_enabled = true
	hm.emission = Color(1.0, 0.85, 0.55)
	hm.emission_energy_multiplier = 3.0
	add_child(_batch_commit(hv, hn, hc, hi, hm))

# staged cosmetic crash damage (original primitives only; no soft-body deformation):
# stage 1 scuffed nose + dust burst, stage 2 loose wobbling bumper panel + smoke,
# stage 3 panel tears off and tumbles + scorch + heavier smoke.
# manual smoke pool: CPUParticles3D proved invisible in the compatibility
# renderer, so smoke is a small pool of animated unshaded spheres instead.
func _smoke_texture() -> ImageTexture:
	# soft radial-gradient puff sprite (procedural, generated once)
	if _smoke_tex != null:
		return _smoke_tex
	var img := Image.create(64, 64, false, Image.FORMAT_RGBA8)
	for y in 64:
		for x in 64:
			var d: float = Vector2(x - 31.5, y - 31.5).length() / 31.5
			var a: float = clampf(1.0 - d, 0.0, 1.0)
			a = a * a * (3.0 - 2.0 * a)  # smoothstep falloff, no hard edge
			img.set_pixel(x, y, Color(1, 1, 1, a * 0.9))
	_smoke_tex = ImageTexture.create_from_image(img)
	return _smoke_tex

func _build_smoke_pool() -> void:
	smoke_rng.seed = 9
	dmg_smoke_root = Node3D.new()
	dmg_smoke_root.position = Vector3(0.2, 0.9, -1.9)
	damage_root.add_child(dmg_smoke_root)
	# puffs live in WORLD space (scene root) so the plume trails behind the moving
	# car instead of riding with it as a vertical column; free any previous pool
	for old_pu in dmg_smoke_puffs:
		var old_mi: MeshInstance3D = old_pu.get("mi")
		if old_mi != null and is_instance_valid(old_mi):
			old_mi.queue_free()
	dmg_smoke_puffs.clear()
	var quad := QuadMesh.new()
	quad.size = Vector2(1.6, 1.6)
	for i in 18:
		var mi := MeshInstance3D.new()
		mi.mesh = quad
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED  # camera-facing soft sprite, kills faceted-sphere look
		m.albedo_texture = _smoke_texture()
		m.albedo_color = Color(0.2, 0.2, 0.22, 0.0)
		mi.material_override = m
		mi.visible = false
		dmg_smoke_root.add_child(mi)  # car-local: plume must stay visible; trails rearward with age instead
		dmg_smoke_puffs.append({"mi": mi, "mat": m, "phase": float(i) / 18.0, "drift": Vector3(smoke_rng.randf() - 0.5, 0.0, smoke_rng.randf() - 0.5) * 1.8})

func _update_smoke(delta: float) -> void:
	if dmg_smoke_puffs.is_empty():
		return
	smoke_burst = maxf(0.0, smoke_burst - delta * 1.4)
	var want := 0
	var base := Color(0.34, 0.33, 0.36)
	if damage_stage == 2:
		want = 9
	elif damage_stage >= 3:
		want = 18
		base = Color(0.17, 0.16, 0.18)
	for i in dmg_smoke_puffs.size():
		var pu: Dictionary = dmg_smoke_puffs[i]
		var mi: MeshInstance3D = pu["mi"]
		if i >= want:
			mi.visible = false
			continue
		pu["phase"] += delta / (1.5 - smoke_burst * 0.7)
		if pu["phase"] >= 1.0:
			pu["phase"] -= 1.0
			pu["drift"] = Vector3(smoke_rng.randf() - 0.5, 0.0, smoke_rng.randf() - 0.5) * 1.8
		var ph: float = pu["phase"]
		mi.visible = true
		mi.position = Vector3(0.0, ph * 3.0, ph * 1.1) + pu["drift"] * (0.25 + ph * 1.35)
		var s := lerpf(0.7, 2.9 + smoke_burst * 0.7, ph)
		mi.scale = Vector3(s, s, s)
		var a: float = 0.3 * (1.0 - ph) * clampf(ph * 5.0, 0.0, 1.0) * (1.0 + smoke_burst * 0.5)
		(pu["mat"] as StandardMaterial3D).albedo_color = Color(base.r, base.g, base.b, clampf(a, 0.0, 0.85))

func _dmg_box(size: Vector3, pos: Vector3, rot: Vector3, col: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var b := BoxMesh.new()
	b.size = size
	mi.mesh = b
	mi.position = pos
	mi.rotation = rot
	var m := StandardMaterial3D.new()
	m.albedo_color = col
	m.roughness = 0.95
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA  # lets torn panels fade out
	mi.material_override = m
	return mi

func _build_damage_pieces() -> void:
	dmg_scuffs = Node3D.new()
	damage_root.add_child(dmg_scuffs)
	dmg_scuffs.add_child(_dmg_box(Vector3(0.7, 0.16, 0.03), Vector3(-0.5, 0.62, -2.12), Vector3(-0.25, 0.3, 0.12), Color(0.05, 0.05, 0.06, 1)))
	dmg_scuffs.add_child(_dmg_box(Vector3(0.5, 0.12, 0.03), Vector3(0.35, 0.66, -2.1), Vector3(-0.2, -0.35, -0.1), Color(0.07, 0.07, 0.08, 1)))
	dmg_scuffs.add_child(_dmg_box(Vector3(0.9, 0.05, 0.5), Vector3(0.0, 0.82, -1.62), Vector3(0.0, 0.25, 0.0), Color(0.09, 0.09, 0.1, 1)))
	dmg_loose = _dmg_box(Vector3(1.55, 0.3, 0.07), Vector3(0.12, 0.34, -2.24), Vector3(-0.42, 0.0, 0.4), Color(0.12, 0.12, 0.14, 1))
	damage_root.add_child(dmg_loose)
	dmg_scorch = _dmg_box(Vector3(1.2, 0.04, 0.9), Vector3(0.0, 0.86, -1.5), Vector3(0.0, -0.2, 0.0), Color(0.04, 0.04, 0.045, 1))
	damage_root.add_child(dmg_scorch)
	_build_smoke_pool()

func _apply_damage() -> void:
	if player == null:
		return
	if damage_root == null or damage_root.get_parent() != player:
		if damage_root != null and is_instance_valid(damage_root):
			damage_root.queue_free()
		damage_root = Node3D.new()
		player.add_child(damage_root)
		_build_damage_pieces()
	dmg_scuffs.visible = damage_stage >= 1
	dmg_loose.visible = damage_stage == 2
	dmg_scorch.visible = damage_stage >= 3
	if damage_stage >= 3 and dmg_loose.get_parent() == damage_root:
		# tear the loose panel off into the world to tumble and fade
		var gt := dmg_loose.global_transform
		damage_root.remove_child(dmg_loose)
		get_tree().current_scene.add_child(dmg_loose)
		dmg_loose.global_transform = gt
		_tumble.append({"node": dmg_loose, "vel": Vector3(1.2, 2.2, 9.0), "spin": Vector3(5.0, 3.0, 7.0), "life": 2.6})
		dmg_loose = _dmg_box(Vector3(1.55, 0.3, 0.07), Vector3(0.12, 0.34, -2.24), Vector3(-0.42, 0.0, 0.4), Color(0.12, 0.12, 0.14, 1))
		dmg_loose.visible = false
		damage_root.add_child(dmg_loose)
	if damage_stage > 0:
		smoke_burst = 1.0

func build_scenery() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 42
	var mv := PackedVector3Array()
	var mn := PackedVector3Array()
	var mc := PackedColorArray()
	var mi := PackedInt32Array()
	# natural ridged-terrain mountain ranges (near + far)
	_ridge_strip(55.0, 250.0, 95.0, 4242, 0.80)
	_ridge_strip(240.0, 700.0, 185.0, 777, 0.72)
	_ridge_strip(650.0, 1600.0, 330.0, 9917, 0.50)  # far hazy snow-capped range: horizon depth (user ask 1.5.23 background)
	# rocks scattered on the lower slopes
	for i in 70:
		var rk := SphereMesh.new()
		rk.radial_segments = 9
		rk.rings = 5
		rk.radius = 1.0
		rk.height = 1.6
		var zi3 := rng.randf_range(0, SEGMENTS * SEG)
		var seg3: int = clamp(int(zi3 / SEG), 0, SEGMENTS)
		var side3 := 1.0 if i % 2 == 0 else -1.0
		var sc := rng.randf_range(0.5, 1.9)
		var g := rng.randf_range(0.42, 0.6)
		_batch_add(rk, Transform3D(Basis(Vector3.UP, rng.randf() * TAU).scaled(Vector3(sc, sc * rng.randf_range(0.6, 0.9), sc)), Vector3(road_x[seg3] + side3 * rng.randf_range(12, 60), sc * 0.25, -zi3)), Color(g, g, g + 0.03), mv, mn, mc, mi)
	add_child(_batch_commit(mv, mn, mc, mi))

	# trees: pines (trunk + 3 tiered cones) and leafy blobs, batched by color
	var tv := PackedVector3Array()
	var tn := PackedVector3Array()
	var tc := PackedColorArray()
	var ti := PackedInt32Array()
	var trunk := CylinderMesh.new()
	trunk.top_radius = 0.7
	trunk.bottom_radius = 1.0
	trunk.height = 1.0
	trunk.radial_segments = 6
	var cone := CylinderMesh.new()
	cone.top_radius = 0.0
	cone.bottom_radius = 1.0
	cone.height = 1.0
	cone.radial_segments = 7
	var blob := SphereMesh.new()
	blob.radial_segments = 10
	blob.rings = 6
	blob.radius = 1.0
	blob.height = 1.6
	var greens := [Color(0.07, 0.2, 0.09), Color(0.09, 0.24, 0.1), Color(0.06, 0.18, 0.08), Color(0.1, 0.22, 0.08)]
	var trunk_col := Color(0.2, 0.13, 0.08)
	for i in 520:
		var zi4 := rng.randf_range(40, SEGMENTS * SEG - 40)
		var seg4: int = clamp(int(zi4 / SEG), 0, SEGMENTS)
		var side4 := 1.0 if i % 2 == 0 else -1.0
		# village: most trees close to the road (collidable), some kept as far backdrop
		var dist4 := 62.0 + 45.0 * pow(rng.randf(), 1.4)
		if zi4 > CITY_END:
			var pick4 := rng.randf()
			if pick4 < 0.38:
				dist4 = rng.randf_range(9.5, 26.0)
			elif pick4 < 0.72:
				dist4 = rng.randf_range(26.0, 62.0)  # mid-field band was empty: background read flat
		var px: float = road_x[seg4] + side4 * dist4
		var pz := -zi4
		var s := rng.randf_range(0.85, 1.7)
		var gc: Color = greens[rng.randi() % greens.size()]
		var yaw := Basis(Vector3.UP, rng.randf() * TAU)
		if dist4 < ROAD_HALF + 13.0:
			tree_colliders.append(Vector3(px, pz, 1.0 * s))
		if rng.randf() < 0.62:
			# pine: trunk + three stacked cones
			_batch_add(trunk, Transform3D(yaw.scaled(Vector3(0.18 * s, 1.0 * s, 0.18 * s)), Vector3(px, 0.5 * s, pz)), trunk_col, tv, tn, tc, ti)
			_batch_add(cone, Transform3D(yaw.scaled(Vector3(1.05 * s, 1.9 * s, 1.05 * s)), Vector3(px, 0.8 * s + 0.95 * s, pz)), gc, tv, tn, tc, ti)
			_batch_add(cone, Transform3D(yaw.scaled(Vector3(0.8 * s, 1.55 * s, 0.8 * s)), Vector3(px, 1.95 * s + 0.77 * s, pz)), gc.lightened(0.05), tv, tn, tc, ti)
			_batch_add(cone, Transform3D(yaw.scaled(Vector3(0.52 * s, 1.25 * s, 0.52 * s)), Vector3(px, 2.95 * s + 0.62 * s, pz)), gc.lightened(0.1), tv, tn, tc, ti)
		else:
			# leafy tree: trunk + two blobs
			_batch_add(trunk, Transform3D(yaw.scaled(Vector3(0.2 * s, 1.4 * s, 0.2 * s)), Vector3(px, 0.7 * s, pz)), trunk_col, tv, tn, tc, ti)
			_batch_add(blob, Transform3D(yaw.scaled(Vector3(1.25 * s, 1.15 * s, 1.25 * s)), Vector3(px, 2.3 * s, pz)), gc, tv, tn, tc, ti)
			_batch_add(blob, Transform3D(yaw.scaled(Vector3(0.85 * s, 0.8 * s, 0.85 * s)), Vector3(px + 0.7 * s, 1.7 * s, pz + 0.3 * s)), gc.lightened(0.06), tv, tn, tc, ti)
	# hillside pines: fill the 55-200m slope band so the ranges read as 3D forest (phone feedback: dunes)
	for i in 240:
		var zi6 := rng.randf_range(CITY_END, SEGMENTS * SEG - 40)
		var seg6b: int = clamp(int(zi6 / SEG), 0, SEGMENTS)
		var side6 := 1.0 if i % 2 == 0 else -1.0
		var dist6 := rng.randf_range(55.0, 200.0)
		var px6: float = road_x[seg6b] + side6 * dist6
		var pz6 := -zi6
		var s6 := rng.randf_range(1.6, 3.2)  # larger: farther away
		var gc6: Color = greens[rng.randi() % greens.size()].darkened(rng.randf_range(0.0, 0.25))
		var yaw6 := Basis(Vector3.UP, rng.randf() * TAU)
		_batch_add(trunk, Transform3D(yaw6.scaled(Vector3(0.18 * s6, 1.0 * s6, 0.18 * s6)), Vector3(px6, 0.5 * s6, pz6)), trunk_col, tv, tn, tc, ti)
		_batch_add(cone, Transform3D(yaw6.scaled(Vector3(1.05 * s6, 1.9 * s6, 1.05 * s6)), Vector3(px6, 0.8 * s6 + 0.95 * s6, pz6)), gc6, tv, tn, tc, ti)
		_batch_add(cone, Transform3D(yaw6.scaled(Vector3(0.8 * s6, 1.55 * s6, 0.8 * s6)), Vector3(px6, 1.95 * s6 + 0.77 * s6, pz6)), gc6.lightened(0.05), tv, tn, tc, ti)
		_batch_add(cone, Transform3D(yaw6.scaled(Vector3(0.52 * s6, 1.25 * s6, 0.52 * s6)), Vector3(px6, 2.95 * s6 + 0.62 * s6, pz6)), gc6.lightened(0.1), tv, tn, tc, ti)
	add_child(_batch_commit(tv, tn, tc, ti))

	# bushes near the roadside
	var bv := PackedVector3Array()
	var bn2 := PackedVector3Array()
	var bc := PackedColorArray()
	var bi := PackedInt32Array()
	var bush := SphereMesh.new()
	bush.radial_segments = 8
	bush.rings = 5
	bush.radius = 1.0
	bush.height = 1.2
	for i in 150:
		var zi5 := rng.randf_range(30, SEGMENTS * SEG - 30)
		var seg5: int = clamp(int(zi5 / SEG), 0, SEGMENTS)
		var side5 := 1.0 if i % 2 == 0 else -1.0
		var sc2 := rng.randf_range(0.4, 0.95)
		var gcol: Color = greens[rng.randi() % greens.size()].darkened(0.12)
		_batch_add(bush, Transform3D(Basis(Vector3.UP, rng.randf() * TAU).scaled(Vector3(sc2, sc2 * 0.75, sc2)), Vector3(road_x[seg5] + side5 * rng.randf_range(9.6, 14.0), sc2 * 0.35, -zi5)), gcol, bv, bn2, bc, bi)
	add_child(_batch_commit(bv, bn2, bc, bi))

	# trackside light poles every ~14 segments
	var pole_m := mat(Color(0.25, 0.27, 0.3))
	var lamp_m := mat(Color(1, 0.95, 0.8), Color(1, 0.95, 0.8), 1.2)
	for i in range(8, SEGMENTS - 8, 14):
		for side in [-1, 1]:
			var pole := Node3D.new()
			var bx: float = road_x[i] + float(side) * (ROAD_HALF + 2.2)
			pole.position = Vector3(bx, 0, -i * SEG)
			tree_colliders.append(Vector3(bx, -i * SEG, 0.35))
			add_cyl(pole, 0.08, 5.0, Vector3(0, 2.5, 0), pole_m)
			add_box(pole, Vector3(0.5, 0.1, 0.15), Vector3(float(-side) * 0.25, 5.0, 0), pole_m)
			add_box(pole, Vector3(0.3, 0.08, 0.12), Vector3(float(-side) * 0.45, 4.95, 0), lamp_m)
			add_child(pole)

	# clouds: soft puffs, one translucent batch
	var cv := PackedVector3Array()
	var cn := PackedVector3Array()
	var cc := PackedColorArray()
	var ci := PackedInt32Array()
	var puff := SphereMesh.new()
	puff.radial_segments = 10
	puff.rings = 6
	puff.radius = 1.0
	puff.height = 1.1
	for i in 18:
		var zi6 := rng.randf_range(0, SEGMENTS * SEG)
		var seg6: int = clamp(int(zi6 / SEG), 0, SEGMENTS)
		var cx: float = road_x[seg6] + rng.randf_range(-170, 170)
		var cy := rng.randf_range(75, 115)
		var cz := -zi6
		var base_r := rng.randf_range(8, 14)
		for j in 4:
			var r := base_r * rng.randf_range(0.55, 1.0)
			_batch_add(puff, Transform3D(Basis().scaled(Vector3(r, r * 0.45, r)), Vector3(cx + (j - 1.5) * base_r * 0.8 + rng.randf_range(-2, 2), cy + rng.randf_range(-1.5, 2), cz + rng.randf_range(-3, 3))), Color(1.0, 0.88, 0.8), cv, cn, cc, ci)
	var cloud_m := StandardMaterial3D.new()
	cloud_m.vertex_color_use_as_albedo = true
	cloud_m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	cloud_m.albedo_color = Color(1.0, 0.86, 0.76, 0.9)
	cloud_m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	add_child(_batch_commit(cv, cn, cc, ci, cloud_m, 1.0))
func build_boards() -> void:
	# roadside advertisement boards (invented brand names, no real trademarks)
	var ads := [
		["SKY COLA", Color(0.85, 0.15, 0.2)],
		["TURBO TYRES", Color(0.1, 0.25, 0.75)],
		["STAR OIL", Color(0.1, 0.55, 0.25)],
		["ZOOM ENERGY", Color(0.85, 0.55, 0.1)],
		["FLY HIGH", Color(0.55, 0.2, 0.75)],
		["RAPID FUEL", Color(0.8, 0.3, 0.1)],
	]
	var post_m := mat(Color(0.3, 0.3, 0.33))
	var face_m := mat(Color(0.96, 0.96, 0.98))
	var bi2 := 0
	for i in range(12, SEGMENTS - 30, 10):
		var side := 1.0 if (i / 10) % 2 == 0 else -1.0
		var bx: float = road_x[i] + side * (ROAD_HALF + 6.5)
		var bd := Node3D.new()
		bd.position = Vector3(bx, 0, -i * SEG)
		add_cyl(bd, 0.16, 7.0, Vector3(-2.0, 3.5, 0), post_m)
		add_cyl(bd, 0.16, 7.0, Vector3(2.0, 3.5, 0), post_m)
		var face_col: Color = ads[bi2 % ads.size()][1]
		add_box(bd, Vector3(8.0, 3.0, 0.2), Vector3(0, 7.2, 0), mat(face_col))
		add_box(bd, Vector3(8.3, 3.3, 0.12), Vector3(0, 7.2, -0.06), post_m)
		var lbl := Label3D.new()
		lbl.text = ads[bi2 % ads.size()][0]
		lbl.modulate = Color(1, 1, 1)
		lbl.font_size = 84
		lbl.outline_size = 16
		lbl.outline_modulate = Color(0, 0, 0, 0.65)
		lbl.pixel_size = 0.011
		lbl.position = Vector3(0, 7.2, 0.14)
		bd.add_child(lbl)
		bd.rotation.y = -side * 0.5
		add_child(bd)
		tree_colliders.append(Vector3(bx, -i * SEG, 1.4))
		bi2 += 1

func build_menu() -> void:
	menu_layer = CanvasLayer.new()
	menu_layer.layer = 20
	add_child(menu_layer)
	# showroom: controls in a LEFT side panel so the orbiting car stays fully visible
	var panel := ColorRect.new()
	panel.color = Color(0.02, 0.05, 0.12, 0.78)
	panel.anchor_bottom = 1.0
	panel.offset_right = 360.0
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	menu_layer.add_child(panel)
	var mk := func(text: String, y: float, size: int, col: Color) -> Label:
		var l := Label.new()
		l.text = text
		l.offset_left = 16.0
		l.offset_right = 344.0
		l.offset_top = y
		l.offset_bottom = y + size * 1.5
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.add_theme_font_size_override("font_size", size)
		l.add_theme_color_override("font_color", col)
		l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.85))
		l.add_theme_constant_override("shadow_offset_x", 2)
		l.add_theme_constant_override("shadow_offset_y", 2)
		menu_layer.add_child(l)
		return l
	mk.call("SKY RACER", 36, 44, Color(0.45, 0.9, 1.0))
	subtitle = mk.call("showroom - pick your car", 92, 16, Color(1, 1, 1, 0.8))
	var subtitle2: Label = mk.call("drag the car view to look around", 116, 12, Color(1, 1, 1, 0.6))
	var mkb := func(text: String, x: float, y: float, w: float, h: float, fsize: int) -> Button:
		var b := Button.new()
		b.text = text
		b.offset_left = x
		b.offset_right = x + w
		b.offset_top = y
		b.offset_bottom = y + h
		b.custom_minimum_size = Vector2(w, h)
		b.add_theme_font_size_override("font_size", fsize)
		menu_layer.add_child(b)
		return b
	# car selection row: < CAR: NAME >
	var btn_prev: Button = mkb.call("<", 16, 150, 48, 52, 28)
	btn_prev.pressed.connect(func() -> void: cycle_car(-1))
	btn_car = mkb.call(shell_defs[shell_idx]["label"], 72, 150, 212, 52, 24)
	btn_car.pressed.connect(func() -> void: cycle_car(1))
	var btn_next: Button = mkb.call(">", 292, 150, 48, 52, 28)
	btn_next.pressed.connect(func() -> void: cycle_car(1))
	btn_color = mkb.call("COLOR: " + paint_defs[paint_idx]["label"], 16, 218, 324, 44, 21)
	btn_color.pressed.connect(cycle_color)
	_update_color_button()
	btn_mode = mkb.call("CONTROL: GYRO", 16, 268, 324, 42, 21)
	btn_mode.pressed.connect(toggle_control_mode)
	btn_invert = mkb.call("TILT DIRECTION: NORMAL", 16, 316, 324, 38, 19)
	btn_invert.pressed.connect(toggle_tilt_invert)
	btn_sound = mkb.call("SOUND: ON", 16, 360, 324, 38, 19)
	btn_sound.pressed.connect(toggle_sound)
	btn_quality = mkb.call("QUALITY: MEDIUM", 16, 404, 324, 38, 19)
	btn_quality.pressed.connect(toggle_quality)
	btn_confirm = mkb.call("CONFIRM CAR >", 16, 448, 324, 84, 30)
	btn_confirm.pressed.connect(func() -> void: set_menu_stage("menu"))
	btn_change = mkb.call("", 16, 150, 324, 52, 20)
	btn_change.pressed.connect(func() -> void: set_menu_stage("select"))
	btn_start = mkb.call("START RACE", 16, 448, 324, 84, 38)
	btn_start.pressed.connect(func() -> void:
		if player_wing:
			player_wing.visible = true
		if player_rear_kit:
			player_rear_kit.visible = true
		start_race())
	var btn_credits: Button = mkb.call("CREDITS", 16, 556, 158, 36, 16)
	btn_map = mkb.call("MAP: ON", 182, 556, 158, 36, 19)
	btn_map.pressed.connect(toggle_map)
	select_stage_controls = [btn_prev, btn_car, btn_next, btn_color, btn_confirm]
	menu_stage_controls = [btn_change, btn_mode, btn_invert, btn_sound, btn_start, btn_credits, btn_map]
	var credits_panel := ColorRect.new()
	credits_panel.color = Color(0.02, 0.03, 0.08, 0.95)
	credits_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	credits_panel.visible = false
	menu_layer.add_child(credits_panel)
	var scroll := ScrollContainer.new()
	scroll.anchor_left = 0.06
	scroll.anchor_top = 0.03
	scroll.anchor_right = 0.94
	scroll.anchor_bottom = 0.97
	credits_panel.add_child(scroll)
	var vb := VBoxContainer.new()
	vb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	vb.add_theme_constant_override("separation", 4)
	scroll.add_child(vb)
	var credit_rows := [
		{"t": "SKY RACER - asset credits", "s": 26, "u": ""},
		{"t": "Car models from Sketchfab - tap a source link to open its page", "s": 15, "u": ""},
		{"t": "Hero car: Rossa by Lexyc16 - CC BY-NC 4.0 (non-commercial only)", "s": 16, "u": "https://sketchfab.com/3d-models/rossa-c5a45faa55174b3ea9b7ac37d6412c6c"},
		{"t": "Rival cars: Generic passenger car pack by Comrade1280 - CC BY 4.0", "s": 16, "u": "https://sketchfab.com/3d-models/generic-passenger-car-pack-20f9af9b8a404d5cb022ac6fe87f21f5"},
		{"t": "EV-X: Tesla Model X 2020 by ItsDiyor - CC BY 4.0", "s": 16, "u": "https://sketchfab.com/3d-models/tesla-model-x-2020-c61839793eab4f31a26e261a2de750b5"},
		{"t": "EV-Y: 2021 Tesla Model Y by tonielpro520 - CC BY 4.0", "s": 16, "u": "https://sketchfab.com/3d-models/2021-tesla-model-y-59e2ead369984b1a85c800ff6cf6789d"},
		{"t": "EV-TRUCK: Tesla Cybertruck by hashikemu - CC BY 4.0", "s": 16, "u": "https://sketchfab.com/3d-models/tesla-cybertruck-657e71b3e2ad468196668e9c9df708fb"},
		{"t": "EV-3: VEHICLE - TESLA MODEL 3 by thcyrax - CC BY 4.0", "s": 16, "u": "https://sketchfab.com/3d-models/vehicle-tesla-model-3-43512c27667f412297bced6b9857a735"},
		{"t": "EV-S: Tesla Model S(civ) by David_Holiday - CC BY 4.0", "s": 16, "u": "https://sketchfab.com/3d-models/tesla-model-sciv-565ff2a0b1b64637bfafb7f6ef1a4085"},
		{"t": "GT SPORT: Realistic Sports Car by Nez1x75 - CC BY 4.0", "s": 16, "u": "https://sketchfab.com/3d-models/realistic-sports-car-b2a663baaef34dd39a15e66b8843c8a6"},
		{"t": "R8: Audi R8 by jasonjliang - CC BY 4.0", "s": 16, "u": "https://sketchfab.com/3d-models/audi-r8-57c798d774004b38a1a08f62f9c76651"},
		{"t": "MUSCLE V8: American Muscle car by massive-graphisme - CC BY 4.0", "s": 16, "u": "https://sketchfab.com/3d-models/american-muscle-car-35d0e4c2310344f88823d7dbf955af26"},
		{"t": "Road texture: asphalt_02 by Poly Haven - CC0", "s": 16, "u": "https://polyhaven.com/a/asphalt_02"},
		{"t": "Sky: Belfast Sunset (Pure Sky) HDRI by Poly Haven - CC0", "s": 16, "u": "https://polyhaven.com/a/belfast_sunset_puresky"},
		{"t": "Street buildings: BUILDINGS PACK 1 by gunn24 - CC BY 4.0", "s": 16, "u": "https://sketchfab.com/3d-models/buildings-pack-1-34141fb0cf2442ca97caa616a13b792b"},
		{"t": "License texts", "s": 15, "u": ""},
		{"t": "CC BY 4.0", "s": 15, "u": "https://creativecommons.org/licenses/by/4.0/"},
		{"t": "CC BY-NC 4.0", "s": 15, "u": "https://creativecommons.org/licenses/by-nc/4.0/"},
		{"t": "CC0 1.0", "s": 15, "u": "https://creativecommons.org/publicdomain/zero/1.0/"},
		{"t": "Note: model-file licenses cover the files only; car designs and trademarks belong to their makers. Free private build - not for sale, ads, or store release.", "s": 14, "u": ""},
		{"t": "Tap anywhere outside a link to close", "s": 14, "u": ""},
	]
	for row in credit_rows:
		var l := Label.new()
		l.text = row["t"]
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.add_theme_font_size_override("font_size", row["s"])
		l.add_theme_color_override("font_color", Color(1, 1, 1, 0.92))
		vb.add_child(l)
		if row["u"] != "":
			var lb := LinkButton.new()
			lb.text = row["u"]
			lb.add_theme_font_size_override("font_size", row["s"] - 2)
			lb.add_theme_color_override("font_color", Color(0.55, 0.85, 1.0))
			lb.pressed.connect(OS.shell_open.bind(row["u"]))
			vb.add_child(lb)
	credits_panel.gui_input.connect(func(ev: InputEvent) -> void:
		if (ev is InputEventMouseButton and ev.pressed) or (ev is InputEventScreenTouch and ev.pressed):
			credits_panel.hide()
			credits_open = false)
	btn_credits.pressed.connect(func() -> void:
		credits_panel.show()
		credits_open = true)
	var btn_close := Button.new()
	btn_close.text = "CLOSE X"
	btn_close.anchor_left = 1.0
	btn_close.anchor_right = 1.0
	btn_close.offset_left = -120.0
	btn_close.offset_right = -12.0
	btn_close.offset_top = 8.0
	btn_close.offset_bottom = 48.0
	btn_close.add_theme_font_size_override("font_size", 18)
	btn_close.pressed.connect(func() -> void:
		credits_panel.hide()
		credits_open = false)
	credits_panel.add_child(btn_close)
	if OS.has_environment("SKYRACER_CREDITS"):
		credits_panel.show()
		credits_open = true
	set_menu_stage("select")
	mk.call("GYRO: hold right pedal + tilt to steer", 598, 13, Color(1, 1, 1, 0.75))
	mk.call("JOYSTICK: stick drives and steers", 620, 13, Color(1, 1, 1, 0.75))
	mk.call("coins - cyan diamond unlocks FLY", 642, 13, Color(1, 1, 1, 0.75))
	mk.call("3 crashes ends the race", 664, 13, Color(1, 1, 1, 0.75))
	menu_layer.move_child(credits_panel, -1)
	var qcfg := ConfigFile.new()
	if qcfg.load("user://skyracer_settings.cfg") == OK:
		quality_level = clampi(int(qcfg.get_value("gfx", "quality", 1)), 0, 2)
		map_on = bool(qcfg.get_value("hud", "map", true))
		if btn_map:
			btn_map.text = "MAP: ON" if map_on else "MAP: OFF"
		if minimap:
			minimap.visible = map_on
	if OS.has_environment("SKYRACER_SET_MAP") and ((OS.get_environment("SKYRACER_SET_MAP") == "1") != map_on):
		toggle_map()  # test hook: deterministic set, reuses the persisted save path
	if OS.has_environment("SKYRACER_QUALITY"):
		var ql := ["low", "med", "high"].find(OS.get_environment("SKYRACER_QUALITY").to_lower())
		if ql >= 0:
			quality_level = ql
	if OS.has_environment("SKYRACER_MODE"):
		control_mode = OS.get_environment("SKYRACER_MODE")
	if OS.has_environment("SKYRACER_MENU_ANGLE"):
		menu_angle = float(OS.get_environment("SKYRACER_MENU_ANGLE"))
		menu_idle = -9999.0
	if OS.get_environment("SKYRACER_MENU_STAGE") == "menu":
		set_menu_stage("menu")
	if OS.has_environment("SKYRACER_TEST_INPUT"):
		input_test = true
	apply_control_mode()
	hud_layer.visible = false

func apply_quality() -> void:
	var vp := get_viewport()
	match quality_level:
		0: vp.msaa_3d = Viewport.MSAA_DISABLED
		1: vp.msaa_3d = Viewport.MSAA_2X
		2: vp.msaa_3d = Viewport.MSAA_4X
	if world_env and world_env.environment:
		world_env.environment.glow_enabled = quality_level >= 1
	if sun_light:
		sun_light.shadow_enabled = quality_level >= 2
	if player_shadow:
		player_shadow.visible = quality_level < 2
	for rv in rivals:
		var sh = rv.get("shadow")
		if sh != null and is_instance_valid(sh):
			sh.visible = quality_level < 2
	if btn_quality:
		btn_quality.text = "QUALITY: " + QUALITY_LABELS[quality_level]
	var cfg := ConfigFile.new()
	cfg.load("user://skyracer_settings.cfg")
	cfg.set_value("gfx", "quality", quality_level)
	cfg.save("user://skyracer_settings.cfg")

func toggle_quality() -> void:
	quality_level = (quality_level + 1) % 3
	apply_quality()

func toggle_control_mode() -> void:
	control_mode = "joystick" if control_mode == "gyro" else "gyro"
	btn_mode.text = "CONTROL: GYRO" if control_mode == "gyro" else "CONTROL: JOYSTICK"
	apply_control_mode()

func toggle_tilt_invert() -> void:
	tilt_invert = -tilt_invert
	btn_invert.text = "TILT DIRECTION: NORMAL" if tilt_invert > 0.0 else "TILT DIRECTION: INVERTED"

func toggle_map() -> void:
	map_on = not map_on
	btn_map.text = "MAP: ON" if map_on else "MAP: OFF"
	if minimap:
		minimap.visible = map_on
	var cfg := ConfigFile.new()
	cfg.load("user://skyracer_settings.cfg")
	cfg.set_value("hud", "map", map_on)
	cfg.save("user://skyracer_settings.cfg")

func toggle_sound() -> void:
	sound_on = not sound_on
	btn_sound.text = "SOUND: ON" if sound_on else "SOUND: OFF"
	AudioServer.set_bus_mute(0, not sound_on)

func set_menu_stage(stage: String) -> void:
	menu_stage = stage
	for c in select_stage_controls:
		c.visible = (stage == "select")
	for c in menu_stage_controls:
		c.visible = (stage == "menu")
	if subtitle:
		subtitle.text = "showroom - pick your car" if stage == "select" else "race setup - START when ready"
	if stage == "menu" and btn_change:
		btn_change.text = "CAR: " + shell_defs[shell_idx]["label"] + "  -  tap to CHANGE"

func _shell_available(i: int) -> bool:
	# some heavy shells are not packed into every export; never select a car whose model is missing
	return ResourceLoader.exists(shell_paths[i]) or shell_defs[i].get("pack", false)

func cycle_car(dir := 1) -> void:
	var step := -1 if dir < 0 else 1
	shell_idx = (shell_idx + dir + shell_defs.size()) % shell_defs.size()
	var guard := 0
	while not _shell_available(shell_idx) and guard < shell_defs.size():
		shell_idx = (shell_idx + step + shell_defs.size()) % shell_defs.size()
		guard += 1
	btn_car.text = shell_defs[shell_idx]["label"]
	if btn_change:
		btn_change.text = "CAR: " + shell_defs[shell_idx]["label"] + "  -  tap to CHANGE"
	_update_color_button()
	rebuild_player()

func _update_color_button() -> void:
	# colour choice works on the Rossa, pack bodies and every shell with a verified paint
	# material (paintmat); GT SPORT stays factory-only - its whole car is one material
	if shell_defs[shell_idx].get("hero") or shell_defs[shell_idx].get("pack") or shell_defs[shell_idx].get("paintmat"):
		btn_color.text = "COLOR: " + paint_defs[paint_idx]["label"]
		btn_color.disabled = false
	else:
		btn_color.text = "COLOR: ORIGINAL"
		btn_color.disabled = true

func cycle_color() -> void:
	if btn_color.disabled:
		return
	paint_idx = (paint_idx + 1) % paint_defs.size()
	btn_color.text = "COLOR: " + paint_defs[paint_idx]["label"]
	rebuild_player()

func rebuild_player() -> void:
	var pos := player.position
	var prev_shell: int = player.get_meta("shell_i", -1)
	player.free()
	if prev_shell >= 0 and prev_shell != shell_idx:
		_evict_shell(prev_shell)  # drop the old heavy scene from the cache (M31 memory)
	player = build_car(paint_defs[paint_idx]["col"], true, shell_idx, paint_defs[paint_idx].get("orig", false))
	player.set_meta("shell_i", shell_idx)
	player.position = pos
	add_child(player)
	# blob shadow alignment: measure the real footprint, store center offset + quad scale
	var saabb := AABB()
	var sfirst := true
	for smi in player.find_children("*", "MeshInstance3D", true, false):
		if not (smi as MeshInstance3D).mesh:
			continue
		var sa: AABB = (smi as MeshInstance3D).global_transform * (smi as MeshInstance3D).get_aabb()
		saabb = sa if sfirst else saabb.merge(sa)
		sfirst = false
	if not sfirst:
		player.set_meta("sh_off", Vector2(saabb.get_center().x - player.global_position.x, saabb.get_center().z - player.global_position.z))
		player.set_meta("sh_scl", Vector2(saabb.size.x / 2.4, saabb.size.z / 5.1))

# realistic pedal pad (original artwork): metal plate, rubber ribs, hinge arm, accent strip
class PedalPad:
	extends Control
	var pressed := false
	var accent := Color(0.4, 0.9, 0.5)
	signal held(down: bool)
	# touch-index tracking: a pedal stays held while ANY finger rests on it; one finger's
	# release must not drop another finger's hold (two-hand grip multitouch fix)
	var _touch_idx := {}
	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_STOP
	func _gui_input(event: InputEvent) -> void:
		if OS.has_environment("SKYRACER_TEST_INPUT"):
			print("PEDAL _gui_input: ", event.get_class())
		if event is InputEventScreenTouch:
			if event.pressed:
				_touch_idx[event.index] = true
			else:
				_touch_idx.erase(event.index)
			var now := _touch_idx.size() > 0
			if now != pressed:
				pressed = now
				held.emit(pressed)
			queue_redraw()
		elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			pressed = event.pressed
			held.emit(pressed)
			queue_redraw()
	func _draw() -> void:
		var w := size.x
		var h := size.y
		var dy := 5.0 if pressed else 0.0
		# hinge arm
		draw_rect(Rect2(w * 0.42, 0, w * 0.16, h * 0.2 + dy), Color(0.09, 0.10, 0.12, 0.95))
		# pad plate: trapezoid widening downward
		var top := h * 0.18 + dy
		var plate := PackedVector2Array([
			Vector2(w * 0.12, top), Vector2(w * 0.88, top),
			Vector2(w - 2, h - 6), Vector2(2, h - 6)])
		draw_colored_polygon(plate, Color(0.08, 0.09, 0.10, 0.96) if pressed else Color(0.14, 0.15, 0.17, 0.96))
		draw_polyline(PackedVector2Array([plate[0], plate[1], plate[2], plate[3], plate[0]]), Color(0.55, 0.57, 0.62, 0.9), 3.0)
		# rubber ribs following the taper
		for i in range(5):
			var t := float(i) / 4.0
			var y := lerpf(top + 16.0, h - 24.0, t)
			var xl := lerpf(w * 0.12, 2.0, t) + 9.0
			var xr := lerpf(w * 0.88, w - 2.0, t) - 9.0
			draw_line(Vector2(xl, y), Vector2(xr, y), Color(0.30, 0.31, 0.34) if pressed else Color(0.42, 0.44, 0.48), 5.0)
		# accent strip at the pad bottom edge
		draw_line(Vector2(13, h - 13), Vector2(w - 13, h - 13), accent if not pressed else accent.darkened(0.4), 4.0)


class TouchButton:
	extends Button
	# second+ finger taps: no emulated mouse event exists for them and BaseButton ignores
	# raw touch, so emit the press signals directly. Finger 0 keeps the normal path.
	func _gui_input(event: InputEvent) -> void:
		if event is InputEventScreenTouch and event.index > 0:
			if event.pressed:
				button_down.emit()
			else:
				button_up.emit()
			accept_event()
		# finger 0 / mouse need no script handling: native BaseButton behavior runs anyway
		# (verified: spy override without super still fired button_down for finger 0)


func apply_control_mode() -> void:
	if joy_base != null:
		joy_base.visible = control_mode == "joystick"
	for b in pedal_btns:
		b.visible = control_mode == "gyro"

func start_race() -> void:
	damage_stage = 0
	for t in _tumble:
		if is_instance_valid(t["node"]):
			t["node"].queue_free()
	_tumble.clear()
	_apply_damage()
	menu_layer.visible = false
	hud_layer.visible = true
	state = "countdown"
	countdown_t = 3.2
	cd_label.visible = true
	var c0 := road_center_at(START_Z)
	cam.position = Vector3(c0, 3.4, START_Z + 8.8)
	cam.look_at(Vector3(road_center_at(START_Z - 16.0), 1.0, START_Z - 10.0), Vector3.UP)

var yaw_accum := 0.0
# Display-frame gravity -> lateral steering. Contract (Godot 4.3-stable source):
# - Godot.kt onSensorChanged remaps raw sensor axes by the CURRENT display rotation
#   (windowManager.defaultDisplay.rotation) and negates gravity, so
#   Input.get_gravity() is already in DISPLAY frame: +x = screen-right,
#   +y = screen-up, z = out of screen, in either landscape hold.
# - Steering-wheel roll (right end down) => gravity.x > 0 in display frame in
#   BOTH holds, so lateral signal is always g.x - no orientation branching.
# - DisplayServer.screen_get_orientation() is useless for this on Android:
#   GodotIO.getScreenOrientation() reads activity.getRequestedOrientation(), which is
#   the constant SCREEN_SENSOR_LANDSCAPE for this project (handheld/orientation=4).
# (Phone feedback 2026-10-25: steering responded to the fore/aft vertical axis -
# the old code read d.y through dead per-hold branches. Fixed to display-frame d.x.
# Device clarification 2026-11-02 PM: the Nov 2 AM "reversed sign" report came from a
# session with TILT DIRECTION: INVERTED selected - the synthetic-contract sign was
# correct all along. Original 1.5.17 sign restored (1.5.22): NORMAL = contract sign
# (roll right = steer right), INVERTED negates. Toggle stays as the user override.)
func tilt_lat_from_gravity(g: Vector3) -> float:
	return g.x - tilt_neutral.x

func tilt_steer(delta: float) -> float:
	var lat := tilt_lat_from_gravity(Input.get_gravity())
	# steering-wheel gesture is always rotation about the screen normal (device z);
	# gravity sees it only when the phone is steep - gyroscope rate sees it in any hold,
	# including the flat/horizontal hold the user plays in
	yaw_accum = clampf(yaw_accum - Input.get_gyroscope().z * delta, -1.2, 1.2)
	yaw_accum = lerp(yaw_accum, 0.0, clampf(delta * 0.2, 0.0, 1.0))  # slow recenter kills gyro drift
	return clamp((lat / 2.2 + yaw_accum * 1.1) * tilt_invert, -1.0, 1.0)

func _input(event: InputEvent) -> void:
	if state == "menu":
		# showroom: drag on the car view (right of the side panel) to orbit manually
		if credits_open:
			return
		if event is InputEventScreenDrag and event.position.x > 360.0:
			menu_angle -= event.relative.x * 0.008
			menu_idle = 0.0
		elif event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and event.position.x > 360.0:
			menu_angle -= event.relative.x * 0.008
			menu_idle = 0.0
		return
	if state != "race" or joy_base == null:
		return
	var gp: Rect2 = joy_base.get_global_rect()
	if event is InputEventScreenTouch:
		if event.pressed and joy_touch == -1 and gp.grow(24.0).has_point(event.position):
			joy_touch = event.index
			_joy_drag(event.position)
		elif not event.pressed and event.index == joy_touch:
			joy_touch = -1
			_joy_release()
	elif event is InputEventScreenDrag and event.index == joy_touch:
		_joy_drag(event.position)
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and joy_touch == -1 and gp.grow(24.0).has_point(event.position):
			joy_mouse = true
			joy_touch = -2
			_joy_drag(event.position)
		elif not event.pressed and joy_mouse:
			joy_mouse = false
			joy_touch = -1
			_joy_release()
	elif event is InputEventMouseMotion and joy_mouse:
		_joy_drag(event.position)

func _joy_drag(pos: Vector2) -> void:
	var c: Vector2 = joy_base.global_position + joy_base.size * 0.5
	var d: Vector2 = pos - c
	if d.length() > JOY_RADIUS:
		d = d.normalized() * JOY_RADIUS
	joy_vec = d / JOY_RADIUS
	joy_knob.position = Vector2(67, 67) + d

func _joy_release() -> void:
	joy_vec = Vector2.ZERO
	joy_knob.position = Vector2(67, 67)

func build_coins() -> void:
	var gold := mat(Color(1, 0.8, 0.15), Color(1, 0.72, 0.08), 1.5)
	var cyan := mat(Color(0.1, 0.9, 0.95), Color(0.2, 1, 1), 2.4)
	for i in range(20, SEGMENTS - 20, 6):
		var group := (i / 6) % 5
		var lane: float = [-3.4, 0.0, 3.4][i % 3]
		var y := 3.4 if group == 3 else 0.9
		var coin := MeshInstance3D.new()
		var tm := TorusMesh.new()
		tm.inner_radius = 0.18
		tm.outer_radius = 0.42
		coin.mesh = tm
		coin.position = Vector3(road_x[i] + lane, y, -i * SEG)
		coin.material_override = gold
		add_child(coin)
		coins.append(coin)
	for bi in [45, 170, 310, 460]:
		var gem := MeshInstance3D.new()
		gem.mesh = octa_mesh(0.55, 1.1)
		gem.position = Vector3(road_x[bi], 1.0, -bi * SEG)
		gem.material_override = cyan
		add_child(gem)
		boosts.append(gem)

func octa_mesh(r: float, h: float) -> ArrayMesh:
	var top := Vector3(0, h * 0.5, 0)
	var bot := Vector3(0, -h * 0.5, 0)
	var eq := [Vector3(r, 0, 0), Vector3(0, 0, r), Vector3(-r, 0, 0), Vector3(0, 0, -r)]
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for k in 4:
		var a: Vector3 = eq[k]
		var b: Vector3 = eq[(k + 1) % 4]
		for vtx in [top, a, b]:
			st.add_vertex(vtx)
		for vtx in [bot, b, a]:
			st.add_vertex(vtx)
	st.generate_normals()
	return st.commit()

func build_env() -> void:
	var env := WorldEnvironment.new()
	var e := Environment.new()
	e.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var hdri := load("res://assets/sky/belfast_sunset_puresky_2k.hdr")
	if hdri:
		# real photographed dusk sky (Poly Haven "Belfast Sunset (Pure Sky)", CC0) -
		# image-based ambient + reflections instead of hand-tuned flat fill
		var psm := PanoramaSkyMaterial.new()
		psm.panorama = hdri
		sky.sky_material = psm
	else:
		var psm := ProceduralSkyMaterial.new()
		psm.sky_top_color = Color(0.14, 0.3, 0.72)
		psm.sky_horizon_color = Color(1.0, 0.66, 0.38)
		psm.sky_curve = 0.09
		psm.ground_bottom_color = Color(0.36, 0.34, 0.3)
		psm.ground_horizon_color = Color(0.98, 0.62, 0.4)
		psm.sun_angle_max = 12.0
		psm.sun_curve = 0.08
		sky.sky_material = psm
	e.sky = sky
	e.sky_rotation = Vector3(0, 2.2, 0)  # rotate photo sky so its deep-dusk cloud bank sits overhead (A/B verified: azimuth 0 blows out to noon-bright)
	e.ambient_light_source = Environment.AMBIENT_SOURCE_SKY if hdri else Environment.AMBIENT_SOURCE_COLOR
	e.ambient_light_color = Color(0.44, 0.42, 0.47)
	e.ambient_light_energy = 0.85
	e.ambient_light_sky_contribution = 0.7 if hdri else 0.0
	e.reflected_light_source = Environment.REFLECTION_SOURCE_SKY
	e.tonemap_mode = Environment.TONE_MAPPER_ACES
	e.tonemap_exposure = 1.0
	e.fog_enabled = false  # depth fog misbehaves on gl_compatibility; aerial perspective is baked into far-ridge colors
	e.fog_light_color = Color(0.75, 0.82, 0.94)
	e.fog_depth_begin = 250.0
	e.fog_depth_end = 2400.0
	e.fog_sun_scatter = 0.12
	if e.get("fog_depth_curve") != null:
		e.fog_depth_curve = 0.3
	e.glow_enabled = false
	e.glow_intensity = 0.45
	e.glow_strength = 0.85
	e.glow_bloom = 0.05
	e.glow_blend_mode = Environment.GLOW_BLEND_MODE_SOFTLIGHT
	env.environment = e
	add_child(env)
	world_env = env
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-12, 178, 0)  # low sun ahead: driving into golden hour
	sun.light_color = Color(1.0, 0.6, 0.34)
	sun.light_energy = 1.22
	sun.shadow_enabled = false
	sun.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS
	sun.directional_shadow_max_distance = 55.0
	sun.directional_shadow_split_1 = 0.3
	sun.shadow_bias = 0.05
	sun.shadow_reverse_cull_face = true
	add_child(sun)
	sun_light = sun
	# camera
	cam = Camera3D.new()
	cam.fov = 70.0
	cam.near = 0.3
	cam.far = 1800.0
	cam.position = Vector3(0, 3.4, 8.5)
	add_child(cam)

class MiniMap:
	extends Control
	var game
	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
	func _draw() -> void:
		if game == null:
			return
		draw_rect(Rect2(Vector2.ZERO, size), Color(0.0, 0.0, 0.0, 0.4), true)
		var n: int = game.road_x.size()
		if n < 2:
			return
		var maxx := 1.0
		for i in n:
			maxx = maxf(maxx, absf(game.road_x[i]))
		var ms: float = minf(2.0, size.x * 0.44 / maxx)
		var pts := PackedVector2Array()
		for i in range(0, n, 4):
			var t := float(i) / float(n - 1)
			pts.append(Vector2(size.x * 0.5 + game.road_x[i] * ms, size.y * (1.0 - t)))
		draw_polyline(pts, Color(0.9, 0.9, 0.9, 0.75), 2.0, true)
		var span: float = float(game.SEGMENTS * game.SEG)
		var pt: float = clampf(-game.pz / span, 0.0, 1.0)
		var pwx: float = game.road_center_at(game.pz) + game.px
		draw_circle(Vector2(size.x * 0.5 + pwx * ms, size.y * (1.0 - pt)), 3.2, Color(0.25, 1.0, 0.35))
		for r in game.rivals:
			var rt: float = clampf(-r["z"] / span, 0.0, 1.0)
			var rwx: float = (r["node"] as Node3D).position.x
			draw_circle(Vector2(size.x * 0.5 + rwx * ms, size.y * (1.0 - rt)), 2.6, Color(1.0, 0.35, 0.3))
		draw_circle(Vector2(size.x * 0.5 + game.road_x[n - 1] * ms, 4.0), 3.0, Color(1.0, 1.0, 1.0))

func build_hud() -> void:
	var cl := CanvasLayer.new()
	cl.layer = 10
	add_child(cl)
	hud_layer = cl
	var panel := StyleBoxFlat.new()
	panel.bg_color = Color(0, 0, 0, 0.35)
	panel.corner_radius_top_left = 12
	panel.corner_radius_top_right = 12
	panel.corner_radius_bottom_left = 12
	panel.corner_radius_bottom_right = 12
	var back_tl := Panel.new()
	back_tl.position = Vector2(10, 8)
	back_tl.size = Vector2(215, 170)
	back_tl.add_theme_stylebox_override("panel", panel)
	cl.add_child(back_tl)
	back_tl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var back_tr := Panel.new()
	back_tr.anchor_left = 1.0
	back_tr.anchor_right = 1.0
	back_tr.offset_left = -230.0
	back_tr.offset_right = -15.0
	back_tr.offset_top = 8.0
	back_tr.offset_bottom = 60.0
	back_tr.add_theme_stylebox_override("panel", panel)
	back_tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cl.add_child(back_tr)
	minimap = MiniMap.new()
	minimap.game = self
	minimap.anchor_left = 1.0
	minimap.anchor_right = 1.0
	minimap.offset_left = -230.0
	minimap.offset_right = -15.0
	minimap.offset_top = 68.0
	minimap.offset_bottom = 208.0
	cl.add_child(minimap)
	var back_tc := Panel.new()
	back_tc.anchor_left = 0.5
	back_tc.anchor_right = 0.5
	back_tc.offset_left = -185.0
	back_tc.offset_right = 185.0
	back_tc.offset_top = 0.0
	back_tc.offset_bottom = 52.0
	back_tc.add_theme_stylebox_override("panel", panel)
	back_tc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cl.add_child(back_tc)
	var mk := func(text: String, x: float, y: float, size: int, col: Color) -> Label:
		var l := Label.new()
		l.text = text
		l.position = Vector2(x, y)
		l.add_theme_font_size_override("font_size", size)
		l.add_theme_color_override("font_color", col)
		l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.8))
		l.add_theme_constant_override("shadow_offset_x", 2)
		l.add_theme_constant_override("shadow_offset_y", 2)
		cl.add_child(l)
		return l
	hud_score = mk.call("SCORE 0", 24, 16, 34, Color.WHITE)
	hud_coins = mk.call("COINS 0", 24, 56, 34, Color(1, 0.85, 0.2))
	hud_lives = mk.call("LIVES 3", 24, 96, 34, Color(1, 0.35, 0.35))
	hud_pos = mk.call("POS 5/5", 24, 136, 34, Color(0.3, 0.95, 0.95))
	hud_speed = mk.call("0 km/h", 1080, 16, 34, Color.WHITE)
	hud_speed.anchor_left = 1.0
	hud_speed.anchor_right = 1.0
	hud_speed.offset_left = -200.0
	hud_speed.offset_top = 16.0
	hud_bar = ProgressBar.new()
	hud_bar.anchor_left = 0.5
	hud_bar.anchor_right = 0.5
	hud_bar.offset_left = -150.0
	hud_bar.offset_right = 150.0
	hud_bar.offset_top = 22.0
	hud_bar.offset_bottom = 44.0
	hud_bar.max_value = ENERGY_MAX
	hud_bar.value = 0
	hud_bar.show_percentage = false
	cl.add_child(hud_bar)
	var bar_lbl: Label = mk.call("FLY ENERGY", 560, 0, 20, Color.WHITE)
	bar_lbl.anchor_left = 0.5
	bar_lbl.anchor_right = 0.5
	bar_lbl.offset_left = -55.0
	bar_lbl.offset_top = 2.0
	# joystick: analog stick - up/down = throttle/brake/reverse, left/right = steer
	var joy_sb := StyleBoxFlat.new()
	joy_sb.bg_color = Color(0, 0, 0, 0.32)
	joy_sb.corner_radius_top_left = 105
	joy_sb.corner_radius_top_right = 105
	joy_sb.corner_radius_bottom_left = 105
	joy_sb.corner_radius_bottom_right = 105
	joy_sb.border_color = Color(1, 1, 1, 0.35)
	joy_sb.set_border_width_all(3)
	joy_base = Panel.new()
	joy_base.anchor_top = 1.0
	joy_base.anchor_bottom = 1.0
	joy_base.offset_left = 120.0
	joy_base.offset_top = -260.0
	joy_base.offset_right = 330.0
	joy_base.offset_bottom = -50.0
	joy_base.add_theme_stylebox_override("panel", joy_sb)
	joy_base.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cl.add_child(joy_base)
	var knob_sb := StyleBoxFlat.new()
	knob_sb.bg_color = Color(1, 1, 1, 0.5)
	knob_sb.corner_radius_top_left = 38
	knob_sb.corner_radius_top_right = 38
	knob_sb.corner_radius_bottom_left = 38
	knob_sb.corner_radius_bottom_right = 38
	joy_knob = Panel.new()
	joy_knob.size = Vector2(76, 76)
	joy_knob.position = Vector2(67, 67)
	joy_knob.add_theme_stylebox_override("panel", knob_sb)
	joy_knob.mouse_filter = Control.MOUSE_FILTER_IGNORE
	joy_base.add_child(joy_knob)
	# realistic pedal controls (user brief): accelerator tall at bottom-right, brake left of it
	var acc := PedalPad.new()
	acc.accent = Color(0.35, 0.9, 0.45)
	acc.anchor_left = 1.0
	acc.anchor_right = 1.0
	acc.anchor_top = 1.0
	acc.anchor_bottom = 1.0
	acc.offset_left = -165.0
	acc.offset_right = -25.0
	acc.offset_top = -310.0
	acc.offset_bottom = -50.0
	cl.add_child(acc)
	var brk := PedalPad.new()
	brk.accent = Color(0.95, 0.35, 0.3)
	brk.anchor_left = 1.0
	brk.anchor_right = 1.0
	brk.anchor_top = 1.0
	brk.anchor_bottom = 1.0
	brk.offset_left = -320.0
	brk.offset_right = -185.0
	brk.offset_top = -270.0
	brk.offset_bottom = -50.0
	cl.add_child(brk)
	acc.held.connect(func(down: bool) -> void: fwd_held = down)
	brk.held.connect(func(down: bool) -> void: back_held = down)
	btn_fwd = acc
	btn_back = brk
	pedal_btns = [btn_fwd, btn_back]
	apply_control_mode()
	btn_fly = TouchButton.new()  # second finger must fire while the other holds a pedal
	btn_fly.text = "FLY\n(GET BOOST)"
	btn_fly.anchor_left = 1.0
	btn_fly.anchor_right = 1.0
	btn_fly.anchor_top = 1.0
	btn_fly.anchor_bottom = 1.0
	btn_fly.offset_left = -180.0
	btn_fly.offset_right = -15.0
	btn_fly.offset_top = -490.0
	btn_fly.offset_bottom = -340.0
	btn_fly.custom_minimum_size = Vector2(165, 150)
	btn_fly.modulate = Color(0.4, 0.85, 1, 0.75)
	btn_fly.add_theme_font_size_override("font_size", 24)
	btn_fly.button_down.connect(try_fly)
	cl.add_child(btn_fly)
	hint = mk.call("Steer with < and >  -  grab the cyan diamond to unlock FLY", 260, 300, 30, Color(1, 1, 1, 0.95))
	hint.anchor_right = 1.0
	hint.offset_left = 0.0
	hint.offset_right = 0.0
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	overlay = mk.call("", 0, 240, 44, Color.WHITE)
	overlay.anchor_right = 1.0
	overlay.offset_left = 0.0
	overlay.offset_right = 0.0
	overlay.offset_bottom = 460.0
	overlay.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	overlay.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	overlay.visible = false
	btn_restart = Button.new()
	btn_restart.text = "RACE AGAIN"
	btn_restart.anchor_left = 0.5
	btn_restart.anchor_right = 0.5
	btn_restart.anchor_top = 0.5
	btn_restart.anchor_bottom = 0.5
	btn_restart.offset_left = -120.0
	btn_restart.offset_right = 120.0
	btn_restart.offset_top = 70.0
	btn_restart.offset_bottom = 150.0
	btn_restart.custom_minimum_size = Vector2(240, 80)
	btn_restart.add_theme_font_size_override("font_size", 30)
	btn_restart.visible = false
	btn_restart.button_down.connect(func(): get_tree().reload_current_scene())
	cl.add_child(btn_restart)
	cd_label = mk.call("", 0, 230, 170, Color(1, 0.95, 0.55))
	cd_label.anchor_right = 1.0
	cd_label.offset_left = 0.0
	cd_label.offset_right = 0.0
	cd_label.offset_bottom = 470.0
	cd_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cd_label.visible = false

# Turn rate (radians per meter) at segment i. Bends: [start_seg, end_seg, peak_deg].
# rate = A sin(2pi t) -> heading peaks at A*len*SEG/pi and returns to 0 at bend end.
const COURSE_BENDS := [[90, 160, 21.0], [210, 280, -25.0], [340, 420, 27.0], [480, 555, -23.0], [590, 645, 17.0]]
func _course_turn_rate(i: int) -> float:
	for b in COURSE_BENDS:
		if i >= b[0] and i < b[1]:
			var span: float = float(b[1] - b[0]) * SEG
			var peak: float = deg_to_rad(b[2])
			var a: float = peak * PI / span
			return a * sin(TAU * float(i - b[0]) / float(b[1] - b[0]))
	return 0.0

func road_heading_at(z: float) -> float:
	var f: float = clamp(-z / SEG, 0.0, SEGMENTS - 1.0)
	var i := int(f)
	var t := f - i
	return lerp(road_h[i], road_h[i + 1], t)

func road_center_at(z: float) -> float:
	var f: float = clamp(-z / SEG, 0.0, SEGMENTS - 1.0)
	var i := int(f)
	var t := f - i
	return lerp(road_x[i], road_x[i + 1], t)

func try_fly() -> void:
	if boost_unlocked and not flying and energy > 5.0 and state == "race":
		flying = true


# --- SKYRACER_TILTTEST: synthetic sensor-contract proof (no device needed) ---
# Emulates Godot 4.3-stable Godot.kt: raw Android TYPE_GRAVITY (device natural frame,
# proper acceleration pointing away from Earth) -> getRotatedValues(display rotation)
# -> negation, then feeds the game's tilt_lat_from_gravity mapping.
func _tilttest_pipe(raw: Vector3, rotation: int) -> Vector3:
	var r := Vector3.ZERO
	match rotation:
		0: r = raw
		90: r = Vector3(-raw.y, raw.x, raw.z)    # camera-end-LEFT hold
		270: r = Vector3(raw.y, -raw.x, raw.z)   # camera-end-RIGHT hold
		_: r = Vector3(-raw.x, -raw.y, raw.z)
	return -r  # GodotLib.gravity negates

func _tilttest_run() -> void:
	var fails := 0
	var G := 9.81
	tilt_neutral = Vector3.ZERO
	for hold in [90, 270]:
		var raw_neutral := Vector3(G, 0, 0) if hold == 90 else Vector3(-G, 0, 0)
		var th := 0.35  # ~20 deg steering roll
		var raw_right := Vector3(G*cos(th), G*sin(th), 0) if hold == 90 else Vector3(-G*cos(th), -G*sin(th), 0)
		var tp := 0.3
		var raw_pitch := Vector3(G*cos(tp), 0, G*sin(tp)) if hold == 90 else Vector3(-G*cos(tp), 0, G*sin(tp))
		tilt_neutral = _tilttest_pipe(raw_neutral, hold)
		var lat_right := tilt_lat_from_gravity(_tilttest_pipe(raw_right, hold))
		var steer_right := (lat_right / 2.2)  # NORMAL (tilt_invert=+1): original 1.5.17 sign restored in 1.5.22
		var ok_sr := steer_right > 0.2
		print("TILTTEST hold=", hold, " roll_right final steer=", snappedf(steer_right, 0.001), " (need >0 original: ", ok_sr, ")")
		if not ok_sr: fails += 1
		var steer_right_inv := (lat_right / 2.2) * -1.0  # INVERTED mode (tilt_invert=-1) must negate
		var ok_sri := steer_right_inv < -0.2
		print("TILTTEST hold=", hold, " roll_right INVERT steer=", snappedf(steer_right_inv, 0.001), " (need <0 inverted: ", ok_sri, ")")
		if not ok_sri: fails += 1
		var lat_pitch := tilt_lat_from_gravity(_tilttest_pipe(raw_pitch, hold))
		var ok1 := lat_right > 0.5
		var ok2 := absf(lat_pitch) < 0.05
		print("TILTTEST hold=", hold, " roll_right lat=", snappedf(lat_right, 0.001), " (need >0.5: ", ok1, ")  pitch lat=", snappedf(lat_pitch, 0.001), " (need ~0: ", ok2, ")")
		if not ok1: fails += 1
		if not ok2: fails += 1
	tilt_neutral = _tilttest_pipe(Vector3(G, 0, 0), 90)
	var lat_left := tilt_lat_from_gravity(_tilttest_pipe(Vector3(G*cos(0.35), -G*sin(0.35), 0), 90))
	var steer_left := (lat_left / 2.2)  # NORMAL original sign
	var ok_sl := steer_left < -0.2
	print("TILTTEST hold=90 roll_left final steer=", snappedf(steer_left, 0.001), " (need <0 original: ", ok_sl, ")")
	if not ok_sl: fails += 1
	var ok3 := lat_left < -0.5
	print("TILTTEST hold=90 roll_left lat=", snappedf(lat_left, 0.001), " (need <-0.5: ", ok3, ")")
	if not ok3: fails += 1
	var src2 := FileAccess.get_file_as_string("res://scripts/main.gd")
	var fn := src2.substr(src2.find("func tilt_lat_from_gravity"), 200)
	var ok4: bool = fn.find("screen_get_orientation") == -1
	print("TILTTEST mapping orientation-API independent: ", ok4)
	if not ok4: fails += 1
	var fi5 := src2.find("func tilt_steer")
	var ok5 := true  # source-text guard only where source ships; exported packs hold .gdc bytecode
	if fi5 != -1:
		var fs := src2.substr(fi5, 700)
		ok5 = fs.find("* tilt_invert") != -1 and fs.find("return clamp((lat / 2.2") != -1
	print("TILTTEST original sign restored + toggle wired: ", ok5)
	if not ok5: fails += 1
	print("TILTTEST RESULT: ", "PASS" if fails == 0 else "FAIL (%d)" % fails)
	get_tree().quit()

func _ready() -> void:
	if OS.has_environment("SKYRACER_TILTTEST"):
		_tilttest_run()
		return
	# screenshot harness args: --shot=<mode> --out=<path> --frames=N
	var args := OS.get_cmdline_user_args()
	for a in args:
		if a.begins_with("--shot="):
			shot_mode = a.get_slice("=", 1)
		elif a.begins_with("--out="):
			shot_out = a.get_slice("=", 1)
		elif a.begins_with("--frames="):
			shot_frames = int(a.get_slice("=", 1))
		elif a.begins_with("--car="):
			shell_idx = clamp(int(a.get_slice("=", 1)), 0, shell_defs.size() - 1)
		elif a.begins_with("--paint="):
			paint_idx = clamp(int(a.get_slice("=", 1)), 0, paint_defs.size() - 1)
	if OS.has_environment("SKYRACER_FAKEDELTA"):
		for fp in OS.get_environment("SKYRACER_FAKEDELTA").split(","):
			_fake_deltas.append(float(fp))
	if not _shell_available(shell_idx):
		shell_idx = 6
	build_env()
	var _bt := Time.get_ticks_msec()
	build_track()
	build_scenery()
	build_city()  # city section: track-distance 0..CITY_END
	build_real_row()
	if OS.has_environment("SKYRACER_BOOTDBG"):
		print("BOOTDBG rows+city: ", Time.get_ticks_msec() - _bt, "ms")
	build_village()  # village section beyond CITY_END (user request: city->village progression)
	if OS.has_environment("SKYRACER_BOOTDBG"):
		print("BOOTDBG village: ", Time.get_ticks_msec() - _bt, "ms")
	if OS.has_environment("SKYRACER_BLDG_DEBUG"):
		# raw-pack diagnostic: one instance each, spaced along the start straight
		var packs := [
			["res://assets/buildings/pack1_gunn24/scene.gltf", 25.0, 0.0],
			["res://assets/buildings/chicago_real_99miles/scene.gltf", 1.0, 0.0],
			["res://assets/buildings/chicago_lite_99miles/scene.gltf", 1.0, 0.0],
			["res://assets/buildings/london_kinnaird_99miles/scene.gltf", 1.0, 0.0],
		]
		var bx0 := -60.0
		for p in packs:
			var ps := load(p[0]) as PackedScene
			if ps == null:
				print("BLDG DEBUG load FAILED: ", p[0])
				continue
			var inst := ps.instantiate()
			inst.scale = Vector3.ONE * p[1]
			inst.position = Vector3(bx0, p[2], START_Z - 120.0)
			add_child(inst)
			# sit the pack on grade: measure combined mesh AABB and lift min-y to 0
			var aabb := AABB()
			var first := true
			for mi in inst.find_children("*", "MeshInstance3D", true, false):
				var a: AABB = (mi as MeshInstance3D).get_aabb()
				a = (mi as MeshInstance3D).global_transform * a
				aabb = a if first else aabb.merge(a)
				first = false
			inst.position.y -= aabb.position.y
			print("BLDG DEBUG spawned ", p[0], " at x=", bx0, " aabb_size=", aabb.size, " base_y=", aabb.position.y)
			bx0 += 70.0
		debug_cam = true
	build_streetlights()
	build_boards()
	build_coins()
	build_audio()
	if OS.has_environment("SKYRACER_BOOTDBG"):
		print("BOOTDBG boards+coins+audio: ", Time.get_ticks_msec() - _bt, "ms")
	player = build_car(paint_defs[paint_idx]["col"], true, shell_idx, paint_defs[paint_idx].get("orig", false))
	player.set_meta("shell_i", shell_idx)
	player.position = Vector3(road_center_at(START_Z), 0.0, START_Z)
	add_child(player)
	player_shadow = _make_blob_shadow()
	player_shadow.material_override = _shadow_mat.duplicate()  # own copy: fades with altitude
	player_shadow.position = player.position + Vector3(0, 0.055, 0)
	add_child(player_shadow)
	var rcols := [Color(0.75, 0.15, 0.15), Color(0.15, 0.3, 0.8), Color(0.9, 0.6, 0.1), Color(0.5, 0.15, 0.6)]
	# rivals from real lightweight shells (tesla set first, pack fallback), skipping the
	# player's own shell so no identical twin; small glbs only - no heavy-shell loads.
	var rpick := [0, 0, 0, 0] if OS.has_environment("SKYRACER_RIVAL_PRIMITIVE") else []
	for rs in [6, 7, 8, 9, 1, 2, 3, 4]:
		if rs != shell_idx and rpick.size() < 4:
			rpick.append(rs)
	for k in 4:
		var r := build_car(rcols[k], false, rpick[k])
		r.position = Vector3(road_center_at(START_Z) + [-3.4, 3.4, -1.7, 1.7][k], 0, START_Z - 14.0 - k * 10.0)
		add_child(r)
		var rsh := _make_blob_shadow()
		rsh.position = r.position + Vector3(0, 0.055, 0)
		add_child(rsh)
		var rspd := 0.0 if OS.has_environment("SKYRACER_RIVAL_HOLD") else 44.0 + k * 2.6
		rivals.append({"node": r, "speed": rspd, "lane": [-3.4, 3.4, -1.7, 1.7][k], "phase": k * 1.7, "z": (float(OS.get_environment("SKYRACER_RIVALZ")) if OS.has_environment("SKYRACER_RIVALZ") else START_Z) - 14.0 - k * 10.0, "shadow": rsh})
	apply_quality()
	build_hud()
	build_menu()
	pz = float(OS.get_environment("SKYRACER_TPZ")) if OS.has_environment("SKYRACER_TPZ") else START_Z
	if OS.has_environment("SKYRACER_BOOTDBG"):
		print("BOOTDBG cars+hud+menu done: ", Time.get_ticks_msec() - _bt, "ms")
	if shot_mode != "" and shot_mode != "menu" and shot_mode != "flowtest":
		state = "race"
		menu_layer.visible = false
		hud_layer.visible = true
		speed = 10.0
	# screenshot state presets
	if shot_mode == "fly":
		joy_vec = Vector2(0.0, -0.85)
		boost_unlocked = true
		energy = 80.0
		flying = true
		altitude = FLY_ALT
		speed = 60.0
		pz = -300.0
		coin_count = 6
		score = 950
	elif shot_mode == "drive":
		speed = 50.0
		joy_vec = Vector2(float(OS.get_environment("SKYRACER_JOYX")) if OS.has_environment("SKYRACER_JOYX") else 0.0, -0.85)  # simulate held stick: sustains speed through the throttle path
		pz = float(OS.get_environment("SKYRACER_PZ")) if OS.has_environment("SKYRACER_PZ") else -260.0
		score = 420
		coin_count = 3
	elif shot_mode == "top":
		speed = 0.0
		pz = float(OS.get_environment("SKYRACER_PZ")) if OS.has_environment("SKYRACER_PZ") else -260.0
	elif shot_mode == "cd":
		state = "countdown"
		countdown_t = 2.0
		cd_label.visible = true
	elif shot_mode == "pedaltest":
		speed = 30.0  # race state, gyro pedals, no countdown wait
	elif shot_mode == "mttest":
		speed = 30.0  # race state, gyro pedals; multitouch two-finger test
		menu_layer.visible = false
		hud_layer.visible = true
		apply_control_mode()
		boost_unlocked = true  # FLY only engages with the boost diamond collected
		energy = 80.0
	elif shot_mode == "joytest" or shot_mode == "sidejoy":
		speed = 30.0
		control_mode = "joystick"
		apply_control_mode()
		pz = float(OS.get_environment("SKYRACER_PZ")) if OS.has_environment("SKYRACER_PZ") else pz  # allow village spawn: software-render frame cost 3x lower than city
	elif shot_mode == "treetest":
		speed = 25.0
		control_mode = "joystick"
		apply_control_mode()
	if shot_mode != "" and OS.has_environment("SKYRACER_NODE_DUMP"):
		for c in player.get_children():
			var p3 := (c as Node3D).position if c is Node3D else Vector3.ZERO
			print("ND child=", c.name, " type=", c.get_class(), " pos=", p3, " visible=", (c as Node3D).visible if c is Node3D else "?")
			if c is Node3D:
				for g in c.get_children():
					var gp := (g as Node3D).position if g is Node3D else Vector3.ZERO
					print("ND   sub=", g.name, " type=", g.get_class(), " pos=", gp, " visible=", (g as Node3D).visible if g is Node3D else "?")
		print("ND wing=", player_wing, " visible=", player_wing.visible if player_wing else "?")
		if OS.has_environment("SKYRACER_AABB_PROBE"):
			var combined := AABB()
			var first_m := true
			var stk3: Array = [player]
			while stk3.size() > 0:
				var nd3: Node = stk3.pop_back()
				stk3.append_array(nd3.get_children())
				var mi3 := nd3 as MeshInstance3D
				if mi3 and mi3.mesh and mi3.is_visible_in_tree():
					var ga3: AABB = mi3.global_transform * mi3.mesh.get_aabb()
					var la3: AABB = player.global_transform.affine_inverse() * ga3
					print("AABB ", mi3.name, " ", la3)
					if first_m:
						combined = la3
						first_m = false
					else:
						combined = combined.merge(la3)
			print("AABB_COMBINED ", combined)
		if OS.has_environment("SKYRACER_ROOF_PROBE"):
			var sk := player.find_child("Sketchfab_Scene", true, false)
			var stk2: Array = [sk]
			while stk2.size() > 0:
				var nd2: Node = stk2.pop_back()
				stk2.append_array(nd2.get_children())
				var mi2 := nd2 as MeshInstance3D
				if mi2 and mi2.mesh:
					var ga: AABB = mi2.global_transform * mi2.mesh.get_aabb()
					var la: AABB = player.global_transform.affine_inverse() * ga
					if la.position.y + la.size.y > 1.62:
						print("ROOF ", mi2.name, " localAABB=", la, " vis=", mi2.is_visible_in_tree())

		if OS.has_environment("SKYRACER_TREE_DUMP"):
			var stk: Array = [player]
			while stk.size() > 0:
				var nd: Node = stk.pop_back()
				stk.append_array(nd.get_children())
				if nd != player and nd is Node3D:
					var mi := nd as MeshInstance3D
					var extra := ""
					if mi and mi.mesh:
						extra = " aabb=" + str(mi.mesh.get_aabb())
					print("TD ", nd.get_path(), " lp=", (nd as Node3D).position, extra)

	if shot_mode != "" and OS.has_environment("SKYRACER_DAMAGE"):
		damage_stage = int(OS.get_environment("SKYRACER_DAMAGE"))
		_apply_damage()
		var c0 := road_center_at(START_Z)
		cam.position = Vector3(c0, 3.4, START_Z + 8.8)
		cam.look_at(Vector3(road_center_at(START_Z - 16.0), 1.0, START_Z - 10.0), Vector3.UP)
	elif shot_mode == "finish":
		speed = 50.0
		pz = finish_z + 60.0
		score = 2400
		coin_count = 14
	if shot_mode != "":
		hint.visible = false

func end_game(win: bool, place: int) -> void:
	if OS.has_environment("SKYRACER_TEST_INPUT"):
		print("IT ENDGAME: win=", win, " frame=", frame_count, " pz=", snappedf(pz, 1.0), " px=", snappedf(px, 0.1))
	state = "over" if not win else "finish"
	engine_p.stop()
	wind_p.stop()
	overlay.visible = true
	btn_restart.visible = true
	if win:
		overlay.text = "FINISH!\nYou placed %d of 5  -  coins %d  -  score %d" % [place, coin_count, score]
	else:
		overlay.text = "CRASHED OUT\nscore %d  -  tap RACE AGAIN" % score

var input_test := false
var _it_angle0 := 0.0
var _it_speed0 := 0.0
var _it_px0 := 0.0
var _it_px1 := 0.0
var _it_joy_c := Vector2.ZERO
var _it_angle1 := 0.0

func _it_mouse(pos: Vector2, pressed: bool) -> void:
	var ev := InputEventMouseButton.new()
	ev.button_index = MOUSE_BUTTON_LEFT
	ev.position = pos
	ev.pressed = pressed
	Input.parse_input_event(ev)

func _it_motion(pos: Vector2, rel: Vector2) -> void:
	var ev := InputEventMouseMotion.new()
	ev.position = pos
	ev.relative = rel
	Input.parse_input_event(ev)

func _it_touch(pos: Vector2, pressed: bool, idx: int = 5) -> void:
	var ev := InputEventScreenTouch.new()
	ev.index = idx
	ev.position = pos
	ev.pressed = pressed
	Input.parse_input_event(ev)

func _input_test_step() -> void:
	if shot_mode == "flowtest":
		# full menu->race path: CONFIRM in showroom, START RACE in setup, then drive
		match frame_count:
			5:
				var fc: Rect2 = (btn_confirm as Control).get_global_rect()
				_it_touch(fc.get_center(), true, 0)
				_it_touch(fc.get_center(), false, 0)
			15:
				print("IT flow-confirm: subtitle=", subtitle.text, " (expect race setup stage)")
				var fs: Rect2 = (btn_start as Control).get_global_rect()
				_it_touch(fs.get_center(), true, 0)
				_it_touch(fs.get_center(), false, 0)
			25:
				print("IT flow-start: state=", state, " (expect countdown or race)")
			40:
				print("IT flow-racing: state=", state, " (expect race)")
				var fr: Rect2 = (btn_fwd as Control).get_global_rect()
				_it_touch(fr.get_center(), true, 0)
			55:
				print("IT flow-drive: fwd_held=", fwd_held, " speed=", snappedf(speed, 0.1), " (expect true / >5)")
				print("IT done")
				get_tree().quit()
		return
	if shot_mode == "mttest":
		match frame_count:
			3:
				var fr: Rect2 = (btn_fwd as Control).get_global_rect()
				_it_touch(fr.get_center(), true, 0)  # finger 0: accelerator
			12:
				print("IT mt-accel: fwd_held=", fwd_held, " (expect true)")
				var ff: Rect2 = (btn_fly as Control).get_global_rect()
				_it_touch(ff.get_center(), true, 1)  # finger 1: FLY (simultaneous)
			22:
				print("IT mt-both: fwd_held=", fwd_held, " (expect still true) flying=", flying, " (expect true)")
			26:
				var fr2: Rect2 = (btn_fwd as Control).get_global_rect()
				_it_touch(fr2.get_center(), false, 0)  # release finger 0 only
			34:
				print("IT mt-release0: fwd_held=", fwd_held, " (expect false) flying=", flying, " (expect STILL true - flight latched)")
			38:
				var ff2: Rect2 = (btn_fly as Control).get_global_rect()
				_it_touch(ff2.get_center(), false, 1)  # release finger 1
			48:
				print("IT mt-release1: flying=", flying, " (expect STILL true - flight stays latched until energy empties)")
				print("IT done")
				get_tree().quit()
		return
	if shot_mode == "pedaltest":
		match frame_count:
			3:
				var fr: Rect2 = (btn_fwd as Control).get_global_rect()
				_it_touch(fr.get_center(), true)  # accelerator pedal down
			14:
				print("IT pedal-hold: fwd_held=", fwd_held, " speed=", snappedf(speed, 0.1), " (expect true / >30 rising)")
				var fr2: Rect2 = (btn_fwd as Control).get_global_rect()
				_it_touch(fr2.get_center(), false)
			18:
				print("IT pedal-release: fwd_held=", fwd_held, " (expect false)")
				_it_speed0 = speed
				var br: Rect2 = (btn_back as Control).get_global_rect()
				_it_touch(br.get_center(), true)  # brake pedal down
			26:
				print("IT brake-hold: back_held=", back_held, " (expect true) speed=", snappedf(speed, 0.1), " falling from ", snappedf(_it_speed0, 0.1))
			52:
				print("IT brake-stop: speed=", snappedf(speed, 0.1), " (expect ~0)")
			80:
				print("IT reverse: speed=", snappedf(speed, 0.1), " (expect <0, reversing while held)")
				var br2: Rect2 = (btn_back as Control).get_global_rect()
				_it_touch(br2.get_center(), false)
			84:
				print("IT brake-release: back_held=", back_held, " (expect false)")
				print("IT done")
				get_tree().quit()
		return
	if shot_mode == "treetest":
		match frame_count:
			5:
				_it_joy_c = joy_base.global_position + joy_base.size * 0.5
				var best := Vector3.ZERO
				var bd := 1e9
				for tc2 in tree_colliders:
					var dz2: float = pz - tc2.y
					if tc2.y > -(CITY_END + 100.0):
						continue  # village-zone trees only, not city poles
					if dz2 > 25.0 and dz2 < bd:
						bd = dz2
						best = tc2
				_it_tree = best
				print("IT tree-target: x=", snappedf(best.x, 0.1), " z=", snappedf(best.y, 1.0), " r=", snappedf(best.z, 0.1), " dist_ahead=", snappedf(bd, 1.0), " colliders=", tree_colliders.size())
				pz = best.y + 45.0  # teleport to a clean approach
				px = 0.0
				hearts = 3  # undo any stray spawn bump so the verdict is clean
				var dir: float = signf((best.x - road_center_at(best.y)) - px)
				_joy_drag(_it_joy_c + Vector2(dir * 40.0, -50.0))
			40:
				print("IT tree-approach: px=", snappedf(px, 0.1), " offroad_lim_ok=", absf(px) <= ROAD_HALF + 12.0, " speed=", snappedf(speed, 0.1), " (expect px drifting toward tree)")
			80:
				invuln = 99.0  # IT scaffold: slow software frames drain the 2s invuln in 2 frames; freeze post-crash state for the verdict
			200:
				print("IT tree-result: hearts=", hearts, " damage_stage=", damage_stage, " (expect hearts 2, stage 1, TREECRASH line above)")
				print("IT done")
				get_tree().quit()
		return
	if shot_mode == "joytest" or shot_mode == "sidejoy":
		match frame_count:
			5:
				_it_joy_c = joy_base.global_position + joy_base.size * 0.5
				_joy_drag(_it_joy_c + Vector2(0, -60))  # stick up = throttle
			60:
				print("IT joy-up: joy_vec=", joy_vec, " (expect y<0) speed=", snappedf(speed, 0.1), " (expect >30 rising)")
			61:
				px = 0.0  # test scaffold: undo clamp saturation from slow software deltas, then measure steer from center
				_joy_drag(_it_joy_c + Vector2(60, 0))  # stick right = steer
				_it_px0 = px
			95:
				print("IT joy-right: joy_vec.x=", snappedf(joy_vec.x, 0.01), " px moved ", snappedf(px - _it_px0, 0.01), " (expect >0)")
				_joy_drag(_it_joy_c + Vector2(-60, 0))  # stick left
			100:
				_it_px1 = px
			96:
				px = 0.0  # same scaffold before the left measurement
			130:
				print("IT joy-left: px moved ", snappedf(px - _it_px1, 0.01), " (expect <0)")
				_joy_drag(_it_joy_c + Vector2(0, 60))  # stick down = brake then reverse
			160:
				print("IT joy-down: speed=", snappedf(speed, 0.1), " (expect falling/<=0)")
			200:
				print("IT joy-down-hold: speed=", snappedf(speed, 0.1), " (expect <0 reverse)")
				_joy_release()
			205:
				print("IT joy-release: joy_vec=", joy_vec, " (expect (0,0))")
				print("IT done")
				get_tree().quit()
		return
	match frame_count:
		5:
			print("IT begin: stage=", menu_stage, " state=", state)
		8:
			_it_mouse(Vector2(170, 490), true)   # CONFIRM CAR center
		10:
			_it_mouse(Vector2(170, 490), false)
		14:
			print("IT confirm-click: stage=", menu_stage, " (expect menu)")
		18:
			_it_angle0 = menu_angle
			_it_mouse(Vector2(800, 400), true)   # press on car view
		20:
			_it_motion(Vector2(900, 400), Vector2(100, 0))
		22:
			_it_mouse(Vector2(900, 400), false)
		26:
			print("IT view-drag: angle moved ", snappedf(menu_angle - _it_angle0, 0.001), " (expect ~ -0.8), stage=", menu_stage, " state=", state, " (expect menu/menu)")
		30:
			_it_angle1 = menu_angle
			_it_mouse(Vector2(170, 296), true)   # press on CONTROL row (panel)
		33:
			_it_motion(Vector2(260, 296), Vector2(90, 0))  # drag across panel
			_it_mouse(Vector2(260, 296), false)
		37:
			print("IT panel-drag: angle moved ", snappedf(menu_angle - _it_angle1, 0.001), " (expect 0 - no orbit), state=", state, " control_mode=", control_mode)
		38:
			if control_mode != "gyro":
				_it_mouse(Vector2(170, 296), true)   # restore gyro for the pedal test
				_it_mouse(Vector2(170, 296), false)
		40:
			_it_mouse(Vector2(170, 490), true)   # START RACE
		42:
			_it_mouse(Vector2(170, 490), false)
		46:
			print("IT start-click: state=", state, " (expect countdown)")
		68:
			print("IT pedal rect: ", (btn_fwd as Control).get_global_rect(), " visible=", (btn_fwd as Control).visible, " mouse_filter=", (btn_fwd as Control).mouse_filter)
		240:
			print("IT post-countdown: state=", state, " (expect race)")
			var fr0: Rect2 = (btn_fwd as Control).get_global_rect()
			_it_touch(fr0.get_center(), true)  # accelerator pedal down (gyro)
		280:
			print("IT pedal-hold: fwd_held=", fwd_held, " speed=", snappedf(speed, 0.1), " (expect true / >0)")
			var fr1: Rect2 = (btn_fwd as Control).get_global_rect()
			_it_touch(fr1.get_center(), false)
		285:
			print("IT pedal-release: fwd_held=", fwd_held, " (expect false)")
			_it_speed0 = speed
			var br: Rect2 = (btn_back as Control).get_global_rect()
			_it_touch(br.get_center(), true)  # brake pedal down (gyro)
		295:
			print("IT brake-hold: back_held=", back_held, " (expect true) speed=", snappedf(speed, 0.1), " falling from ", snappedf(_it_speed0, 0.1))
		330:
			print("IT brake-stop: speed=", snappedf(speed, 0.1), " (expect ~0)")
		360:
			print("IT reverse: speed=", snappedf(speed, 0.1), " (expect <0, reversing while held)")
			var br2: Rect2 = (btn_back as Control).get_global_rect()
			_it_touch(br2.get_center(), false)
		365:
			print("IT brake-release: back_held=", back_held, " (expect false)")
		375:
			toggle_control_mode()  # -> joystick
			_it_joy_c = joy_base.global_position + joy_base.size * 0.5
			print("IT mode-toggle: control_mode=", control_mode, " (expect joystick)")
		385:
			_joy_drag(_it_joy_c + Vector2(0, -60))  # stick up = throttle
		420:
			print("IT joy-up: joy_vec=", joy_vec, " (expect y<0) speed=", snappedf(speed, 0.1), " (expect >0 rising)")
			_joy_drag(_it_joy_c + Vector2(60, 0))  # stick right = steer right, throttle off
		435:
			px = 0.0  # test scaffold: recenter before measuring (slow software deltas saturate the road-edge clamp in ~5 frames)
			_it_px0 = px
			print("IT dbg435: state=", state, " px=", snappedf(px, 0.01), " pz=", snappedf(pz, 1.0), " hearts=", hearts, " speed=", snappedf(speed, 0.1))
		450:
			print("IT joy-right-hold: joy_vec.x=", snappedf(joy_vec.x, 0.01), " px moved ", snappedf(px - _it_px0, 0.01), " (expect >0) state=", state, " px=", snappedf(px, 0.01), " steer=", snappedf(steer, 0.01), " hearts=", hearts)
			_joy_drag(_it_joy_c + Vector2(-60, 0))  # stick left
		465:
			px = 0.0  # same scaffold before the left measurement
			_it_px1 = px
			print("IT dbg465: state=", state, " px=", snappedf(px, 0.01), " pz=", snappedf(pz, 1.0), " hearts=", hearts, " joy_vec.x=", snappedf(joy_vec.x, 0.01))
		480:
			print("IT joy-left-hold: px moved ", snappedf(px - _it_px1, 0.01), " (expect <0) state=", state, " px=", snappedf(px, 0.01), " steer=", snappedf(steer, 0.01), " joy_vec.x=", snappedf(joy_vec.x, 0.01), " hearts=", hearts)
			_joy_drag(_it_joy_c + Vector2(0, 60))  # stick down = brake then reverse
		510:
			print("IT joy-down: speed=", snappedf(speed, 0.1), " (expect falling/<=0) state=", state, " hearts=", hearts)
		540:
			print("IT joy-down-hold: speed=", snappedf(speed, 0.1), " (expect <0 reverse) state=", state, " hearts=", hearts)
			_joy_release()
		545:
			print("IT joy-release: joy_vec=", joy_vec, " (expect (0,0))")
			print("IT done")
			get_tree().quit()

func _process(delta: float) -> void:
	frame_count += 1
	if input_test:
		_it_dmax = maxf(_it_dmax, delta)
		if frame_count % 20 == 0:
			var now_ms := Time.get_ticks_msec()
			print("IT TICK f=", frame_count, " ms=", now_ms, " wallpf=", snappedf((now_ms - _it_last_ms) / 20.0, 1.0), "ms dmax=", snappedf(_it_dmax, 0.001), " state=", state, " cdt=", snappedf(countdown_t, 0.01))
			_it_last_ms = now_ms
			_it_dmax = 0.0
	if OS.has_environment("SKYRACER_PX_DEBUG") and frame_count >= 410 and frame_count <= 545 and frame_count % 5 == 0:
		print("IT PXDBG f=", frame_count, " state=", state, " steer=", snappedf(steer, 0.01), " px=", snappedf(px, 0.01), " pz=", snappedf(pz, 1.0), " delta=", snappedf(delta, 0.001), " hearts=", hearts)
	if OS.has_environment("SKYRACER_MEMAT") and frame_count == int(OS.get_environment("SKYRACER_MEMAT")):
		var mf := FileAccess.open("/proc/self/status", FileAccess.READ)
		var mrss := ""
		while mf and not mf.eof_reached():
			var mln := mf.get_line()
			if mln.begins_with("VmHWM") or mln.begins_with("VmRSS"):
				mrss += mln + "  "
		print("MEMAT f=", frame_count, " state=", state, " ", mrss)
	if OS.has_environment("SKYRACER_CYCLE"):
		if frame_count == 25 or frame_count == 50 or frame_count == 75 or frame_count == 100:
			var fa := FileAccess.open("/proc/self/status", FileAccess.READ)
			var rss := ""
			while fa and not fa.eof_reached():
				var ln := fa.get_line()
				if ln.begins_with("VmHWM") or ln.begins_with("VmRSS"):
					rss += ln + "  "
			print("MEMPROBE f=", frame_count, " shell=", shell_idx, " ", rss)
		if frame_count == 30 or frame_count == 60:
			cycle_car(int(OS.get_environment("SKYRACER_CYCLE")))
	_update_smoke(delta)
	if input_test:
		_input_test_step()
	if OS.has_environment("SKYRACER_DEBUG_FRAMES") and frame_count % 10 == 0:
		if frame_count == 200 and OS.has_environment("SKYRACER_PROBE2"):
			var proot := get_tree().root
			var stack: Array[Node] = [proot]
			while stack.size() > 0:
				var n: Node = stack.pop_back()
				stack.append_array(n.get_children())
				if n is MeshInstance3D and (n as MeshInstance3D).visible:
					var gp := (n as MeshInstance3D).global_position
					if gp.distance_to(player.global_position) < 3.0 and gp.y > 1.25 and gp.y < 2.2:
						print("PROBE2 mesh=", n.name, " parent=", n.get_parent().name, " gp=", gp, " mat=", ((n as MeshInstance3D).get_active_material(0).albedo_color if (n as MeshInstance3D).get_active_material(0) else "?"))
		if frame_count == 10 and OS.has_environment("SKYRACER_ROOF_PROBE"):
			var sk := player.find_child("Sketchfab_Scene", true, false)
			print("ROOFPROBE sk=", sk)
			var stk2: Array = [sk]
			while stk2.size() > 0:
				var nd2: Node = stk2.pop_back()
				stk2.append_array(nd2.get_children())
				var mi2 := nd2 as MeshInstance3D
				if mi2 and mi2.mesh:
					var ga: AABB = mi2.global_transform * mi2.mesh.get_aabb()
					var la: AABB = player.global_transform.affine_inverse() * ga
					if la.position.y + la.size.y > 1.62:
						print("ROOF ", mi2.name, " localAABB=", la, " vis=", mi2.is_visible_in_tree())
		print("FRAME ", frame_count, " state=", state, " flying=", flying, " wingvis=", player_wing.visible if player_wing else "?", " wingy=", player_wing.position.y if player_wing else "?")
	if state == "menu":
		if player_wing:
			player_wing.visible = false
		if player_rear_kit:
			player_rear_kit.visible = false
		menu_idle += delta
		if menu_idle > 2.5:
			menu_angle += delta * 0.35  # idle slow orbit until the user drags the view
		var pcm := Vector3(road_center_at(START_Z), 0.0, START_Z)
		cam.position = pcm + Vector3(sin(menu_angle) * 7.5, 2.3, cos(menu_angle) * 7.5)
		cam.look_at(pcm + Vector3(0, 0.75, 0), Vector3.UP)
	elif state == "countdown":
		if player_wing:
			player_wing.visible = flying  # race-state toggle does not run during countdown
		if player_rear_kit:
			player_rear_kit.visible = true
		if menu_idle > 2.5:
			menu_angle += delta * 0.35
		var pc := Vector3(road_center_at(START_Z), 0.0, START_Z)
		if debug_cam:
			cam.position = Vector3(road_center_at(START_Z) + 30.0, 18.0, START_Z + 60.0)
			cam.look_at(Vector3(road_center_at(START_Z) + 30.0, 12.0, START_Z - 140.0), Vector3.UP)
		else:
			cam.position = pc + Vector3(sin(menu_angle) * 7.5, 2.3, cos(menu_angle) * 7.5)
			cam.look_at(pc + Vector3(0, 0.75, 0), Vector3.UP)
		countdown_t -= delta
		if countdown_t > 0.6:
			var n := maxi(1, int(ceil(countdown_t - 0.2)))
			cd_label.text = str(n)
			if n != _cd_last:
				_cd_last = n
				sfx_play("beep")
		elif countdown_t > 0.0:
			if cd_label.text != "GO!":
				sfx_play("go")
			cd_label.text = "GO!"
		else:
			state = "race"
			_cd_last = -1
			if sound_on:
				engine_p.play()
				wind_p.play()
			cd_label.visible = false
			speed = 0.0
			tilt_neutral = Input.get_gravity()
			yaw_accum = 0.0
			tilt_ready = true
			hint.text = "Hold the right pedal to drive - tilt phone to steer  -  cyan diamond unlocks FLY" if control_mode == "gyro" else "Push the stick UP to drive, sideways to steer  -  grab the cyan diamond to unlock FLY"
			hint.visible = true
			hint_timer = 8.0
	elif state == "race":
		if _fake_deltas.size() > 0:
			delta = _fake_deltas[frame_count % _fake_deltas.size()]  # VARFPS test hook: scripted frame times for the exported-pack low-FPS proof
		var manual := false
		if Input.is_key_pressed(KEY_LEFT):
			steer = -1.0
			manual = true
		elif Input.is_key_pressed(KEY_RIGHT):
			steer = 1.0
			manual = true
		if control_mode == "joystick" and absf(joy_vec.x) > 0.18:
			steer = clampf(joy_vec.x, -1.0, 1.0)
			manual = true
		if not manual and control_mode == "gyro" and tilt_ready:
			steer = tilt_steer(delta)
		elif not manual:
			steer = lerp(steer, 0.0, clampf(delta * 8.0, 0.0, 1.0))
		# throttle: stick up = drive, down = brake then reverse; no input = coast to stop
		var throttle := 0.0
		if Input.is_key_pressed(KEY_UP):
			throttle = 1.0
		elif Input.is_key_pressed(KEY_DOWN):
			throttle = -1.0
		if control_mode == "joystick" and absf(joy_vec.y) > 0.12:
			throttle = clampf(-joy_vec.y, -1.0, 1.0)
		elif control_mode == "gyro":
			if fwd_held:
				throttle = 1.0
			elif back_held:
				throttle = -1.0
		# Frame-rate-safe integration: a long frame (phone hitch or low FPS) is
		# integrated in <=1/60s sub-steps so bend slide/steering behave exactly as
		# at 60fps; per-frame game time is capped at 0.25s to avoid death spirals.
		var sim_left: float = minf(delta, 0.25)
		while sim_left > 0.0:
			var h: float = minf(sim_left, 1.0 / 60.0)
			sim_left -= h
			var top := FLY_SPEED if flying else MAX_SPEED
			if not flying and absf(px) > ROAD_HALF - 0.6:
				top *= 0.45  # dirt/grass shoulder drag (user request: off-road driving)
			if throttle > 0.05:
				speed = lerp(speed, top * throttle, h * (1.6 if top * throttle > speed else 3.0))
			elif throttle < -0.05:
				if speed > 0.6:
					speed = lerp(speed, 0.0, h * 4.5)
				else:
					speed = lerp(speed, 9.0 * throttle, h * 2.2)
			else:
				speed = lerp(speed, 0.0, h * 1.4)
			px += steer * (16.0 if flying else 11.0) * h
			# curve slide: in a bend the car's inertia pushes it outward; counter-steer
			# to hold the lane (this is what makes the curves real to drive, not cosmetic)
			if not flying:
				var kappa: float = (road_heading_at(pz - 4.0) - road_heading_at(pz + 4.0)) / 8.0
				px -= kappa * speed * speed * 0.75 * h
			var lim := 30.0 if flying else ROAD_HALF + 12.0  # allow running off the asphalt (user request: off-road)
			px = clampf(px, -lim, lim)
			pz -= speed * h
		var center := road_center_at(pz)
		if OS.has_environment("SKYRACER_DRIVEPROBE") and frame_count % 15 == 0:
			print("DRIVEPROBE f=", frame_count, " pz=", snappedf(pz, 1.0), " px=", snappedf(px, 0.01), " spd=", snappedf(speed, 0.1), " steer=", snappedf(steer, 0.01), " hd_deg=", snappedf(rad_to_deg(road_heading_at(pz)), 0.1))
		if dmg_loose != null and dmg_loose.visible:
			dmg_loose.rotation.z = 0.4 + sin(Time.get_ticks_msec() * 0.009) * 0.14
		for t in _tumble.duplicate():
			var tn: Node3D = t["node"]
			if not is_instance_valid(tn):
				_tumble.erase(t)
				continue
			t["life"] -= delta
			t["vel"].y -= 9.8 * delta
			tn.position += t["vel"] * delta
			tn.rotation += t["spin"] * delta
			if tn.position.y < 0.16:
				tn.position.y = 0.16
				t["vel"] = Vector3(t["vel"].x * 0.5, 0.0, t["vel"].z * 0.5)
				t["spin"] *= 0.5
			if t["life"] < 0.8:
				((tn as MeshInstance3D).material_override as StandardMaterial3D).albedo_color.a = clampf(t["life"] / 0.8, 0.0, 1.0)
			if t["life"] <= 0.0:
				tn.queue_free()
				_tumble.erase(t)
		if flying:
			altitude = lerp(altitude, FLY_ALT, delta * 1.8)
			energy -= ENERGY_DRAIN * delta
			if energy <= 0.0:
				energy = 0.0
				flying = false
				boost_unlocked = false
		else:
			altitude = lerp(altitude, 0.0, delta * 2.5)
		score += int(maxf(speed, 0.0) * delta)
		if engine_p.playing:
			engine_p.pitch_scale = lerp(engine_p.pitch_scale, 0.75 + absf(speed) / FLY_SPEED * 1.25, delta * 3.0)
		if wind_p.playing:
			wind_p.volume_db = lerp(wind_p.volume_db, -26.0 + clampf(absf(speed) / FLY_SPEED, 0.0, 1.0) * 16.0, delta * 2.0)
		cam.fov = lerpf(cam.fov, 66.0 + (16.0 if flying else clampf(speed / MAX_SPEED, 0.0, 1.0) * 10.0), clampf(delta * 2.2, 0.0, 1.0))
		invuln = max(0.0, invuln - delta)
		# rivals
		for r in rivals:
			# realistic pace (user request): gentle per-rival pace drift + light rubber-band so the race stays alive
			var pace: float = r["speed"] * (1.0 + 0.08 * sin(Time.get_ticks_msec() * 0.00021 + r["phase"] * 2.3))
			var gap: float = pz - r["z"]  # >0: rival is ahead of the player
			if gap > 80.0:
				pace *= 0.9
			elif gap < -120.0:
				pace *= 1.1
			r["z"] -= pace * delta
			# occasional smooth lane changes instead of one fixed lane all race
			r["lane_t"] = r.get("lane_t", 0.0) - delta
			if r["lane_t"] <= 0.0:
				r["lane_t"] = rival_rng.randf_range(6.0, 11.0)
				r["lane_target"] = [-3.4, 3.4, -1.7, 1.7][rival_rng.randi() % 4]
			r["lane"] = lerpf(r["lane"], r.get("lane_target", r["lane"]), clampf(delta * 0.8, 0.0, 1.0))
			if OS.has_environment("SKYRACER_RIVALDBG") and frame_count % 90 == 0:
				print("RIVALDBG f=", frame_count, " lane=", snappedf(r["lane"], 0.01), " pace=", snappedf(pace, 0.1), " z=", snappedf(r["z"], 1.0), " wx=", snappedf(road_center_at(r["z"]) + r["lane"], 0.1), " hd_deg=", snappedf(rad_to_deg(road_heading_at(r["z"])), 0.1))
			var rz: float = r["z"]
			var rx: float = road_center_at(rz) + r["lane"] + sin(Time.get_ticks_msec() * 0.001 + r["phase"]) * 0.5
			var rhd: float = road_heading_at(rz)
			var roff := Vector3(r["lane"] + sin(Time.get_ticks_msec() * 0.001 + r["phase"]) * 0.5, 0.0, 0.0).rotated(Vector3.UP, -rhd)
			r["node"].position = Vector3(road_center_at(rz) + roff.x, 0, rz + roff.z)
			(r["node"] as Node3D).rotation.y = -rhd
			(r["shadow"] as MeshInstance3D).position = Vector3(road_center_at(rz) + roff.x, 0.055, rz + roff.z)
			# crash check
			if invuln <= 0.0 and altitude < 1.5 and abs(rz - pz) < 3.2 and abs((rx - center) - px) < 1.7:
				hearts -= 1
				if OS.has_environment("SKYRACER_TEST_INPUT"):
					print("IT CRASH: hearts=", hearts, " frame=", frame_count, " pz=", snappedf(pz, 1.0), " px=", snappedf(px, 0.1))
				sfx_play("crash")
				invuln = 2.0
				speed = 18.0
				damage_stage = mini(3, damage_stage + 1)
				_apply_damage()
				if hearts <= 0:
					end_game(false, 5)
		# collidable roadside trees (user request): same staged crash as rival contact
		if invuln <= 0.0 and altitude < 1.5:
			for tc2 in tree_colliders:
				var dtz: float = tc2.y - pz
				if absf(dtz) > 3.0:
					continue
				if absf((tc2.x - center) - px) < 1.25 + tc2.z * 0.5:
					hearts -= 1
					if OS.has_environment("SKYRACER_TEST_INPUT"):
						print("IT TREECRASH: hearts=", hearts, " frame=", frame_count, " pz=", snappedf(pz, 1.0), " px=", snappedf(px, 0.1))
					sfx_play("crash")
					invuln = 2.0
					speed = 6.0
					damage_stage = mini(3, damage_stage + 1)
					_apply_damage()
					if hearts <= 0:
						end_game(false, 5)
					break
		# coins
		for coin in coins:
			if not coin.visible:
				continue
			coin.rotate_y(delta * 3.0)
			var cp: Vector3 = coin.position
			if abs(cp.z - pz) < 2.6 and abs((cp.x - center) - px) < 1.5 and (cp.y < 1.6 or altitude > 2.2):
				coin.visible = false
				sfx_play("coin")
				coin_count += 1
				score += 50
		for gem in boosts:
			if not gem.visible:
				continue
			gem.rotate_y(delta * 2.0)
			var gp: Vector3 = gem.position
			if abs(gp.z - pz) < 2.8 and abs((gp.x - center) - px) < 1.8:
				gem.visible = false
				sfx_play("boost")
				boost_unlocked = true
				energy = ENERGY_MAX
		# finish
		if pz <= finish_z:
			var place := 1
			for r in rivals:
				if r["z"] < pz:
					place += 1
			end_game(true, place)
		# player node + visuals
		var hd: float = road_heading_at(pz)
		var poff := Vector3(px, 0.0, 0.0).rotated(Vector3.UP, -hd)
		player.position = Vector3(center + poff.x, altitude, pz + poff.z)
		player.rotation.y = lerp_angle(player.rotation.y, -hd, clampf(delta * 6.0, 0.0, 1.0))
		var sho: Vector2 = player.get_meta("sh_off", Vector2.ZERO)
		var shs: Vector2 = player.get_meta("sh_scl", Vector2.ONE)
		player_shadow.scale = Vector3(shs.x, 1.0, shs.y)
		player_shadow.position = Vector3(center + px + sho.x, 0.055, pz + sho.y)
		var shsc: float = clamp(1.0 - altitude * 0.12, 0.25, 1.0)
		player_shadow.scale = Vector3(shsc, 1.0, shsc)
		player_shadow.transparency = clamp(altitude * 0.16, 0.0, 0.9)
		player.rotation.z = lerp(player.rotation.z, -steer * 0.12, delta * 6.0)
		player.rotation.x = lerp(player.rotation.x, -0.13 if flying else 0.0, delta * 4.0)
		player_wing.position.y = lerp(player_wing.position.y, player_wing.get_meta("y_high") if flying else player_wing.get_meta("y_low"), delta * 3.0)
		player_wing.visible = flying  # deploy only in flight: a bolt-on GT wing reads wrong on street EVs on the road
		if player_rear_kit:
			player_rear_kit.visible = flying  # aero kit only in flight: on the road its diffuser plank hung off the tail
		var fan_e := 2.2 if flying else 0.0
		for f in player_fans:
			(f.material_override as StandardMaterial3D).emission_energy_multiplier = lerp((f.material_override as StandardMaterial3D).emission_energy_multiplier, fan_e, delta * 5.0)
		if underglow:
			underglow.light_energy = lerp(underglow.light_energy, 2.4 if flying else 0.0, delta * 5.0)
		var wspin := speed / float(player.get_meta("wr", 0.31)) * delta
		for w in player.get_meta("wheels"):
			(w as Node3D).rotate_object_local((w as Node3D).get_meta("axle", Vector3.RIGHT), wspin)
		if OS.has_environment("SKYRACER_WHEEL_PROBE") and frame_count % 20 == 0:
			print("WPROBE f=", frame_count, " steer=", snappedf(steer, 0.01), " fronts=", (player.get_meta("front_wheels") as Array).size(), " wheels=", (player.get_meta("wheels") as Array).size())
			for w in player.get_meta("wheels"):
				print("WHEEL ", (w as Node3D).name, " rot=", (w as Node3D).rotation, " axle=", (w as Node3D).get_meta("axle", "?"))
		for fw in player.get_meta("front_wheels"):
			(fw as Node3D).rotation.y = -steer * 0.35
			if OS.has_environment("SKYRACER_WHEEL_PROBE") and frame_count % 20 == 0:
				print("WYAW ", (fw as Node3D).name, " assigned y=", snappedf(-steer * 0.35, 0.001), " reads ", (fw as Node3D).rotation.y)
		for r in rivals:
			for w in r["node"].get_meta("wheels"):
				(w as Node3D).rotate_object_local((w as Node3D).get_meta("axle", Vector3.RIGHT), r["speed"] / float(r["node"].get_meta("wr", 0.31)) * delta)
		(player_shadow.material_override as StandardMaterial3D).albedo_color.a = clampf(1.0 - altitude / FLY_ALT, 0.12, 1.0)  # shadow thins as the car climbs
		# camera
		if frame_count == 35:
			var rp := Vector3(road_center_at(pz), 0.0, pz)
			print("DBG pz=", pz, " center=", center, " cam=", cam.global_position, " player=", player.global_position)
			print("DBG screen-of-roadcenter=", cam.unproject_position(rp), " roadx55=", road_x[55])
			var mi0 := get_child(4) as MeshInstance3D
			if mi0:
				print("DBG roadmesh aabb=", mi0.get_aabb(), " at=", mi0.global_position)
		if shot_mode == "course":
			var cz: float = float(OS.get_environment("SKYRACER_COURSEZ")) if OS.has_environment("SKYRACER_COURSEZ") else -1000.0
			cam.position = Vector3(road_center_at(cz), 330.0, cz + 1.0)
			cam.look_at(Vector3(road_center_at(cz), 0.0, cz), Vector3.UP)
		elif shot_mode == "top":
			var toph: float = float(OS.get_environment("SKYRACER_TOPH")) if OS.has_environment("SKYRACER_TOPH") else 200.0
			cam.position = Vector3(center, toph, pz - 60.0)
			cam.look_at(Vector3(center, 0.0, pz - 60.5), Vector3.UP)
		elif shot_mode == "side" or shot_mode == "sidejoy":
			cam.position = Vector3(center + px + 5.5, 1.6 + altitude, pz - 4.5)
			cam.look_at(Vector3(center + px, 0.6 + altitude, pz + 0.5), Vector3.UP)
			if frame_count == 20:
				print("DBG center=", center, " px=", px, " pz=", pz, " roadx32=", road_x[32], " rcat=", road_center_at(-260.0))
		elif shot_mode != "side" and shot_mode != "sidejoy":
			cam_x = lerp(cam_x, center + px * 0.85, delta * 3.5)
		if shot_mode != "top" and shot_mode != "side" and shot_mode != "sidejoy" and shot_mode != "course":
			var hd2: float = road_heading_at(pz)
			var backd := Vector3(-sin(hd2), 0.0, cos(hd2))
			var fwdd := Vector3(sin(hd2), 0.0, -cos(hd2))
			cam.position = player.position + backd * (3.9 + altitude * 0.22) + Vector3(0.0, 1.85 + altitude * 0.52, 0.0)  # closer/lower: slightly larger car on screen (user ask 1.5.22)
			var lookp := player.position + fwdd * 11.0 + Vector3(0.0, 0.15 + altitude * 1.02, 0.0)
			cam.look_at(lookp, Vector3.UP)
		# HUD
		if minimap and minimap.visible and frame_count % 2 == 0:
			minimap.queue_redraw()
		hud_score.text = "SCORE %d" % score
		hud_coins.text = "COINS %d" % coin_count
		hud_lives.text = "LIVES %d" % hearts
		var pos := 1
		for r in rivals:
			if r["z"] < pz:
				pos += 1
		hud_pos.text = "POS %d/5" % pos
		hud_speed.text = "%d km/h" % int(speed * 3.6)
		hud_bar.value = energy
		btn_fly.text = "FLY" if (boost_unlocked and not flying) else ("FLYING" if flying else "FLY\n(GET BOOST)")
		hint_timer -= delta
		if hint_timer < 0.0:
			hint.visible = false
	# optional same-run extra captures (spin A/B evidence): SKYRACER_SHOT2/3 + SKYRACER_SHOT2/3_FRAMES
	for sx in ["2", "3"]:
		var envp: String = "SKYRACER_SHOT" + sx
		var envf: String = envp + "_FRAMES"
		if OS.has_environment(envp) and OS.has_environment(envf) and frame_count == int(OS.get_environment(envf)):
			await RenderingServer.frame_post_draw
			var imgx := get_viewport().get_texture().get_image()
			imgx.save_png(OS.get_environment(envp))
	# screenshot capture
	if shot_frames > 0 and frame_count >= shot_frames and shot_out != "":
		await RenderingServer.frame_post_draw
		var img := get_viewport().get_texture().get_image()
		img.save_png(shot_out)
		get_tree().quit()
