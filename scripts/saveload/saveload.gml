global.score_frickface = 0
global.score_yomo = 0
global.score_carl = 0
global.score_zingaling = 0

function save() {
	
	var struct = {
		
score_frickface: global.score_frickface,
score_yomo: global.score_yomo,
score_carl: global.score_carl,
score_zingaling: global.score_zingaling

	}
	
	var _string = json_stringify(struct)
	
	////////////////////////////////
	
	var file = file_text_open_write("save.txt")
	
	file_text_write_string(file, _string)
	
	file_text_close(file)

}

function load() {
	
	if file_exists("save.txt") {
		
		var file = file_text_open_read("save.txt")
		
		var json = file_text_read_string(file)
		
		var struct = json_parse(json)
		
		global.score_frickface = struct.score_frickface
		global.score_yomo = struct.score_yomo
		global.score_carl = struct.score_carl
		global.score_zingaling = struct.score_zingaling
		
		////////////////////////////////////////////
		
		file_text_close(file)
		
	}

}