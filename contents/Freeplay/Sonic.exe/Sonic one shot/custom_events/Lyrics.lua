

function onEvent(name, value1, value2)
    local var string = (value1)
    local var length = tonumber(0 + value2)
    if name == "Lyrics" then
        makeLuaText('yappin', 'Lyrics go here!', 0, 0, 500)
        setTextString('yappin', string)
        setTextFont('yappin', 'vcr.ttf')
        setTextColor('yappin', '0xffffff')
        setTextSize('yappin', 25);
	screenCenter('yappin','x')
	setTextColor('yappin', 'ff0000')
	setProperty('yappin.alpha',1)
        addLuaText('yappin')
        setTextAlignment('yappin', 'center')
        setObjectCamera("yappin", 'other');
        runTimer('lyricalTho', length, 1)
        --removeLuaText('yappin', true)
        
    end
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'lyricalTho' then
	doTweenAlpha('byetext','yappin',0,0.5,'CircInOut')
    end
end