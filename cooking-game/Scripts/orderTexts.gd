extends Node

var plainBurgerText: Array[String] = [
	"I want a plain burger please!",
	"Can I have a plain burger? No toppings!",
	"Give me a plain burger.",
	"Could I please get a plain burger? That's right, no toppings!"
]

var CheeseburgerText: Array[String] = [
	"Cheeseburger please!",
	"Could I get a cheeseburger?",
	"I want a cheeseburger.",
	"I want a plain burger... with cheese."
]

var RegularBurgerText: Array[String] = [
	"Can I get a burger with lettuce and cheese?",
	"I want cheese and lettuce on my burger!",
	"Give me a burger. What toppings? Lettuce and cheese.",
	"May I please get a cheeseburger with lettuce?"
]

func get_order_text(orderName: String) -> String:
	var index = randi_range(0, 3)
	match orderName:
		"Plain Burger":
			return plainBurgerText[index]
		"Cheeseburger":
			return CheeseburgerText[index]
		"Regular burger":
			return RegularBurgerText[index]
	return "Error"
