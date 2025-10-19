extends Control

# variables
#rng - random number generator, mainly used for rpgs and gacha mechanics in gaming
var rng = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$RestartButton.visible = false
	$VictoryText.visible = false
	$Icon.visible = true
	$AtkButton.visible = true


# function for everytime we press the button HP will go down
func _on_button_pressed():
	var randomDamage: int = rng.randi_range(0, 25)
	$HealthBar.value -= randomDamage
	$TextEdit.text = " Oponent took " + str(randomDamage) + " damage"
	$TextEdit.modulate = Color.WHITE
	print(" Oponent took " + str(randomDamage) + " damage")
	
	# when you can't do anymore damage 
	if $HealthBar.value <= 0:
		#$HealthBar.value == 0
		$TextEdit.text = " Oponent defeated!"
		print(" Oponent defeated!")
		$AtkButton.visible = false
		$Icon.visible = false
		$VictoryText.visible = true
		$VictoryText.modulate = Color.GOLD
		$RestartButton.visible = true
	
	# oops the attack missed
	if randomDamage <= 0:
		$TextEdit.text = " OOPS! Your attack missed!"
		$TextEdit.modulate = Color.ROYAL_BLUE
		print(" OOPS! Your attack missed!")
		
	#CRITICAL HIT!!
	elif randomDamage == 25:
		$TextEdit.text = " CRITICAL HIT!"
		$TextEdit.modulate = Color.CRIMSON
		print(" CRITICAL HIT!") #btw don't ask why I have all these prints, I just wanted it that way



#func _restart():
	
	#pass
#I realized I dont' even need the useless ass function above me 

#restart the game
func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene() #sets scene back to original state
	
