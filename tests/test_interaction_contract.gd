extends SceneTree

const HerbSpecimen = preload("res://scripts/herbs/herb_specimen.gd")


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

	specimen.free()
	print("PASS: herb specimen interaction contract")
	quit(0)
