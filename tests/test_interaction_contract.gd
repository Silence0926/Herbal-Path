extends SceneTree

const HerbSpecimen = preload("res://scripts/herbs/herb_specimen.gd")
const MainScene = preload("res://scenes/main.tscn")
const InteractionHUD = preload("res://scripts/ui/interaction_hud.gd")


func _initialize() -> void:
	call_deferred("_run_tests")


func _run_tests() -> void:
	var specimen = HerbSpecimen.new()
	specimen.herb_id = "herb.test.specimen"
	specimen.common_name_zh = "测试药材"
	specimen.common_name_en = "Test Herb"
	specimen.observation_note_zh = "叶片呈对生排列。"
	specimen.observation_note_en = "Leaves are arranged in opposite pairs."

	var result: Dictionary = specimen.interact(null)

	assert(result.get("success", false), "A valid herb specimen should be inspectable.")
	assert(result.get("kind", "") == "herb_inspection", "The result kind should identify herb inspection.")
	assert(result.get("content_id", "") == "herb.test.specimen", "The stable herb ID must be preserved.")
	assert(result.get("title", "") == "测试药材 / Test Herb", "The result title should be bilingual.")
	assert(result.get("message", "") == "叶片呈对生排列。\nLeaves are arranged in opposite pairs.", "The observation note should be bilingual.")

	specimen.herb_id = ""
	var invalid_result: Dictionary = specimen.interact(null)
	assert(not invalid_result.get("success", true), "A specimen without a stable ID must fail safely.")
	assert(invalid_result.get("kind", "") == "invalid_herb_specimen", "Invalid specimen data should have an explicit failure kind.")
	specimen.free()

	var world: Node3D = MainScene.instantiate()
	root.add_child(world)
	var placed_specimen := world.get_node("HerbSpecimen") as HerbSpecimen
	assert(placed_specimen != null, "The main world should contain the herb specimen.")
	assert(placed_specimen.herb_id == "demo.herb.unidentified.001", "The placed specimen should use its stable content ID.")

	var player := world.get_node("Player")
	assert(player.get_node("InteractionHUD") is InteractionHUD, "The player should have the interaction feedback HUD.")
	world.free()

	print("PASS: herb inspection contract, invalid-data handling, and world wiring")
	quit(0)
