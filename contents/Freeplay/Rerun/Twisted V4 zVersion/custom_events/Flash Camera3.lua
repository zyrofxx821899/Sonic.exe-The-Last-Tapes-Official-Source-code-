function onEvent(n,v1,v2)
	if n == 'Flash Camera' then
setProperty('flash.alpha',0.8)
doTweenAlpha('flTw','flash',0,v1,'linear')
end
end
function onCreate()
    makeLuaSprite('flash', '', 0, 0);
    makeGraphic('flash',680,340,'ffffff')
    addLuaSprite('flash', true);
    setLuaSpriteScrollFactor('flash',0,0)
    setProperty('flash.scale.x',3)
    setProperty('flash.scale.y',3.4)
    setObjectOrder('flash', 30);
    setProperty('flash.alpha',0)
    if not lowQuality then
    setBlendMode('flash', "add")
    end
runHaxeCode([[
        FlxG.cameras.remove(game.camOther,false);
        FlxG.cameras.remove(game.camHUD,false);
        var camBAR = new FlxCamera();
        camBAR.bgColor = 0x00;
        setVar('camBAR',camBAR);
        game.getLuaObject('flash').camera = camBAR;
        FlxG.cameras.add(camBAR,false);
        FlxG.cameras.add(game.camHUD,false);
        FlxG.cameras.add(game.camOther,false);
    ]])
end