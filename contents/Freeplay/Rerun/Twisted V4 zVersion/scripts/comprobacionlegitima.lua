function onCreate()
makeLuaText('comprobacionperro', 'Low Quality: OFF', -1, 1, 700)
setTextSize('comprobacionperro', 13)
setProperty('comprobacionperro.scale.x', 0.9)
setObjectCamera('comprobacionperro', 'other')
addLuaText('comprobacionperro', false)
setProperty('comprobacionperro.alpha', 1)
setTextColor('comprobacionperro', '68ff54')
if lowQuality then
	setTextString('comprobacionperro', 'Low Quality: ON')
    setTextColor('comprobacionperro', 'ff0000')
end
end
function onSongStart()
	runTimer('low timer', 22)
end
function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'low timer' then
        doTweenAlpha('chao', 'comprobacionperro', 0, 1, 'linear');
    end
end