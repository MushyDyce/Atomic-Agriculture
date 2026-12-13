extends Node2D

var campos = 3
var clickable = 0
var buyable = 0
var sellable = 0
var planted = 0
var harvestable = 0
var mutation = 0
var mutatedex = 0
var mutateswap = 0
var newplant = 0
var tomatocountred = 0
var tomatocountcherry = 0
var tomatocountpurple = 0
var tomatocountblack = 0
var tomatocountapple = 0
var tomatoseeds = 1
var money = 15
var deltamoney = 0
var tomatosold = 0
var tomatogame = 0
var gameprogress = 0
var justsold = -1
var lastsold = -1
var secondsold = -1
var thirdsold = -1
var modifierblack = randi_range(-1, 1)
var modifierpurple = randi_range(-2, 2)
var modifierapple = randi_range(-2, 2)
var modifiercherry = randi_range(-1, 1)
var tutorial = 3
var tutprogress = 0
var buyer = 0
var buyertut = 0
var enterwords = 0
var exitwords = 1
var combodex = 0
var rich = 0
var ending = 0
var wait = 0
var time = 0
var intro = 0

func _ready() -> void:
	$Labels/Money.text = "$%s" % money
	update_seed()
	update_display()
	$Service/Buyer.play("default")
	$Service/Buyalogue.text =  '"Your tomatoes were the best before it happened. I hope they’re just as good as always."'

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("change_scene") and tomatogame == 0 and mutateswap == 0:
		if tutprogress not in [1,3,5,7] and campos != 3:
			tutprogress += 1
			$Camera2D/TutorialBack/Tutorial/Grow.show()
			$Camera2D/TutorialBack/Tutorial/Spin.show()
			tut_update()
		if campos == 1:
			campos = 0
			$Camera2D.position.y = 540
			$Camera2D/look.play()
		elif campos == 0:
			campos = 1
			$Camera2D.position.y = -540
			$Camera2D/look.play()
	if Input.is_action_just_pressed("grow") and mutateswap == 0:
		if clickable == 1:
			if planted == 0 and tomatoseeds > 0:
				planted = 1
				$Garden/ClayPot/Growing.show()
				$Garden/plant.play()
				tomatoseeds -= 1
				update_seed()
				if $Garden/Dial.dialed > 1:
					var growtime = (1 -$Garden/Dial.dialed / 15.00) * 12
					var mutatechance = ($Garden/Dial.dialed / 19.50) * 100
					await get_tree().create_timer(growtime).timeout
					var mutate = randi_range(1, 100)
					if mutate <= mutatechance:
						newplant = (mutation + randi_range(1,4)) % 5
						print(mutation," | ",newplant)
					else:
						newplant = mutation
					print(mutate," | ",mutatechance)
				else:
					await get_tree().create_timer(12.0).timeout
				$Garden/ready.play()
				harvestable = 1
				if newplant == 0:
					$Garden/ClayPot/TomatoBase.show()
				elif newplant == 1:
					$Garden/ClayPot/TomatoBlack.show()
				elif newplant == 2:
					$Garden/ClayPot/TomatoPurple.show()
				elif newplant == 3:
					$Garden/ClayPot/TomatoApple.show()
				elif newplant == 4:
					$Garden/ClayPot/TomatoCherry.show()
				else:
					print("fuck")
				$Garden/ClayPot/Growing.hide()
				if (newplant == 1 and mutatedex not in [1,3,5,7,9,11,13,15]) or (newplant == 2 and mutatedex not in [2,3,6,7,10,11,14,15]) or (newplant == 3 and mutatedex not in [4,5,6,7,12,13,14,15]) or (newplant == 4 and mutatedex not in [8,9,10,11,12,13,14,15]):
					if tutprogress not in [2,3,6,7]:
						tutprogress += 2
						$Camera2D/TutorialBack/Tutorial/Swap.show()
						tut_update()
					mutation = newplant
					$"Labels/New Mutate".show()
					if mutation == 1:
						$"Garden/ClayPot/Strain Display".play("black")
						$"Labels/New Mutate".text = "mutation discovered: black"
					elif mutation == 2:
						$"Garden/ClayPot/Strain Display".play("purple")
						$"Labels/New Mutate".text = "mutation discovered: purple"
					elif mutation == 3:
						$"Garden/ClayPot/Strain Display".play("apple")
						$"Labels/New Mutate".text = "mutation discovered: yellow"
					else:
						$"Garden/ClayPot/Strain Display".play("cherry")
						$"Labels/New Mutate".text = "mutation discovered: cherry"
					await get_tree().create_timer(2.0).timeout
					$"Labels/New Mutate".hide()
					if newplant == 3:
						mutatedex += 4
					elif newplant == 4:
						mutatedex += 8
					else:
						mutatedex += newplant
				elif mutation != newplant:
					$Labels/Mutateswap.show()
					mutateswap = 1
					$Camera2D.position.y = 540
			elif harvestable == 1 and mutateswap == 0:
				harvestable = 0
				$Camera2D.position.y = 2500
				tomatogame = 1
				gameprogress = 0
				$"Minigame/Target 1".position.x += randi_range(1, 1880)
				$"Minigame/Target 2".position.x += randi_range(1, 1880)
				$"Minigame/Target 3".position.x += randi_range(1, 1880)
				$"Minigame/Target 1/Target 1/CollisionShape2D".set_deferred("disabled", false)
				$"Minigame/Target 2/Target 2/CollisionShape2D".set_deferred("disabled", false)
				$"Minigame/Target 3/Target 3/CollisionShape2D".set_deferred("disabled", false)
				$"Minigame/Target 1".show()
				$"Minigame/Target 2".show()
				$"Minigame/Target 3".show()
				if newplant == 0:
					$Garden/ClayPot/TomatoBase.hide()
					$"Minigame/Target 1".play("default")
					$"Minigame/Target 2".play("default")
					$"Minigame/Target 3".play("default")
					tomatocountred += 1
				elif newplant == 1:
					$Garden/ClayPot/TomatoBlack.hide()
					$"Minigame/Target 1".play("black")
					$"Minigame/Target 2".play("black")
					$"Minigame/Target 3".play("black")
					tomatocountblack += 1
				elif newplant == 2:
					$Garden/ClayPot/TomatoPurple.hide()
					$"Minigame/Target 1".play("purple")
					$"Minigame/Target 2".play("purple")
					$"Minigame/Target 3".play("purple")
					tomatocountpurple += 1
				elif newplant == 3:
					$Garden/ClayPot/TomatoApple.hide()
					$"Minigame/Target 1".play("apple")
					$"Minigame/Target 2".play("apple")
					$"Minigame/Target 3".play("apple")
					tomatocountapple += 1
				elif newplant == 4:
					$Garden/ClayPot/TomatoCherry.hide()
					$"Minigame/Target 1".play("cherry")
					$"Minigame/Target 2".play("cherry")
					$"Minigame/Target 3".play("cherry")
					tomatocountcherry += 1
				planted = 0
				update_display()
			elif planted == 1:
				print("Something else is growing.")
			elif tomatoseeds == 0:
				print("Buy more seeds")
		if buyable == 1:
			if money >= 10:
				money -= 10
				deltamoney = -10
				tomatoseeds += 1
				update_seed()
				$Service/buy.play()
			else:
				print("No money :(")
		if sellable == 1:
			var success = 0
			if tomatosold == 0 and tomatocountred > 0:
				justsold = 0
				tomatocountred -= 1
				success = 1
			elif tomatosold == 1 and tomatocountblack > 0:
				justsold = 1
				tomatocountblack -= 1
				success = 1
			elif tomatosold == 2 and tomatocountpurple > 0:
				justsold = 2
				tomatocountpurple -= 1
				success = 1
			elif tomatosold == 3 and tomatocountapple > 0:
				justsold = 3
				tomatocountapple -= 1
				success = 1
			elif tomatosold == 4 and tomatocountcherry > 0:
				justsold = 4
				tomatocountcherry -= 1
				success = 1
			else:
				print("You don't have any of that type of tomato remaining!")
			if success == 1:
				update_display()
				$Service/sell.play()
				var mad = 0
				var happy = 0
				if thirdsold != -1:
					if justsold == lastsold and lastsold == secondsold and secondsold == thirdsold:
						mad = 5
						if combodex not in [2,3,6,7,10,11,14,15]:
							combodex += 2
							$Camera2D/TutorialBack/Notebook.show()
							$"Camera2D/TutorialBack/Notebook/4Fail".show()
							note_update()
					elif justsold == lastsold and lastsold == secondsold:
						happy = 10
						if combodex not in [1,3,5,7,9,11,13,15]:
							combodex += 1
							$Camera2D/TutorialBack/Notebook.show()
							$"Camera2D/TutorialBack/Notebook/3Win".show()
							note_update()
					elif justsold != lastsold and justsold != secondsold and justsold != thirdsold and lastsold != secondsold and lastsold != thirdsold and secondsold != thirdsold:
						happy = 5
						if combodex not in [8,9,10,11,12,13,14,15]:
							combodex += 8
							$Camera2D/TutorialBack/Notebook.show()
							$Camera2D/TutorialBack/Notebook/DiffOk.show()
							note_update()
					elif justsold != lastsold and lastsold != secondsold:
						mad = 5
						if combodex not in [4,5,6,7,12,13,14,15]:
							combodex += 4
							$Camera2D/TutorialBack/Notebook.show()
							$Camera2D/TutorialBack/Notebook/DiffBad.show()
							note_update()
				if justsold != mutation:
					mad += 5
				if justsold == 0:
					deltamoney = 20 + happy - mad
					$Service/BuyTomato/LastSold/TLast.play("default")
				elif justsold == 1:
					deltamoney = 20 + happy - mad + modifierblack*5
					$Service/BuyTomato/LastSold/TLast.play("black")
				elif justsold == 2:
					deltamoney = 20 + happy - mad + modifierpurple*5
					$Service/BuyTomato/LastSold/TLast.play("purple")
				elif justsold == 3:
					deltamoney = 20 + happy - mad + modifierapple*5
					$Service/BuyTomato/LastSold/TLast.play("apple")
				elif justsold == 4:
					deltamoney = 20 + happy - mad + modifiercherry*5
					$Service/BuyTomato/LastSold/TLast.play("cherry")
				money += deltamoney
				if money >= 500 and rich == 0:
					rich = 1
					$Camera2D/TutorialBack/Tutorial/Win.show()
					tut_update()
				thirdsold = secondsold
				secondsold = lastsold
				lastsold = justsold
				if secondsold == 0:
					$Service/BuyTomato/LastSold/T2nd.play("default")
				elif secondsold == 1:
					$Service/BuyTomato/LastSold/T2nd.play("black")
				elif secondsold == 2:
					$Service/BuyTomato/LastSold/T2nd.play("purple")
				elif secondsold == 3:
					$Service/BuyTomato/LastSold/T2nd.play("apple")
				elif secondsold == 4:
					$Service/BuyTomato/LastSold/T2nd.play("cherry")
				if thirdsold == 0:
					$Service/BuyTomato/LastSold/T3rd.play("default")
				elif thirdsold == 1:
					$Service/BuyTomato/LastSold/T3rd.play("black")
				elif thirdsold == 2:
					$Service/BuyTomato/LastSold/T3rd.play("purple")
				elif thirdsold == 3:
					$Service/BuyTomato/LastSold/T3rd.play("apple")
				elif thirdsold == 4:
					$Service/BuyTomato/LastSold/T3rd.play("cherry")
				if buyer == 0:
					$Service/Buyer.play("exit")
					if exitwords == 1:
						if happy > 0:
							$Service/Buyalogue.text = '"Perfect! Thank you!"'
						elif mad > 0:
							$Service/Buyalogue.text = '"That- that’s great, love. You tried your best."'
						else:
							$Service/Buyalogue.text = '"Thanks!"'
					elif exitwords == 2:
						if happy > 0:
							$Service/Buyalogue.text = '"Beautiful, love!"'
						elif mad > 0:
							$Service/Buyalogue.text = '"Well, practice makes perfect."'
						else:
							$Service/Buyalogue.text = '"Have a good day."'
				elif buyer == 1:
					$Service/Buyer.play("dd_exit")
					if exitwords == 1:
						if happy > 0:
							$Service/Buyalogue.text = '"Wonderful!” “THANK YOU!"'
						elif mad > 0:
							$Service/Buyalogue.text = '"GROSS-” “They’re great, thank you so much."'
						else:
							$Service/Buyalogue.text = '"What do we say?” “THANKS!"'
					elif exitwords == 2:
						if happy > 0:
							$Service/Buyalogue.text = '"That’s amazing, they’re perfect!” “OOOOO!"'
						elif mad > 0:
							$Service/Buyalogue.text = '"I hope these work, honey."'
						else:
							$Service/Buyalogue.text = '"Great, these’ll work."'
				elif buyer == 2:
					$Service/Buyer.play("maw_exit")
					if exitwords == 1:
						if happy > 0:
							$Service/Buyalogue.text = '"Did the bomb make these better?"'
						elif mad > 0:
							$Service/Buyalogue.text = '"I guess not."'
						else:
							$Service/Buyalogue.text = '"How I’ve missed these..."'
					elif exitwords == 2:
						if happy > 0:
							$Service/Buyalogue.text = '"These are glorious. You’ll have to tell me your secret."'
						elif mad > 0:
							$Service/Buyalogue.text = '"Suppose they speak for themselves."'
						else:
							$Service/Buyalogue.text = '"I’m very grateful. See you later."'
				elif buyer == 3:
					$Service/Buyer.play("teen_exit")
					if exitwords == 1:
						if happy > 0:
							$Service/Buyalogue.text = '"Maybe I won’t have to hunt!"'
						elif mad > 0:
							$Service/Buyalogue.text = '"Would a raccoon even like this?"'
						else:
							$Service/Buyalogue.text = '"Alright maw, I’m coming."'
					elif exitwords == 2:
						if happy > 0:
							$Service/Buyalogue.text = '"Perf’."'
						elif mad > 0:
							$Service/Buyalogue.text = '"Gardening can’t be that hard."'
						else:
							$Service/Buyalogue.text = '"See you."'
				elif buyer == 4:
					$Service/Buyer.play("om_exit")
					if exitwords == 1:
						if happy > 0:
							$Service/Buyalogue.text = '"Oh, that’s just grand!"'
						elif mad > 0:
							$Service/Buyalogue.text = '"I suppose no refunds after I’ve touched it?"'
						else:
							$Service/Buyalogue.text = '"This will suffice, I suppose."'
					elif exitwords == 2:
						if happy > 0:
							$Service/Buyalogue.text = '"Could imagine those in a fancy store!"'
						elif mad > 0:
							$Service/Buyalogue.text = '"Answered my own question then."'
						else:
							$Service/Buyalogue.text = '"Typical tomato. Passible, but hardly."'
				elif buyer == 5:
					$Service/Buyer.play("couple_exit")
					if exitwords == 1:
						if happy > 0:
							$Service/Buyalogue.text = '"This’ll taste amazing stewed!"'
						elif mad > 0:
							$Service/Buyalogue.text = '"At least we know nothing’ll eat this?"'
						else:
							$Service/Buyalogue.text = '"Thanks so much."'
					elif exitwords == 2:
						if happy > 0:
							$Service/Buyalogue.text = '"We’ll have to come back sometime!"'
						elif mad > 0:
							$Service/Buyalogue.text = '"Well, everything has its ups and downs."'
						else:
							$Service/Buyalogue.text = '"It’s fine, see? We’re fine."'
				await get_tree().create_timer(1.2).timeout
				if buyertut < 5:
					buyer += 1
					buyertut += 1
				else:
					buyer += randi_range(1,5)
					buyer %= 6
					enterwords = randi_range(1,2)
				exitwords = randi_range(1,2)
				if buyer == 0:
					$Service/Buyer.play("enter")
					$Service/Buyer.position.y = -40
					if enterwords == 1:
						$Service/Buyalogue.text = '"Looking to make some sauce tonight."'
					elif enterwords == 2:
						$Service/Buyalogue.text = '"Your freshest stock, if you please!"'
				elif buyer == 1:
					if enterwords == 1:
						$Service/Buyalogue.text = '"What do you want to make, honey?" "PIZZAA!"'
					elif enterwords == 2:
						$Service/Buyalogue.text = '"I’m looking to share a taste of home with her."'
					elif enterwords == 0:
						$Service/Buyalogue.text = '"We’re new here, and we’ve always loved tomatoes. Hoping to find a familiar taste."'
					$Service/Buyer.play("dd_enter")
					$Service/Buyer.position.y = 7
				elif buyer == 2:
					if enterwords == 1:
						$Service/Buyalogue.text = '"Hello. Looking for some tomatoes."'
					elif enterwords == 2:
						$Service/Buyalogue.text = '"Do you have any tomatoes?"'
					elif enterwords == 0:
						$Service/Buyalogue.text = '"You’re looking awfully well considering... everything. Hope your plants are doing the same."'
					$Service/Buyer.play("maw_enter")
					$Service/Buyer.position.y = -35
				elif buyer == 3:
					if enterwords == 1:
						$Service/Buyalogue.text = '"Hi."'
					elif enterwords == 2:
						$Service/Buyalogue.text = '"Making pasta again."'
					elif enterwords == 0:
						$Service/Buyalogue.text = '"Lookin’ for some good mammal bait, and I’ve heard you’re the one for that."'
					$Service/Buyer.play("teen_enter")
					$Service/Buyer.position.y = -36
				elif buyer == 4:
					if enterwords == 1:
						$Service/Buyalogue.text ='"Working hard or hardly working?"'
					elif enterwords == 2:
						$Service/Buyalogue.text = '"Do you have any extra-fresh ones?"'
					elif enterwords == 0:
						$Service/Buyalogue.text = '"Hello there? Are those tomatoes restaurant-quality?"'
					$Service/Buyer.play("om_enter")
					$Service/Buyer.position.y = -36
				elif buyer == 5:
					if enterwords == 1:
						$Service/Buyalogue.text = '"Something got into our food stores!"'
					elif enterwords == 2:
						$Service/Buyalogue.text = '"Looking to make gazpacho tonight."'
					elif enterwords == 0:
						$Service/Buyalogue.text = '"Babe, it’ll be okay. I see tomatoes up ahead!"'
					$Service/Buyer.play("couple_enter")
					$Service/Buyer.position.y = -36
	if Input.is_action_just_pressed("plant_accept") and mutateswap == 1:
		mutateswap = 0
		mutation = newplant
		if mutation == 0:
			$"Garden/ClayPot/Strain Display".play("default")
		elif mutation == 1:
			$"Garden/ClayPot/Strain Display".play("black")
		elif mutation == 2:
			$"Garden/ClayPot/Strain Display".play("purple")
		elif mutation == 3:
			$"Garden/ClayPot/Strain Display".play("apple")
		else:
			$"Garden/ClayPot/Strain Display".play("cherry")
		$Labels/Mutateswap.hide()
	if Input.is_action_just_pressed("plant_deny") and mutateswap == 1:
		mutateswap = 0
		$Labels/Mutateswap.hide()
	if Input.is_action_just_pressed("tomato_up"):
		tomatosold += 1
		tomatosold %= 5
		if tomatosold == 1: 
			if mutatedex not in [1,3,5,7,9,11,13,15]:
				tomatosold += 1
			else:
				$"Service/Tomato display".play("black")
		if tomatosold == 2: 
			if mutatedex not in [2,6,10,14,3,7,11,15]:
				tomatosold += 1
			else:
				$"Service/Tomato display".play("purple")
		if tomatosold == 3: 
			if mutatedex not in [4,12,6,14,5,13,7,15]:
				tomatosold += 1
			else:
				$"Service/Tomato display".play("apple")
		if tomatosold == 4:
			if mutatedex not in [8,12,10,14,15,13,11,9]:
				tomatosold = 0
			else:
				$"Service/Tomato display".play("cherry")
		if tomatosold == 0:
			$"Service/Tomato display".play("default")
		update_display()
	if Input.is_action_just_pressed("tomato_down"):
		tomatosold -= 1
		tomatosold = posmod(tomatosold, 5)
		if tomatosold == 4: 
			if mutatedex not in [8,12,10,14,15,13,11,9]:
				tomatosold -= 1
			else:
				$"Service/Tomato display".play("cherry")
		if tomatosold == 3:
			if mutatedex not in [4,12,6,14,5,13,7,15]:
				tomatosold -= 1
			else:
				$"Service/Tomato display".play("apple")
		if tomatosold == 2:
			if mutatedex not in [2,6,10,14,3,7,11,15]:
				tomatosold -= 1
			else:
				$"Service/Tomato display".play("purple")
		if tomatosold == 1:
			if mutatedex not in [1,3,5,7,9,11,13,15]:
				tomatosold = 0
			else:
				$"Service/Tomato display".play("black")
		if tomatosold == 0:
			$"Service/Tomato display".play("default")
		update_display()
	if Input.is_action_just_pressed("toggle_tutorial"):
		if tutorial == 1:
			$Camera2D/TutorialBack.hide()
			tutorial = 0
			$Camera2D/tut_toggle.play()
		elif tutorial == 0:
			tutorial = 1
			$Camera2D/TutorialBack.show()
			$Camera2D/tut_toggle.play()
	if deltamoney != 0:
		if deltamoney > 0:
			$Deltamoney/Deltamoney.text = "[color=green]+ $%s[/color]" % deltamoney
		else:
			$Deltamoney/Deltamoney.text = "[color=crimson]- $%s[/color]" % abs(deltamoney)
		deltamoney = 0
		$Deltamoney.global_position = get_global_mouse_position()
		$Deltamoney.show()
		$Labels/Money.text = "$%s" % money
		await get_tree().create_timer(0.7).timeout 
		$Deltamoney.hide()
	if Input.is_action_just_pressed("win"):
		if money >= 500 and campos != 3:
			campos = 3
			tutorial = 3
			$Camera2D.position.y = -4500
			$Camera2D/TutorialBack.hide()
			await get_tree().create_timer(1.0).timeout
			$Victory/Nearloss.hide()
			await get_tree().create_timer(1.5).timeout
			$Victory/Win.show()
			$End.play()
	if wait == 0 and campos != 3:
		wait = 1
		time += 1
		if time == 4000:
			$"Service/Bunkhouse-interior-4r-ranch-6c6Ac1-1024".hide()
			$"Garden/Bunkhouse-interior-4r-ranch-6c6Ac1-1025".hide()
			await get_tree().create_timer(0.1).timeout
			wait = 0
		elif time == 6000:
			$Service/MainHouseStage2.hide()
			$Garden/MainHouseStage2.hide()
			await get_tree().create_timer(0.1).timeout
			$Garden/happy.stop()
			$Garden/tense.play()
			wait = 0
		elif time == 7500:
			$Service/MainHouseStage3.hide()
			$Garden/MainHouseStage3.hide()
			await get_tree().create_timer(0.1).timeout
			wait = 0
		elif time == 8500:
			$Service/MainHouseStage4.hide()
			$Garden/MainHouseStage4.hide()
			await get_tree().create_timer(0.1).timeout
			wait = 0
		elif time >= 9000:
			campos = 3
			tutorial = 3
			$Camera2D/TutorialBack.hide()
			$Camera2D.position.y = 4500
			$End.play()
			await get_tree().create_timer(1.5).timeout
			$Loss/Loss.show()
			
		else:
			await get_tree().create_timer(0.1).timeout
			wait = 0
	if Input.is_action_just_pressed("introskip") and intro < 4:
		intro += 1
		if intro == 1:
			$Intro/Farm.hide()
		elif intro == 2:
			$Intro/Reinforced.hide()
		elif intro == 3:
			$Intro/Ruined.hide()
		elif intro == 4:
			campos = 1
			tutorial = 1
			$Camera2D/TutorialBack.show()
			$Camera2D.position.y = -540

