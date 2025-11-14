
extends Node2D

var leaf_number = 1;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if leaf_number == 1 :
		$Leaf.texture = load("res://images/Leafs/leaf1.png");
	elif leaf_number == 8  :
		$Leaf.texture = load("res://images/Leafs/leaf8.png") ;
	elif leaf_number == 9  :
		$Leaf.texture = load("res://images/Leafs/leaf9.png") ;
	else:
		$Leaf.texture = load("res://images/Leafs/leaf_4.png") ;

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass;


func _on_btn_close_pressed() -> void:
	queue_free();
