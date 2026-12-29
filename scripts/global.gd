extends Node

const SCREEN_WIDTH: float = 180.0
const SCREEN_HEIGHT: float = 320.0
const MARGIN: float = 10.0

const SAVEFILE = "user://flippyfly.save"

var best: int = 0

func _ready():
	load_best()

# save best score
func save_best():
	var file = FileAccess.open(SAVEFILE, FileAccess.WRITE)
	file.store_32(best)
	file.close()

# load best score
func load_best():
	if FileAccess.file_exists(SAVEFILE):
		var file = FileAccess.open(SAVEFILE, FileAccess.READ)
		best = file.get_32()
		file.close()
