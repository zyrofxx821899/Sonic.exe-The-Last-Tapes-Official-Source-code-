function onCreate()
	makeLuaSprite('black', 'black', -150, 0);
	setScrollFactor('black', 1.0, 1.0);
	scaleObject('black', 1.2, 1.0)
	setLuaSpriteScrollFactor('black', 0, 0);
	addLuaSprite('black', false);
end
function onStepHit()
	if curStep == 64 then
	makeLuaSprite('Clouds', 'Clouds', -600, -500);
	scaleObject('Clouds', 1.3, 1.3)
	setScrollFactor('Clouds', 0.8, 0.8);
	addLuaSprite('Clouds', true);

	makeLuaSprite('Sky', 'Sky', -600, -500);
	scaleObject('Sky', 1.3, 1.3)
	setScrollFactor('Sky', 1.0, 1.0);
	addLuaSprite('Sky', false);
	addLuaSprite('Sky', false); -- false = add behind characters, true = add over characters

	makeLuaSprite('Moutnes', 'Moutnes', -600, -250);
	scaleObject('Moutnes', 1.3, 1.3)
	setScrollFactor('Moutnes', 0.7, 0.7);
	addLuaSprite('Moutnes', false);

	makeLuaSprite('SPIKE', 'SPIKE', -600, 350);
	scaleObject('SPIKE', 1.3, 1.3)
	setScrollFactor('SPIKE', 0.8, 0.8);
	addLuaSprite('SPIKE', false);

	makeLuaSprite('Grass', 'Grass', -600, 500);
    scaleObject('Grass', 1.3, 1.3)
    setScrollFactor('Grass', 1.0, 1.0);
    addLuaSprite('Grass', false);
	addLuaSprite('Grass', false); -- false = add behind characters, true = add over characters
    end
	if curStep == 1664 then
		makeLuaSprite('Clouds', 'Clouds', -600, -500);
		scaleObject('Clouds', 1.3, 1.3)
		setScrollFactor('Clouds', 0.8, 0.8);
		addLuaSprite('Clouds', true);
	
		makeAnimatedLuaSprite('cieloburn', 'cieloburn', -600, -500);
		addAnimationByPrefix('cieloburn', 'cieloburn', 'cieloburn', 44, true)
		objectPlayAnimation('cieloburn', 'cieloburn', false)
		scaleObject('cieloburn', 2.7, 2.7);
		addLuaSprite('cieloburn', false)
		addLuaSprite('cieloburn', false); -- false = add behind characters, true = add over characters
	
		makeLuaSprite('Moutnes', 'Moutnes', -600, -250);
		scaleObject('Moutnes', 1.3, 1.3)
		setScrollFactor('Moutnes', 0.7, 0.7);
		addLuaSprite('Moutnes', false);
	
		makeLuaSprite('SPIKE', 'SPIKE', -600, 350);
		scaleObject('SPIKE', 1.3, 1.3)
		setScrollFactor('SPIKE', 0.8, 0.8);
		addLuaSprite('SPIKE', false);
	
		makeLuaSprite('Grass', 'Grass', -600, 500);
		scaleObject('Grass', 1.3, 1.3)
		setScrollFactor('Grass', 1.0, 1.0);
		addLuaSprite('Grass', false);
		addLuaSprite('Grass', false); -- false = add behind characters, true = add over characters
    end
	if curStep == 1664 then
		doTweenColor('dadColor','dad','FF0000',1,'linear')
		doTweenColor('bfColor','boyfriend','FF0000',1,'linear')
		doTweenColor('groundColor','Grass','FF0000',1,'linear')
		doTweenColor('MoutColor','Moutnes','FF0000',1,'linear')
		doTweenColor('SPIKEColor','SPIKE','FF0000',1,'linear')
		doTweenColor('CloudsColor','Clouds','FF0000',1,'linear')
	end
end