func _on_pot_1_area_mouse_entered() -> void:
	clickable = 1

func _on_pot_1_area_mouse_exited() -> void:
	clickable = 0

func _on_buy_tomato_mouse_entered() -> void:
	buyable = 1

func _on_buy_tomato_mouse_exited() -> void:
	buyable = 0

func _on_sell_tomato_mouse_entered() -> void:
	sellable = 1

func _on_sell_tomato_mouse_exited() -> void:
	sellable = 0


func _on_target_1_area_entered(area: Area2D) -> void:
	$"Minigame/Target 1".position.x = -950
	gameprogress += 1
	$"Minigame/Target 1".hide()
	$"Minigame/Target 1/Target 1/CollisionShape2D".set_deferred("disabled", true)
	if gameprogress == 3:
		game_end()


func _on_target_2_area_entered(area: Area2D) -> void:
	$"Minigame/Target 2".position.x = -950
	gameprogress += 1
	$"Minigame/Target 2".hide()
	$"Minigame/Target 2/Target 2/CollisionShape2D".set_deferred("disabled", true)
	if gameprogress == 3:
		game_end()


func _on_target_3_area_entered(area: Area2D) -> void:
	$"Minigame/Target 3".position.x = -950
	gameprogress += 1
	$"Minigame/Target 3".hide()
	$"Minigame/Target 3/Target 3/CollisionShape2D".set_deferred("disabled", true)
	if gameprogress == 3:
		game_end()

