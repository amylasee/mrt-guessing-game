extends Control
@onready var line_edit: LineEdit = $LineEdit
@onready var button: Button = $Button
@onready var timer: Timer = $Timer2
#bunch of trains----------------------
	#north south bs
const NSL: Array[String] = [
	"Jurong East", "Bukit Batok", "Bukit Gombak", "Choa Chu Kang", "Yew Tee", 
	"Kranji", "Marsiling", "Woodlands", "Admiralty", "Sembawang", 
	"Canberra", "Yishun", "Khatib", "Yio Chu Kang", "Ang Mo Kio", 
	"Bishan", "Braddell", "Toa Payoh", "Novena", "Newton", 
	"Orchard", "Somerset", "Dhoby Ghaut", "City Hall", "Raffles Place", 
	"Marina Bay", "Marina South Pier"
	]
var NSL_CASEFOLD: Array = NSL.map(func(x): return x.to_lower())
	#east west bs
const EWL: Array[String] = [
	"Pasir Ris", "Tampines", "Simei", "Tanah Merah", "Bedok", 
	"Kembangan", "Eunos", "Paya Lebar", "Aljunied", "Kallang", 
	"Lavender", "Bugis", "City Hall", "Raffles Place", "Tanjong Pagar", 
	"Outram Park", "Tiong Bahru", "Redhill", "Queenstown", "Commonwealth", 
	"Buona Vista", "Dover", "Clementi", "Jurong East", "Chinese Garden", 
	"Lakeside", "Boon Lay", "Pioneer", "Joo Koon", "Gul Circle", 
	"Tuas Crescent", "Tuas West Road", "Tuas Link", "Expo", "Changi Airport"
	]
var EWL_CASEFOLD: Array = EWL.map(func(x): return x.to_lower())
	#north east bs
const NEL: Array[String] = [
	"HarbourFront", "Outram Park", "Chinatown", "Clarke Quay", "Dhoby Ghaut", 
	"Little India", "Farrer Park", "Boon Keng", "Potong Pasir", "Woodleigh", 
	"Serangoon", "Kovan", "Hougang", "Buangkok", "Sengkang", 
	"Punggol", "Punggol Coast"
	]
var NEL_CASEFOLD: Array = NEL.map(func(x): return x.to_lower())
	#circle line bs
const CCL: Array[String] = [
	"Dhoby Ghaut", "Bras Basah", "Esplanade", "Promenade", "Nicoll Highway", 
	"Stadium", "Mountbatten", "Dakota", "Paya Lebar", "MacPherson", 
	"Tai Seng", "Bartley", "Serangoon", "Lorong Chuan", "Bishan", 
	"Marymount", "Caldecott", "Botanic Gardens", "Farrer Road", "Holland Village", 
	"Buona Vista", "one-north", "Kent Ridge", "Haw Par Villa", "Pasir Panjang", 
	"Labrador Park", "Telok Blangah", "HarbourFront", "Keppel", "Cantonment", 
	"Prince Edward Road", "Bayfront", "Marina Bay"
	]
var CCL_CASEFOLD: Array = CCL.map(func(x): return x.to_lower())
	#downtown bs
const DTL: Array[String] = [
	"Bukit Panjang", "Cashew", "Hillview", "Hume", "Beauty World", 
	"King Albert Park", "Sixth Avenue", "Tan Kah Kee", "Botanic Gardens", "Stevens", 
	"Newton", "Little India", "Rochor", "Bugis", "Promenade", 
	"Bayfront", "Downtown", "Telok Ayer", "Chinatown", "Fort Canning", 
	"Bencoolen", "Jalan Besar", "Bendemeer", "Geylang Bahru", "Mattar", 
	"MacPherson", "Ubi", "Kaki Bukit", "Bedok North", "Bedok Reservoir", 
	"Tampines West", "Tampines", "Tampines East", "Upper Changi", "Expo"
	]
var DTL_CASEFOLD: Array = DTL.map(func(x): return x.to_lower())
	#thomson east coast bs
