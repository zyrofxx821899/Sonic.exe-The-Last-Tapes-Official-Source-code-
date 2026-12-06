function onCreate()
	-- background shit
	makeLuaSprite('Sunshine', 'Sunshine', -600, -300);
	setScrollFactor('Sunshine', 0.9, 0.9);

	makeLuaSprite('Sunshine2', 'blackscreen2', -600, -300);
	setScrollFactor('Sunshine2', 1, 1);

 -- addLuaSprite('Sunshine2', false)
	addLuaSprite('Sunshine', false);
end


function onStepHit()

	if curStep == 1008 then
		removeLuaSprite('Sunshine', true)
		addLuaSprite('Sunshine2', false)
	end
end