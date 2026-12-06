function onEvent(n,v1,v2)
	if n == 'Flash Camera' then
setProperty('flash.alpha',0.6)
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
    setBlendMode('flash', "add")
	setObjectCamera('flash', 'other')
end