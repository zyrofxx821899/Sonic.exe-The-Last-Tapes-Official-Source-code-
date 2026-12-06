function onCreate()
    if not middlescroll then
setProperty("timeTxt.x", 390)
setProperty("timeTxt.y", 20)
setProperty("duracion.y", 20)
makeLuaText('duracion', '/5:19', 470, 439, 20)
setTextSize('duracion', 30)
setTextFont('duracion', 'impact.ttf')
setObjectCamera('duracion', 'hud')
addLuaText('duracion', false)
setTextFont('duracion', 'vcr.ttf')
setProperty('duracion.alpha', 0)
    end
    if middlescroll then
        setProperty('timeTxt.visible', false)
        setProperty('timeTxt.x', -170)
        setProperty('duracion.x', -63)
    end
if timeBarType == 'Disabled' then
setProperty('duracion.visible', false)
elseif timeBarType == 'Song Name' then
setProperty("timeTxt.x", 445)
setProperty('duracion.visible', false)
if middlescroll then
        setProperty('timeTxt.x', -170)
end
end
end
function onSongStart()
doTweenAlpha('hola', 'duracion', 1, 0.1, 'linear');
end