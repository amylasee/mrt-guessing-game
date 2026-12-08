extends LineEdit
@onready var line_edit: LineEdit = $"."	
	#print(user_answer)
	#need to figure out how to use this variable in the child in the parent node
func _ready():
	var answer = str(line_edit.text)
	var user_answer: String = answer.to_lower()
