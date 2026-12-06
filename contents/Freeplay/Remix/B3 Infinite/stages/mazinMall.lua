function onCreate()
	-- background shit

	makeLuaSprite('mazinMallBG', 'mazinMallBG', -300, 0);
	setScrollFactor('mazinMallBG', 0.9, 0.9);

	makeLuaSprite('mazinMallFG', 'mazinMallFG', -300, 0);
	setScrollFactor('mazinMallFG', 0.9, 0.9);

	-- sprites that only load if Low Quality is turned off
	if not lowQuality then
	end

	addLuaSprite('mazinMallBG', false);
	addLuaSprite('mazinMallFG', true);

	close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end