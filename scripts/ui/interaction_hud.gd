extends CanvasLayer
class_name HerbalPathInteractionHUD

@onready var prompt_label: Label = $PromptLabel
@onready var result_panel: PanelContainer = $ResultPanel
@onready var result_label: Label = $ResultPanel/ResultLabel


func set_prompt(prompt: String) -> void:
	prompt_label.text = prompt
	prompt_label.visible = not prompt.is_empty()


func show_result(result: Dictionary) -> void:
	var title := str(result.get("title", "交互结果 / Interaction result"))
	var message := str(result.get("message", ""))
	result_label.text = title + "\n" + message
	result_panel.visible = true
