extends Node

var plainBurgerText: Array[String] = [
	"I want a plain burger please!",
	"Can I have a plain burger? No toppings!",
	"Give me a plain burger.",
	"Could I please get a plain burger?"
]

var BurgerWithLettuceText: Array[String] = [
	"Can I get a burger with just lettuce?",
	"I want lettuce on my burger. No other toppings!",
	"Give me a burger with lettuce, please.",
	"Could I have a burger? Lettuce only!"
]

var BurgerWithTomatoText: Array[String] = [
	"Can I get a burger with just tomato?",
	"I want tomato on my burger. Nothing else!",
	"Give me a burger with tomato, please.",
	"Could I have a burger? Tomato only!"
]

var BurgerWithOnionText: Array[String] = [
	"Can I get a burger with just onion?",
	"I want onion on my burger. No other toppings!",
	"Give me a burger with onion, please.",
	"Could I have a burger? Onion only!"
]

var BurgerWithLettuceAndTomatoText: Array[String] = [
	"Can I get a burger with lettuce and tomato only?",
	"I want lettuce and tomato on my burger. No cheese or onion!",
	"Give me a burger with just lettuce and tomato.",
	"Could I please get a burger? Only lettuce and tomato on top!"
]

var BurgerWithLettuceAndOnionText: Array[String] = [
	"Can I get a burger with lettuce and onion only?",
	"I want lettuce and onion on my burger. No cheese or tomato!",
	"Give me a burger with just lettuce and onion.",
	"Could I please get a burger? Only lettuce and onion on top!"
]

var BurgerWithTomatoAndOnionText: Array[String] = [
	"Can I get a burger with tomato and onion only?",
	"I want tomato and onion on my burger. No cheese or lettuce!",
	"Give me a burger with just tomato and onion.",
	"Could I please get a burger? Only tomato and onion on top!"
]

var BurgerWithLettuceTomatoAndOnionText: Array[String] = [
	"Can I get a burger with lettuce, tomato, and onion? No cheese!",
	"I want lettuce, tomato, and onion on my burger. Hold the cheese!",
	"Give me a burger with all three vegetables and no cheese.",
	"Could I have a burger with lettuce, tomato, and onion only?"
]

var CheeseburgerText: Array[String] = [
	"Cheeseburger please!",
	"Could I get a cheeseburger?",
	"I want a cheeseburger.",
	"I want a plain burger... with cheese."
]

var CheeseburgerWithLettuceText: Array[String] = [
	"Can I get a burger with lettuce and cheese?",
	"I want cheese and lettuce on my burger!",
	"Give me a burger. With cheese and lettuce.",
	"May I please get a cheeseburger with lettuce?"
]

var CheeseburgerWithTomatoText: Array[String] = [
	"Can I get a cheeseburger with just tomato?",
	"I want cheese and tomato on my burger. No lettuce or onion!",
	"Give me a burger with only cheese and tomato.",
	"May I please get a cheeseburger? Tomato is the only extra!"
]

var CheeseburgerWithOnionText: Array[String] = [
	"Can I get a cheeseburger with just onion?",
	"I want cheese and onion on my burger. No lettuce or tomato!",
	"Give me a burger with only cheese and onion.",
	"May I please get a cheeseburger? Onion is the only extra!"
]

var CheeseburgerWithLettuceAndTomatoText: Array[String] = [
	"Can I get a cheeseburger with lettuce and tomato? No onion!",
	"I want cheese, lettuce, and tomato on my burger. Hold the onion!",
	"Give me a cheeseburger with just lettuce and tomato.",
	"Could I have a burger with cheese, lettuce, and tomato only?"
]

var CheeseburgerWithLettuceAndOnionText: Array[String] = [
	"Can I get a cheeseburger with lettuce and onion? No tomato!",
	"I want cheese, lettuce, and onion on my burger. Hold the tomato!",
	"Give me a cheeseburger with just lettuce and onion.",
	"Could I have a burger with cheese, lettuce, and onion only?"
]

var CheeseburgerWithTomatoAndOnionText: Array[String] = [
	"Can I get a cheeseburger with tomato and onion? No lettuce.",
	"I want cheese, tomato, and onion on my burger. Hold the lettuce!",
	"Give me a cheeseburger with just tomato and onion.",
	"Could I have a burger with cheese, tomato, and onion only?"
]

var CheeseburgerWithLettuceTomatoAndOnionText: Array[String] = [
	"Can I get a cheeseburger with lettuce, tomato, and onion?",
	"I want everything! Cheese, lettuce, tomato, and onion!",
	"Give me a burger with cheese and all three vegetables.",
	"Could I please get a cheeseburger with every toppings?"
]

var PattyOnlyText: Array[String] = [
	"Can I get a patty? ..Yes, that's it.",
	"A burger please! No toppings... no bun either.",
	"I want a plain patty, no bun.",
	"I just want the patty."
]

var SaladText: Array[String] = [
	"Can I get a vegan burger? Just tomato and lettuce. No bun!",
	"I want a salad. What, you don't sell salads? Make one anyways!",
	"May I get a salad? That's just tomato and lettuce.",
	"I don't want a bun or patty! Just tomato and lettuce please!"
]

func get_order_text(orderName: String) -> String:
	var index = randi_range(0, 3)
	match orderName:
		"Plain Burger":
			return plainBurgerText[index]
		"Burger with lettuce":
			return BurgerWithLettuceText[index]
		"Burger with tomato":
			return BurgerWithTomatoText[index]
		"Burger with onion":
			return BurgerWithOnionText[index]
		"Burger with lettuce and tomato":
			return BurgerWithLettuceAndTomatoText[index]
		"Burger with lettuce and onion":
			return BurgerWithLettuceAndOnionText[index]
		"Burger with tomato and onion":
			return BurgerWithTomatoAndOnionText[index]
		"Burger with lettuce, tomato, and onion":
			return BurgerWithLettuceTomatoAndOnionText[index]
		"Cheeseburger":
			return CheeseburgerText[index]
		"Cheeseburger with lettuce":
			return CheeseburgerWithLettuceText[index]
		"Cheeseburger with tomato":
			return CheeseburgerWithTomatoText[index]
		"Cheeseburger with onion":
			return CheeseburgerWithOnionText[index]
		"Cheeseburger with lettuce and tomato":
			return CheeseburgerWithLettuceAndTomatoText[index]
		"Cheeseburger with lettuce and onion":
			return CheeseburgerWithLettuceAndOnionText[index]
		"Cheeseburger with tomato and onion":
			return CheeseburgerWithTomatoAndOnionText[index]
		"Cheeseburger with lettuce, tomato, and onion":
			return CheeseburgerWithLettuceTomatoAndOnionText[index]
		"Patty Only":
			return PattyOnlyText[index]
		"Salad":
			return SaladText[index]
	return "Error"
