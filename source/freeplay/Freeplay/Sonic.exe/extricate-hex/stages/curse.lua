function onCreate()
	-- background shit
	makeLuaSprite('bg', 'exe/curse/background', -800, -750);
	scaleObject('bg', 1.5, 1.5);

	makeLuaSprite('treesfarback', 'exe/curse/treesfarback', -800, -350);
	scaleObject('treesfarback', 1.5, 1.5);

	makeLuaSprite('trees', 'exe/curse/treesback', -800, -350);
	scaleObject('trees', 1.5, 1.5);

    makeAnimatedLuaSprite('static', 'exe/curse/staticCurse', -750, -300);
	addAnimationByPrefix('static', 'idle', 'menuSTATICNEW instance 1', 24, true);
	scaleObject('static', 2, 2);
	
	makeLuaSprite('floor', 'exe/curse/floor', -800, 650);
	setLuaSpriteScrollFactor('floor', 1, 1);
	scaleObject('floor', 1.5, 1.5);

    makeAnimatedLuaSprite('fountain', 'exe/curse/goofyahfountain', 150, 0);
	addAnimationByPrefix('fountain', 'idle', 'fountainlol', 14, true);
	scaleObject('fountain', 1.5, 1.5);

	addLuaSprite('bg', false);
	addLuaSprite('treesfarback', false);
	addLuaSprite('trees', false);
	addLuaSprite('fountain', false);
	addLuaSprite('floor', false);
	
function onUpdate(elapsed)
	if curStep == 256 then
	
		addLuaSprite('static', false);
	
function onUpdate(elapsed)
	if curStep == 512 then
	
		removeLuaSprite('static');
		
	function onUpdate(elapsed)
	if curStep == 768 then
	
    makeAnimatedLuaSprite('static', 'exe/curse/staticCurse', -750, -300);
	addAnimationByPrefix('static', 'idle', 'menuSTATICNEW instance 1', 24, true);
	scaleObject('static', 2, 2);	

		addLuaSprite('static', false);
		
	function onUpdate(elapsed)
	if curStep == 991 then
	
			removeLuaSprite('static');
	
end
end
end
end
end
end
end
end
end