extends SceneTree
const Soft = preload("res://ui/soft_miniature.gd")
## Captures every main tab (and the class popup) to audit action-button colours. Use a temp XDG_DATA_HOME.
func _initialize() -> void:
	call_deferred("run")

func shot(name: String) -> void:
	for i in 20:
		await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png("res://Design/Previews/button_color/%s_%s.png" % [name, Soft.active_palette()])

func run() -> void:
	var gs := root.get_node("GameState")
	gs.reset_progress()
	root.content_scale_factor = 1.0
	root.content_scale_size = Vector2i.ZERO
	root.size = Vector2i(int(OS.get_environment("RM_W") if OS.get_environment("RM_W") != "" else "390"), 844)
	var main := load("res://ui/main.gd").new() as Control
	root.add_child(main)
	main.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	await shot("race")
	for tab in [1, 2, 3, 4]:
		main._select_tab(tab)
		await shot("tab%d" % tab)
	main._select_tab(0)
	main._show_classes()
	await shot("classes")
	quit()
