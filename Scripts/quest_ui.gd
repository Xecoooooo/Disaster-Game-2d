extends CanvasLayer

@onready var quest_label = $Panel/MarginContainer/VBoxContainer/QuestLabel

func _ready():
	update_quest_text()

	# Connect to QuestManager signal
	if not QuestManager.quest_updated.is_connected(update_quest_text):
		QuestManager.quest_updated.connect(update_quest_text)

func update_quest_text():
	var text = "Find The Go Bag Items\n\n"
	
	for item_name in QuestManager.quest_data.keys():
		var item = QuestManager.quest_data[item_name]
		
		if item["current"] >= item["required"]:
			text += "✔ %s: %d/%d\n" % [item_name, item["current"], item["required"]]
		else:
			text += "%s: %d/%d\n" % [item_name, item["current"], item["required"]]
	
	if QuestManager.quest_completed:
		text += "\nAll Items Collected! ✔"
	
	quest_label.text = text
