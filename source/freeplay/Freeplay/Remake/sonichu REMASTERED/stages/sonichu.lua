function onCreate()
	-- background shit

	makeLuaSprite('sky', 'bg/sky', -1400, -800);
        scaleObject('sky', 1.4, 1.4);

        makeLuaSprite('montains', 'bg/montains', -1000, 0);
        scaleObject('montains', 1.4, 1.4);

	makeLuaSprite('grass', 'bg/floor', -1400, 500);
        scaleObject('grass', 1.6, 1.6);

        makeLuaSprite('arbustos', 'bg/arbutos', -1600, 300);
        scaleObject('arbustos', 1.6, 1.6);


	addLuaSprite('sky', false);
	addLuaSprite('montains', false);
	addLuaSprite('grass', false);
	addLuaSprite('arbustos', false);

	
	close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage
end