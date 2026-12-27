extends Node3D

const CarScript = preload("res://scripts/player_car.gd")

var car: CharacterBody3D
var hud: CanvasLayer

func _ready() -> void:
    _make_world()
    _make_car()
    _make_camera()
    _make_hud()

func _make_world() -> void:
    var world_env := WorldEnvironment.new()
    var env := Environment.new()
    env.background_mode = Environment.BG_SKY
    env.sky = Sky.new()
    env.sky.sky_material = ProceduralSkyMaterial.new()
    env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
    env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
    world_env.environment = env
    add_child(world_env)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -28, 0)
    sun.light_energy = 1.15
    sun.shadow_enabled = true
    add_child(sun)

    _box("Ground", Vector3(0, -0.55, 0), Vector3(240, 1, 240), Color(0.20, 0.38, 0.19), true)
    _box("MainRoad", Vector3(0, -0.02, 0), Vector3(15, 0.12, 220), Color(0.12, 0.13, 0.15), false)
    _box("CrossRoad", Vector3(0, 0.0, -42), Vector3(180, 0.13, 12), Color(0.12, 0.13, 0.15), false)

    for z in range(-105, 110, 12):
        _box("RoadDash", Vector3(0, 0.075, z), Vector3(0.22, 0.025, 5), Color(0.95, 0.88, 0.55), false)

    _box("SidewalkL", Vector3(-9.2, 0.12, 0), Vector3(2.5, 0.28, 220), Color(0.48, 0.49, 0.47), true)
    _box("SidewalkR", Vector3(9.2, 0.12, 0), Vector3(2.5, 0.28, 220), Color(0.48, 0.49, 0.47), true)

    var rng := RandomNumberGenerator.new()
    rng.seed = 7241

    for side: int in [-1, 1]:
        for i in range(12):
            var z := -100.0 + i * 18.0
            var x: float = float(side) * rng.randf_range(18.0, 34.0)
            var h := rng.randf_range(7.0, 22.0)
            var w := rng.randf_range(9.0, 15.0)
            var d := rng.randf_range(10.0, 16.0)
            var color := Color.from_hsv(rng.randf_range(0.04, 0.12), rng.randf_range(0.12, 0.3), rng.randf_range(0.48, 0.75))
            _box("Building", Vector3(x, h / 2.0, z), Vector3(w, h, d), color, true)
            _box("Roof", Vector3(x, h + 0.15, z), Vector3(w * 0.55, 0.3, d * 0.55), color.darkened(0.15), false)

    for i in range(34):
        var z := rng.randf_range(-105.0, 105.0)
        var side := -1 if i % 2 == 0 else 1
        var x := side * rng.randf_range(12.0, 17.0)
        _make_tree(Vector3(x, 0, z))

func _box(n: String, pos: Vector3, size: Vector3, color: Color, collision: bool) -> void:
    var body := StaticBody3D.new() if collision else Node3D.new()
    body.name = n
    body.position = pos

    var mesh := MeshInstance3D.new()
    var box := BoxMesh.new()
    box.size = size
    mesh.mesh = box

    var mat := StandardMaterial3D.new()
    mat.albedo_color = color
    mat.roughness = 0.82
    mesh.material_override = mat
    body.add_child(mesh)

    if collision:
        var shape := CollisionShape3D.new()
        var s := BoxShape3D.new()
        s.size = size
        shape.shape = s
        body.add_child(shape)

    add_child(body)

func _make_tree(pos: Vector3) -> void:
    var trunk := MeshInstance3D.new()
    var cyl := CylinderMesh.new()
    cyl.top_radius = 0.18
    cyl.bottom_radius = 0.28
    cyl.height = 2.2
    trunk.mesh = cyl
    trunk.position = pos + Vector3(0, 1.1, 0)

    var bark := StandardMaterial3D.new()
    bark.albedo_color = Color(0.28, 0.16, 0.08)
    trunk.material_override = bark
    add_child(trunk)

    var crown := MeshInstance3D.new()
    var sphere := SphereMesh.new()
    sphere.radius = 1.25
    sphere.height = 2.2
    crown.mesh = sphere
    crown.position = pos + Vector3(0, 2.8, 0)

    var leaves := StandardMaterial3D.new()
    leaves.albedo_color = Color(0.10, 0.34, 0.13)
    crown.material_override = leaves
    add_child(crown)

