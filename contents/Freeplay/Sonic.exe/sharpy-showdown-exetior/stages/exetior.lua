function onCreate()
	-- background shit
	
	makeLuaSprite('exetiorbg', 'exetiorbg', 0, 0);
	setScrollFactor('exetiorbg', 1, 1);
	scaleObject('exetiorbg', 1.25, 1.25);

	addLuaSprite('exetiorbg', false);
	
	close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end