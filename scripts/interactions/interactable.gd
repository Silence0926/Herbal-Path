extends StaticBody3D
class_name HerbalPathInteractable

## Shared contract for objects that can be targeted by the player's interaction ray.

@export var interaction_verb: String = "Interact"


func get_interaction_prompt() -> String:
	return "E — " + interaction_verb


func interact(_actor: Node) -> Dictionary:
	return {
		"success": false,
		"kind": "unsupported",
		"content_id": "",
		"title": "无法交互 / Cannot interact",
		"message": "此物件尚未实现交互。\nThis object does not implement an interaction yet."
	}
