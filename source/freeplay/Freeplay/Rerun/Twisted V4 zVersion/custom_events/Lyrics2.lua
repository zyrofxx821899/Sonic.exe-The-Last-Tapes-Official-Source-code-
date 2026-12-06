function onCreatePost()
    makeLuaText('Lyrics', (value1), screenWidth, 2, 510)
    setTextAlignment('Lyrics', 'Center')
    addLuaText('Lyrics', true)
    setObjectCamera('Lyrics', 'other')
    setTextSize('Lyrics', 24)
    scaleObject('Lyrics', 1.0, 1.0)
    setTextBorder('Lyrics', 5, '000000')
    setTextFont('Lyrics', 'FridayNight.ttf')
end
function onEvent(name, value1, value2)
    if name == 'Lyrics' then
        setProperty('Lyrics.scale.x',1.1)
        setProperty('Lyrics.scale.y',1.1)
        setTextColor('Lyrics', value2)
        setTextString('Lyrics', (value1));
        setProperty('Lyrics.visible', true)
        runTimer('procesoParaEliminar', 2.5)
        doTweenX('Lyricss1', 'Lyrics.scale', 1.0, 0.2, 'QuartOut')
        doTweenY('Lyricss2', 'Lyrics.scale', 1.0, 0.2, 'QuartOut')
        if value2 == '' then
          setTextColor('Lyrics', 'FFFFFF')
        end
    end
end
function onTimerCompleted(tag, loops, loopsLeft)
            if tag == 'procesoParaEliminar' then
                setProperty('Lyrics.visible', false)
            end
        end