const TEL: Array[String] = [
	"Woodlands North", "Woodlands", "Woodlands South", "Springleaf", "Lentor", 
	"Mayflower", "Bright Hill", "Upper Thomson", "Caldecott", "Stevens", 
	"Napier", "Orchard Boulevard", "Orchard", "Great World", "Havelock", 
	"Outram Park", "Maxwell", "Shenton Way", "Marina Bay", "Gardens by the Bay", 
	"Tanjong Rhu", "Katong Park", "Tanjong Katong", "Marine Parade", "Marine Terrace", 
	"Siglap", "Bayshore"
	]
var TEL_CASEFOLD: Array = TEL.map(func(x): return x.to_lower())
#pack it up lil bro
var ALL: Array = NSL + EWL + NEL + CCL + DTL + TEL
var ALL_CASEFOLD: Array = ALL.map(func(x): return x.to_lower())
#end of train bs-------------------------------
#choose station---------
var mrt = str(ALL.pick_random())
var mrt_answer = str(mrt.to_lower())
#-------------------------------
var score = 0
var attempts = 7
var time = 0
var seconds: int = 0
var start_game: bool = false
var problem = 0
var user_initiated = false
var new_user_input = false
var mistakes_made = 0
var mispelled_tampines = false
var mispelled_onenorth = false
var user_input_times = 0
#score saving bs will deal with it later------------------
#var save_path = "user://score.save"
#var file = FileAccess.open(save_path, FileAccess.READ)
#var highscore = file.get_var()
#func load_score():
	#if FileAccess.file_exists(save_path):
		#print("file found")
	#else:
		#print("file not found")
		#var highscore = 0
#func save_score():
	#var file = FileAccess.open(save_path, FileAccess.WRITE)
	#file.store_var(highscore)
#-----------------------------------------
func _process(delta: float) -> void:
	$ProgressBar.value = time
	#print(time)
	#print(attempts)
	if attempts > 0 and user_initiated == true:
		#print("game is still running")
		#print(start_game)
		start_game = true
	else:
		start_game = false
	if attempts == 0:
		start_game = false
		$Button.show()
		$GameOver.show()
		$GameOver.play()
		$LineEdit.editable = false
		$EndGameText.text = "Insufficient card balance..  You ran out of attempts"
		$EndGameText.show()
		user_input_times = 0
	#print(start_game)
	var round_time = round(time) 
	$Timer.text = str(round_time)
	$Timer.hide()
	if start_game == false:
		time = 0
		$HintMessages.hide()
		$HintMessages2.hide()
		$HintMessages3.hide()
		$InProgress.hide()
	if start_game == true:
		if time < 120:
			time += delta
			$Button.hide()
			$InProgress.show()
			$InProgress.play()
			$TimeUp.hide()
			$LineEdit.editable = true
			$EndGameText.hide()
		if time > 120:
			$RichTextLabel.hide()
			$HintMessages.hide()
			$HintMessages2.hide()
			$HintMessages3.hide()
			$InProgress.hide()
			$Button.show()
			$TimeUp.show()
			$TimeUp.play()
			$GameOver.hide()
			$LineEdit.editable = false
			start_game = false
			$EndGameText.text = "Time's up - " + str(score) + " stations guessed successfully"
			$EndGameText.show()
			user_input_times = 0
	$Attempts.frame = attempts
	if mistakes_made > 1:
		$LineEdit.placeholder_text = "Station starts with " + mrt.left(1)
	elif mispelled_tampines == true:
		$LineEdit.placeholder_text = "'Tampines' by the way"
	elif mispelled_onenorth == true:
		$LineEdit.placeholder_text = "one-north has a -"
	else:
		$LineEdit.placeholder_text = "Enter an MRT station..."
func _ready() -> void:
	$Attempts/AnimationPlayer.play("hover")
	$AttemptsLeft.hide()
	$Button.hide()
	$TimerReduced.hide()
	attempts = 7
	score = 0
	$StartGameText.show()
	$StartGameText/AnimationPlayer.play("slidein")
	$TitleScreen.show()
	$TitleScreen.play()
	$TitleScreen/AnimationPlayer.play("slidein")
	$TimeUp.hide()
	$GameOver.hide()
	$EndGameText.hide()
func _on_button_pressed() -> void:
	attempts = 7
	$LineEdit.editable = true
	print(attempts)
	$Button.hide()
	$GameOver.hide()
	$AttemptsLeft.text = str(attempts)
	time = 0
	$LineEdit.placeholder_text = "Enter an MRT station..."
	$InProgress/AnimationPlayer.play("enter")
	score = 0
