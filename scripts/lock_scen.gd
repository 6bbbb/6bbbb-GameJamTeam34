extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $txt_digit1.text == "4" and $txt_digit2.text == "8" and $txt_digit3.text == "9" and $txt_digit4.text == "1":
		$Button.disabled = false;


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Win_Level.tscn");


func _on_btn_close_pressed() -> void:
	queue_free();
