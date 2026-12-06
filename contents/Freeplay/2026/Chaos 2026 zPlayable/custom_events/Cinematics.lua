StartStop = 0
Speed = 0
function onCreate()
	--THE TOP BAR
	makeLuaSprite('UpperBar', 'empty', 0, -120)
	makeGraphic('UpperBar', 640, 100, '000000')
	addLuaSprite('UpperBar', false)
setProperty('UpperBar.scale.x', 3)
setObjectOrder('UpperBar', 10);
	--THE BOTTOM BAR
	makeLuaSprite('LowerBar', 'empty', 0, 740)
	makeGraphic('LowerBar', 640, 120, '000000')
	addLuaSprite('LowerBar', false)
setProperty('LowerBar.scale.x', 3)
setObjectOrder('LowerBar', 11);
runHaxeCode([[
        FlxG.cameras.remove(game.camOther,false);
        FlxG.cameras.remove(game.camHUD,false);
        var camBAR = new FlxCamera();
        camBAR.bgColor = 0x00;
        setVar('camBAR',camBAR);
        game.getLuaObject('UpperBar').camera = camBAR;
        game.getLuaObject('LowerBar').camera = camBAR;
        FlxG.cameras.add(camBAR,false);
        FlxG.cameras.add(game.camHUD,false);
        FlxG.cameras.add(game.camOther,false);
    ]])
end
function onUpdate()
	if StartStop == 1 then
	doTweenY('Cinematics1', 'UpperBar', 0, Speed, 'Linear')
	doTweenY('Cinematics2', 'LowerBar', 630, Speed, 'Linear')
	end
	if downscroll and StartStop == 1 then
	doTweenY('Cinematics1', 'UpperBar', 0, Speed, 'Linear')
	doTweenY('Cinematics2', 'LowerBar', 630, Speed, 'Linear')
	end
	if StartStop == 2 then
	doTweenY('Cinematics1', 'UpperBar', -120, Speed, 'Linear')
	doTweenY('Cinematics2', 'LowerBar', 740, Speed, 'Linear')
	end
	if downscroll and StartStop == 2 then
	doTweenY('Cinematics1', 'UpperBar', -120, Speed, 'Linear')
	doTweenY('Cinematics2', 'LowerBar', 740, Speed, 'Linear')
	end
end

function onEvent(name,value1,value2)
	if name == 'Cinematics' then
		StartStop = tonumber(value1)
		Speed = tonumber(value2)
			end
	
		end
