extends SceneTree
## Renders the whole Shop tab on a very tall viewport to audit every button. Use a temp XDG_DATA_HOME.
func _initialize() -> void:
	call_deferred("run")

func run() -> void:
	var gs := root.get_node("GameState")
	gs.reset_progress()
	root.content_scale_factor = 1.0
	root.content_scale_size = Vector2i.ZERO
	root.size = Vector2i(390, 844)
	var main := load("res://ui/main.gd").new() as Control
	root.add_child(main)
	main.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for i in 10:
		await process_frame
	main._select_tab(4)
	for i in 40:
		await process_frame
	var scroll := _find_scroll(main)
	var index := 0
	var last := -1
	while scroll != null:
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://Design/Previews/button_color/shop_%02d.png" % index)
		if scroll.scroll_vertical == last:
			break
		last = scroll.scroll_vertical
		scroll.scroll_vertical += 600
		for i in 8:
			await process_frame
		index += 1
	print("SHOTS ", index)
	quit()

func _find_scroll(node: Node) -> ScrollContainer:
	if node is ScrollContainer and node.is_visible_in_tree() and (node as ScrollContainer).get_v_scroll_bar().max_value > 900:
		return node
	for child in node.get_children():
		var found := _find_scroll(child)
		if found != null:
			return found
	return null