func update_display():
	if tomatosold == 0:
		$"Labels/Tomato#".text = "%s :red tomatoes left" % tomatocountred
	elif tomatosold == 1:
		$"Labels/Tomato#".text = "%s :black tomatoes left" % tomatocountblack
	elif tomatosold == 2:
		$"Labels/Tomato#".text = "%s :purple tomatoes left" % tomatocountpurple
	elif tomatosold == 3:
		$"Labels/Tomato#".text = "%s :yellow tomatoes left" % tomatocountapple
	elif tomatosold == 4:
		$"Labels/Tomato#".text = "%s :cherry tomatoes left" % tomatocountcherry

func update_seed():
	$"Labels/Seed#".text = "x%s" % tomatoseeds

func tut_update():
	$Camera2D/UpdateBack.show()
	$Garden/tutorial.play()
	await get_tree().create_timer(2.0).timeout
	$Camera2D/UpdateBack.hide()

func note_update():
	$Camera2D/UpdateNote.show()
	$Garden/tutorial.play()
	await get_tree().create_timer(2.0).timeout
	$Camera2D/UpdateNote.hide()

func game_end():
	tomatogame = 0
	$Camera2D.position.y = 540
	if tutprogress not in [4,5,6,7]:
		tutprogress += 4
		$Camera2D/TutorialBack/Tutorial/Sell.show()
		tut_update()
