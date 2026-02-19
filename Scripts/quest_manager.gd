extends Node

# Quest data: current collected amount and required amount for each item
var quest_data = {
	"WaterBottle": {"current": 0, "required": 1},
	"Medicine": {"current": 0, "required": 1},
	"Bag": {"current": 0, "required": 1},
	"Flashlight": {"current": 0, "required": 1},
	"Bandage": {"current": 0, "required": 1},
	"Battery": {"current": 0, "required": 1},
	"FirstAidKit": {"current": 0, "required": 1}
}

# True when all items are collected
var quest_completed := false

# Signal emitted whenever the quest updates (UI listens to this)
signal quest_updated

# Called by items when picked up
func add_item(item_name: String):
	if quest_completed:
		return
	
	if quest_data.has(item_name):
		var item = quest_data[item_name]
		
		if item["current"] < item["required"]:
			item["current"] += 1
	
	check_completion()
	emit_signal("quest_updated") # Notify UI

# Check if the quest is complete
func check_completion():
	for item in quest_data.values():
		if item["current"] < item["required"]:
			return
	quest_completed = true
