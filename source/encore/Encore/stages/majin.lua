local scalex = 1.425;
local scaley = 1.425;

function onCreate()

	precacheImage('blueVg')
	
	
	
	makeLuaSprite('sky', 'Stages/Endless/majin/sky', 0, 0);
	makeLuaSprite('treesMidBack', 'Stages/Endless/majin/TreesMidBack', 160, 0);
	makeLuaSprite('treesMid', 'Stages/Endless/majin/TreesMid', 50, 0);
	makeLuaSprite('treesOuterMid', 'Stages/Endless/majin/TreesOuterMid', 150, 0);
	makeLuaSprite('treesInnerMid', 'Stages/Endless/majin/TreesInnerMid', 50, 0);
	makeLuaSprite('treesLeft', 'Stages/Endless/majin/Treesleft', 0, -50);
	if not lowQuality then
		makeLuaSprite('treesRight', 'Stages/Endless/majin/TreesRight', 0, -50);
	    makeLuaSprite('outerBush', 'Stages/Endless/majin/OuterBush', 0, 0);
	    makeLuaSprite('outerBushUp', 'Stages/Endless/majin/OuterBushUp', 0, 0);
	end
	makeLuaSprite('grass', 'Stages/Endless/majin/Grass', 0, 0);
	makeLuaSprite('fg', 'Stages/Endless/majin/FG', 0, 0);
	makeLuaSprite('overlay', 'Stages/Endless/majin/Overlay', 0, 0);

	makeLuaSprite('BlueVG', 'blueVg', 0, 0)
	setObjectCamera('BlueVG', 'other')
	--addLuaSprite('BlueVG', true)
	
	
	makeLuaSprite('3', 'Stages/Endless/majin/three', 250, 50);
	makeLuaSprite('2', 'Stages/Endless/majin/two', 250, 50);
	makeLuaSprite('1', 'Stages/Endless/majin/one', 250, 50);
	makeLuaSprite('go', 'Stages/Endless/majin/gofun', 250, 50);
	
	setObjectCamera('1', 'other');
	setObjectCamera('2', 'other');
	setObjectCamera('3', 'other');
	setObjectCamera('go', 'other');
	
	scaleObject('sky', scalex, scaley);
	scaleObject('treesMidBack', scalex, scaley);
	scaleObject('treesMid', scalex, scaley);
	scaleObject('treesOuterMid', scalex, scaley);
	scaleObject('treesInnerMid', scalex, scaley);
	scaleObject('treesLeft', scalex, scaley);
	scaleObject('treesRight', scalex, scaley);
	scaleObject('outerBush', scalex, scaley);
	scaleObject('outerBushUp', scalex, scaley);
	scaleObject('grass', scalex, scaley);
	scaleObject('fg', scalex, scaley);
	scaleObject('overlay', 1.55, 1.55);
	
	setScrollFactor('sky', 0.9, 0.9);
	setScrollFactor('treesMidBack', 1.1, 1.1);
	setScrollFactor('treesMid', 1.05, 1.0);
	setScrollFactor('treesOuterMid', 1.01, 1.0);
	setScrollFactor('treesInnerMid', 1, 1.0);
	setScrollFactor('treesLeft', 0.95, 1.0);
	setScrollFactor('treesRight', 0.95, 1.0);
	setScrollFactor('fg', 1.05, 1.25);
	
	addLuaSprite('sky', false);
	addLuaSprite('treesMidBack', false);
	addLuaSprite('treesLeft', false);
	addLuaSprite('treesMid', false);
	addLuaSprite('treesOuterMid', false);
	addLuaSprite('treesInnerMid', false);
	addLuaSprite('treesRight', false);
	addLuaSprite('outerBush', false);
	addLuaSprite('outerBushUp', false);
	addLuaSprite('grass', false);
	addLuaSprite('fg', true);
	--addLuaSprite('overlay', true);
	
	
	setBlendMode('overlay', 'darken');
	
end


function onStepHit()
	if curStep == 784 then
		addLuaSprite('BlueVG', true)
		setProperty('timeBar.color', getColorFromHex('0102D6'))
	end
end
