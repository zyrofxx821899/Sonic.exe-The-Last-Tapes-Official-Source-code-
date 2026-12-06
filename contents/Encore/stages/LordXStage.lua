function onCreate()
	-- background shit
	makeLuaSprite('sky', 'Stages/LordXStage/sky', -900, -600);
	setLuaSpriteScrollFactor('sky', 0.9, 0.9);
	scaleObject('sky', 1.1, 0.9);

	makeLuaSprite('hills1', 'Stages/LordXStage/hills1', -800, 100);
	setLuaSpriteScrollFactor('hills1', 0.9, 0.9);
	scaleObject('hills1', 0.9, 0.8);

	makeLuaSprite('floor', 'Stages/LordXStage/floor', -900, -300);
	setLuaSpriteScrollFactor('floor', 0.9, 0.9);
	scaleObject('floor', 1.1, 1.1);

	makeAnimatedLuaSprite('WeirdAssFlower_Assets', 'Stages/LordXStage/WeirdAssFlower_Assets', -160, 550);
      setLuaSpriteScrollFactor('WeirdAssFlower_Assets', 0.9, 0.9);
	scaleObject('WeirdAssFlower_Assets', 0.8, 0.8);

	makeLuaSprite('smallflower', 'Stages/LordXStage/smallflower', -360, -150);
	setLuaSpriteScrollFactor('smallflower', 0.9, 0.9);
	scaleObject('smallflower', 0.8, 0.8);

	makeAnimatedLuaSprite('NotKnuckles_Assets', 'Stages/LordXStage/NotKnuckles_Assets', 400, 450);
      setLuaSpriteScrollFactor('NotKnuckles_Assets', 0.9, 0.9);
	scaleObject('NotKnuckles_Assets', 0.5, 0.5);

	makeLuaSprite('smallflower2', 'Stages/LordXStage/smallflower2', -560, -50);
	setLuaSpriteScrollFactor('smallflower2', 0.9, 0.9);
	scaleObject('smallflower2', 0.8, 0.8);

	makeLuaSprite('tree', 'Stages/LordXStage/tree', -790, 60);
	setLuaSpriteScrollFactor('tree', 0.9, 0.9);
	scaleObject('tree', 0.7, 0.7);

	makeLuaSprite('T2', 'T2', -500, -300) -- ignore this.
	setLuaSpriteScrollFactor('T2', 1, 1)

	makeAnimatedLuaSprite('static', 'Stages/LordXStage//static', 0, 0);
	addAnimationByPrefix('static', 'bzzzz', 'static play', 24, true);
	objectPlayAnimation('static', 'bzzzz', true);
	setObjectCamera('static', 'other');
	doTweenAlpha('fadeb', 'static', 0.05, 0.1, 'linear')
	addLuaSprite('static', false);
	scaleObject('static', 10, 10);


	addLuaSprite('sky', false);
	addLuaSprite('hills1', false);
	addLuaSprite('floor', false);
    addLuaSprite('WeirdAssFlower_Assets', false);
    addAnimationByPrefix('WeirdAssFlower_Assets', 'idle', 'flower', 33, true);
	setProperty('WeirdAssFlower_Assets.visible', true);
	addLuaSprite('smallflower', false);
    addLuaSprite('NotKnuckles_Assets', false);
    addAnimationByPrefix('NotKnuckles_Assets', 'idle', 'Notknuckles', 33, true);
	setProperty('NotKnuckles_Assets.visible', true);
	addLuaSprite('smallflower2', false);
	addLuaSprite('tree', false);

	close(true);
end


--function onStepHit()  // ignore this lol
 
	--if curStep == 894 then
	--	addLuaSprite('T2', false)
	--	removeLuaSprite('smallflower2', false)
	--	removeLuaSprite('tree', false)
	--	removeLuaSprite('sky', false)
	--	removeLuaSprite('hills1', false)
	--	removeLuaSprite('floor', false)
	--	removeLuaSprite('smallflower', false)
	--	removeLuaSprite('NotKnuckles_Assets', false)
	--	removeLuaSprite('WeirdAssFlower_Assets', false)
	--end


	--if curStep == 1472 then
	--	removeLuaSprite('T2', false)
	--	addLuaSprite('smallflower2', false)
	--	addLuaSprite('tree', false)
	--	addLuaSprite('sky', false)
	--	addLuaSprite('hills1', false)
	--	addLuaSprite('floor', false)
	--	addLuaSprite('smallflower', false)
	--	addLuaSprite('NotKnuckles_Assets', false)
	--	addLuaSprite('WeirdAssFlower_Assets', false)
--	end
--end