func _on_text_submitted(new_text: String) -> void:	
	user_input_times += 1
	print(attempts, " attempts left")
	$StartGameText.hide()
	$EndGameText.hide()
	$TitleScreen.hide()
	$TimeUp.hide()
	new_user_input = true
	user_initiated = true
	print("User has submitted new text")
	#PROBLEM IS ITS ONLY GONNA CHECK WHEN YOU SUBMIT TEXT
	#if attempts > 0:
		#print(attempts, "game is still running")
		#print(start_game)
	#start_game = true
	if user_input_times == 1:
		$InProgress/AnimationPlayer.play("enter")
	$HintMessages.text = ""
	$HintMessages2.text = ""
	$RichTextLabel.text = ""
	if start_game == true:
		$Button.hide()
		start_game = true
		$InProgress.show()
		print("game start")
	else:
		$Button.show()
		$Button/AnimationPlayer.play("enter")
		$RichTextLabel.hide()
		$HintMessages.hide()
		$HintMessages2.hide()
		$InProgress.hide()
		print("false")
		$LineEdit.editable = false
		start_game = false
		#misc variables-----------
	var game_over: bool = false
	var display = ""
	var display2 = ""
	var display3 = ""
	
	$ScoreCounter.text = str(score)
	$AttemptsLeft.text = str(attempts)
	#----------------------------------
	

	#for testing purposes:---------
	print(mrt_answer)
	#------------------------------
	
	#Line hint mechanism----------------
	var mrt_answer_line: Array = []
	if mrt_answer in NSL_CASEFOLD: mrt_answer_line.append("NSL")
	if mrt_answer in EWL_CASEFOLD: mrt_answer_line.append("EWL")
	if mrt_answer in NEL_CASEFOLD: mrt_answer_line.append("NEL")
	if mrt_answer in CCL_CASEFOLD: mrt_answer_line.append("CCL")
	if mrt_answer in DTL_CASEFOLD: mrt_answer_line.append("DTL")
	if mrt_answer in TEL_CASEFOLD: mrt_answer_line.append("TEL")
	var correct_lines: int = 0
	correct_lines = mrt_answer_line.size()
	
	#Doing stuff with the user input---------------------
	
	#var user_answer_main = str($LineEdit.text)
	var user_answer = str(get_tree().root.get_node("UI/LineEdit").text)
	print(user_answer)
	var user_answer_casefold = user_answer.to_lower()
	var user_answer_line: Array = []
	if user_answer in NSL_CASEFOLD: user_answer_line.append("NSL")
	if user_answer in EWL_CASEFOLD: user_answer_line.append("EWL")
	if user_answer in NEL_CASEFOLD: user_answer_line.append("NEL")
	if user_answer in CCL_CASEFOLD: user_answer_line.append("CCL")
	if user_answer in DTL_CASEFOLD: user_answer_line.append("DTL")
	if user_answer in TEL_CASEFOLD: user_answer_line.append("TEL")
	#------------------------------------------------------------
	#successful
	if user_answer_casefold == mrt_answer:
		mrt = str(ALL.pick_random())
		mrt_answer = str(mrt.to_lower())
		$InProgress/AnimationPlayer.play("hop")
		score += 1
		problem = 1
		$HintMessages3.hide()
		$ScoreCounter.text = str(score)
		$RichTextLabel.show()
		$RichTextLabel.text = "Success! Next station.."
		#TP system----------------------------------------------
		if score % 1 == 0 and attempts < 7 and score > 0:
			attempts += 2
		#-----------------------------------------
		mistakes_made = 0
		new_user_input = false
		print("User has finished input")
		#print(user_answer)
		#print(user_answer_line)
		print(mrt_answer)
		mrt_answer_line = []
		if mrt_answer in NSL_CASEFOLD: mrt_answer_line.append("NSL")
		if mrt_answer in EWL_CASEFOLD: mrt_answer_line.append("EWL")
		if mrt_answer in NEL_CASEFOLD: mrt_answer_line.append("NEL")
		if mrt_answer in CCL_CASEFOLD: mrt_answer_line.append("CCL")
		if mrt_answer in DTL_CASEFOLD: mrt_answer_line.append("DTL")
		if mrt_answer in TEL_CASEFOLD: mrt_answer_line.append("TEL")
		print(mrt_answer_line)
		var total_correct_lines = 0
		var lineno = 0
		for mrt_line_num in mrt_answer_line:
			lineno += 1
		for correct_line in user_answer_line:
			if correct_line in mrt_answer_line:
				total_correct_lines += 1
		var st = ""
		for i in user_answer_line:
			st = st + str(i) + " "
		$LineEdit.editable = false
		await get_tree().create_timer(0.5).timeout
		if new_user_input == false:
			if total_correct_lines != 0:
				$RichTextLabel.text = "Your previous station shares lines with the target station."
			elif total_correct_lines == 0:
				$RichTextLabel.text = "Your previous station is on a different line to the target station."
		else:
			$RichTextLabel.text = ""
		$LineEdit.editable = true
		if time > 10:
			time -= 10
			$TimerReduced.show()
			$TimerReduced/AnimationPlayer.play("fade_out")
	#unsuccessful
	else:
		var total_correct_lines = 0
		var lineno = 0
		for mrt_line_num in mrt_answer_line:
			lineno += 1
		for correct_line in user_answer_line:
			if correct_line in mrt_answer_line:
				total_correct_lines += 1
				
		print("total correct lines:", total_correct_lines)
		var st = ""
		for i in user_answer_line:
			st = st + str(i) + " "
		if total_correct_lines != 0:
			attempts -= 1
			mistakes_made += 1
			$LineEdit/AnimationPlayer.play("wrong")
			problem = 2 #for when the problem shows 2 lines of text
			$AttemptsLeft.text = str(attempts)
			print(attempts)
			print(display)
			display = "Your entered station is on " + str(st)
			$HintMessages.text = display
			display2 = str(total_correct_lines) + " out of " + str(lineno) + " lines correct"
			$HintMessages2.text = display2
			if attempts > 0:
				$HintMessages.show()
				$HintMessages2.show()
			else:
				$HintMessages.hide()
				$HintMessages2.hide()
			
		elif total_correct_lines == 0 and user_answer in ALL_CASEFOLD:
			attempts -= 1
			mistakes_made += 1
			$LineEdit/AnimationPlayer.play("wrong")
			problem = 1 #for when problem shows 1 line of text
			$AttemptsLeft.text = str(attempts)
			print(attempts)
			display = "Your entered station belongs to a different line, try again."
			$HintMessages.text = " "
			$HintMessages.text = display
			if attempts > 0:
				$HintMessages.show()
			else:
				$HintMessages.hide()
		else:
			$LineEdit/AnimationPlayer.play("wrong")
			problem = 2 #for when the problem shows 2 lines of text
			display = "Hmm.. this station name doesn't quite seem to ring a bell"
			$HintMessages.text = display
			display2 = "Check your spelling! No attempts were deducted"
			$HintMessages2.text = display2
			$HintMessages.show()
			$HintMessages2.show()

	
	#Hint by character number--------------------------
	var mrt_answer_nospaces = mrt_answer.replace(" ", "")
	var correct_character_num = mrt_answer_nospaces.length()
	var user_answer_nospaces = user_answer.replace(" ", "")
	var user_character_num = user_answer_nospaces.length()
	var character_num_difference = abs(correct_character_num - user_character_num)
	if character_num_difference > 1:
		display3 = "You are " + str(character_num_difference) + " letters off from the correct station name."
		if problem == 1:
			$HintMessages2.show()
			$HintMessages2.text = display3
			$HintMessages3.hide()
		elif problem == 2:
			$HintMessages3.show()
			$HintMessages3.text = display3
	elif character_num_difference == 1:
		display3 = "You are " + str(character_num_difference) + " letter off from the correct station name."
		if problem == 1:
			$HintMessages2.show()
			$HintMessages2.text = display3
			$HintMessages3.hide()
		elif problem == 2:
			$HintMessages3.show()
			$HintMessages3.text = display3
		elif $HintMessages2.show() == false:
			$HintMessages2.text = display3
			$HintMessages3.hide()
	#print(character_num_difference)
	print(problem)
	#Some funny things-------------
	if user_answer.contains("tampenis"):
		mispelled_tampines = true
	if user_answer.contains("one north"):
		mispelled_onenorth = true
	if start_game == false:
		$Button/AnimationPlayer.play("enter")
		
