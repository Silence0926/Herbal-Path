extends "res://scripts/interactions/interactable.gd"
class_name HerbSpecimen

## Data and inspection behavior for a single herb specimen.
## The initial specimen is fictional placeholder content, not botanical guidance.

@export_group("Identity")
@export var herb_id: String = ""
@export var common_name_zh: String = ""
@export var common_name_en: String = ""

@export_group("Observation")
@export_multiline var observation_note_zh: String = ""
@export_multiline var observation_note_en: String = ""


func interact(_actor: Node) -> Dictionary:
	if herb_id.strip_edges().is_empty():
		return _invalid_specimen_result()

	if common_name_zh.strip_edges().is_empty() or common_name_en.strip_edges().is_empty():
		return _invalid_specimen_result()

	if observation_note_zh.strip_edges().is_empty() or observation_note_en.strip_edges().is_empty():
		return _invalid_specimen_result()

	return {
		"success": true,
		"kind": "herb_inspection",
		"content_id": herb_id,
		"title": common_name_zh + " / " + common_name_en,
		"message": observation_note_zh + "\n" + observation_note_en
	}


func _invalid_specimen_result() -> Dictionary:
	return {
		"success": false,
		"kind": "invalid_herb_specimen",
		"content_id": herb_id,
		"title": "样本资料不完整 / Incomplete specimen record",
		"message": "此样本缺少必要的双语识别或观察资料。\nThis specimen is missing required bilingual identity or observation data."
	}
