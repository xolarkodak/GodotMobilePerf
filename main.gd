extends Control

@onready var label := $Label
@onready var label_fps := $Label_fps

var t_a:Array
var t_n:int
var n:int

func _ready():
	t_a = $Visual.get_children()
	t_n = t_a.size()
	$Label_engine.text = Engine.get_version_info()["string"]

func _process(delta):
	label_fps.text = str(snapped(1/delta, 0.01))

func add_texture():
	n += 1
	
	if n <= t_n:
		t_a[n - 1].show()
	else:
		n = 0
		for i in t_a:
			i.hide()
	
	label.text = str(n)
