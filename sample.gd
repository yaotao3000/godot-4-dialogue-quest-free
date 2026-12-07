extends Control
## A single conversation. The labels and journal stay in sync with its chosen route.
var state := "quay"
var route := ""

func _ready() -> void:
	%First.pressed.connect(_first)
	%Second.pressed.connect(_daylight)
	%Restart.pressed.connect(_reset)
	_reset()

func _reset() -> void:
	state = "quay"
	route = ""
	%Speaker.text = "Mara · ferry keeper"
	%Line.text = "The bell rope snapped in the storm. How will you get the post across?"
	%Journal.text = "Waiting for a route across the river."
	%First.text = "Offer a lantern signal"
	%Second.show()
	%First.show()
	%First.grab_focus()

func _first() -> void:
	if state == "quay":
		_choose("lantern", "Signal the ferry with two white flashes.", "Two flashes it is. You can make the last crossing tonight.")
	elif state == "ready":
		state = "delivered"
		%Speaker.text = "Alder Bank · post office"
		%Line.text = "The post is dry. A clerk signs the delivery book."
		%Journal.text = "Post delivered by " + ("lantern signal." if route == "lantern" else "daylight ferry.")
		%First.hide()
		%Restart.grab_focus()

func _daylight() -> void:
	if state == "quay":
		_choose("daylight", "Carry the post on the morning ferry.", "Come at first light. The crew will see your hand signal from the far bank.")

func _choose(id: String, entry: String, reply: String) -> void:
	route = id
	state = "ready"
	%Journal.text = entry
	%Line.text = reply
	%First.text = "Deliver the post"
	%Second.hide()
	%First.grab_focus()
