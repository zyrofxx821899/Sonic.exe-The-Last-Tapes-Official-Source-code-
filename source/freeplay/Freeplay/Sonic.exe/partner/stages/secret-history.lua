function onCreate()

	makeLuaSprite('sky', 'sky', -550, -275);
	setScrollFactor('sky', 0.6, 0.6);
	scaleObject('sky', 1.25, 1.25);
	
	makeLuaSprite('bg', 'bg', -550, -275);
	setScrollFactor('bg', 0.7, 0.7);
	scaleObject('bg', 1.25, 1.25);
	
	makeLuaSprite('backtrees', 'backtrees', -550, -275);
	setScrollFactor('backtrees', 0.8, 0.8);
	scaleObject('backtrees', 1.25, 1.25);
	
	makeLuaSprite('bushes', 'bushes', -550, -275);
	setScrollFactor('bushes', 0.9, 0.9);
	scaleObject('bushes', 1.25, 1.25);
	
	makeLuaSprite('trees', 'trees', -550, -275);
	setScrollFactor('tress', 1, 1);
	scaleObject('trees', 1.25, 1.25);
	
	makeLuaSprite('fronttrees', 'fronttrees', -550, -275);
	setScrollFactor('fronttress', 1.1, 1);
	scaleObject('fronttrees', 1.25, 1.25);
	
addLuaSprite('sky')
addLuaSprite('bg')
addLuaSprite('backtrees')
addLuaSprite('bushes')
addLuaSprite('trees')
addLuaSprite('fronttrees, true')

end