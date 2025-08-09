extends Node

@onready var label = $Label
@onready var time = $Timer

func _ready():
	time.start()

func _process(delta):
	update_label_text()

func update_label_text():
	label.text = str(ceil(time.time_left))