func _make_car() -> void:
    car = CharacterBody3D.new()
    car.name = "PlayerCar"
    car.position = Vector3(0, 0.75, 35)
    car.set_script(CarScript)
    add_child(car)

    var body_mesh := MeshInstance3D.new()
    var body_box := BoxMesh.new()
    body_box.size = Vector3(2.0, 0.65, 4.0)
    body_mesh.mesh = body_box

    var paint := StandardMaterial3D.new()
    paint.albedo_color = Color(0.72, 0.035, 0.025)
    paint.metallic = 0.55
    paint.roughness = 0.28
    body_mesh.material_override = paint
    body_mesh.position.y = 0.05
    car.add_child(body_mesh)

    var cabin := MeshInstance3D.new()
    var cabin_box := BoxMesh.new()
    cabin_box.size = Vector3(1.55, 0.62, 1.8)
    cabin.mesh = cabin_box

    var glass := StandardMaterial3D.new()
    glass.albedo_color = Color(0.07, 0.13, 0.18)
    glass.metallic = 0.35
    glass.roughness = 0.18
    cabin.material_override = glass
    cabin.position = Vector3(0, 0.62, -0.15)
    car.add_child(cabin)

    for x in [-1.0, 1.0]:
        for z in [-1.35, 1.35]:
            var wheel := MeshInstance3D.new()
            var wm := CylinderMesh.new()
            wm.top_radius = 0.42
            wm.bottom_radius = 0.42
            wm.height = 0.28
            wheel.mesh = wm
            wheel.rotation_degrees.z = 90
            wheel.position = Vector3(x, -0.22, z)

            var rubber := StandardMaterial3D.new()
            rubber.albedo_color = Color(0.025, 0.025, 0.028)
            wheel.material_override = rubber
            car.add_child(wheel)

    var col := CollisionShape3D.new()
    var cs := BoxShape3D.new()
    cs.size = Vector3(2.0, 1.25, 4.0)
    col.shape = cs
    car.add_child(col)

func _make_camera() -> void:
    var cam := Camera3D.new()
    cam.name = "FollowCamera"
    cam.position = Vector3(0, 5.2, 10.5)
    cam.rotation_degrees = Vector3(-18, 0, 0)
    cam.current = true
    car.add_child(cam)

func _make_hud() -> void:
    hud = CanvasLayer.new()
    add_child(hud)

    var speed := Label.new()
    speed.name = "Speed"
    speed.text = "0 km/h"
    speed.position = Vector2(24, 20)
    speed.add_theme_font_size_override("font_size", 28)
    hud.add_child(speed)

    var info := Label.new()
    info.text = "OPEN DRIVE 3D  •  OFFLINE"
    info.position = Vector2(24, 58)
    info.add_theme_font_size_override("font_size", 15)
    hud.add_child(info)

    var speed_timer := Timer.new()
    speed_timer.wait_time = 0.1
    speed_timer.timeout.connect(func():
        speed.text = "%d km/h" % int(abs(car.speed) * 3.6)
    )
    hud.add_child(speed_timer)
    speed_timer.start()

    _add_touch_button("◀", Vector2(30, -120), "left")
    _add_touch_button("▶", Vector2(150, -120), "right")
    _add_touch_button("▲", Vector2(-150, -120), "gas")
    _add_touch_button("▼", Vector2(-30, -120), "brake")

func _add_touch_button(caption: String, offset: Vector2, action: String) -> void:
    var btn := Button.new()
    btn.text = caption
    btn.custom_minimum_size = Vector2(82, 82)
    btn.add_theme_font_size_override("font_size", 28)
    btn.modulate = Color(1, 1, 1, 0.82)

    var anchor := Control.new()

    if action in ["gas", "brake"]:
        anchor.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
    else:
        anchor.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)

    anchor.position = offset
    anchor.add_child(btn)
    btn.set_anchors_preset(Control.PRESET_FULL_RECT)
    hud.add_child(anchor)

    btn.button_down.connect(func(): _set_action(action, true))
    btn.button_up.connect(func(): _set_action(action, false))

func _set_action(action: String, pressed: bool) -> void:
    var input_name := "steer_left" if action == "left" else "steer_right" if action == "right" else "accelerate" if action == "gas" else "brake"

    if pressed:
        Input.action_press(input_name)
    else:
        Input.action_release(input_name)
