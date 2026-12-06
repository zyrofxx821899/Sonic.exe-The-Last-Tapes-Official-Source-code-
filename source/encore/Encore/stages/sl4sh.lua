function onCreate() -- Stage by denumu07

	precacheImage('Stages/MarbleZone/slash_warning_sheet');
	precacheSound('slashmiss');
	precacheSound('slashslash');
	precacheSound('slashwarning');
	addCharacterToList('Void-bf', 'boyfriend')
	addCharacterToList('FrontViewSl4sh', 'boyfriend')

	makeLuaSprite('bg', 'Stages/MarbleZone/marbleBG', -823, -431) -- Background
	setScrollFactor('bg', 0.7, 0.7)
	setProperty('bg.antialiasing', false) 
	scaleObject('bg', 3, 3)
	addLuaSprite('bg', false)

	makeLuaSprite('floor', 'Stages/MarbleZone/marbleFloor', -629, 599) -- floor
	setScrollFactor('floor', 1, 1)
	setProperty('floor.antialiasing', false)
	scaleObject('floor', 4, 4)
	addLuaSprite('floor', false)

	makeLuaSprite('cave', 'Stages/MarbleZone/marblecave', -400, -400)
	setScrollFactor('cave', 0.8, 0.8)
	scaleObject('cave', 5, 5)
	setProperty('cave.antialiasing', false)
	--addLuaSprite('cave', false)
end

function onStepHit()

	if curStep == 256 then
		removeLuaSprite('bg', false)
		removeLuaSprite('floor', false)
		addLuaSprite('cave', false)
		triggerEvent('middlescroll', '1', '')
		triggerEvent('Change Character', 'BF', 'Void-bf')
		triggerEvent('Change Character', '1', 'FrontViewSl4sh')
	end

	if curStep == 380 or curStep == 1149 or curStep == 1237 or curStep == 1653 or curStep == 2041 or curStep == 2430 or curStep == 2629 or curStep == 2718 or curStep == 3228 then
		triggerEvent('Play Animation', 'attack', 'Dad')
	end
end

