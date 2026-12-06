function onCreatePost()
    setProperty('timeBarBG.visible', false)
     setProperty('timeBar.visible', false)
    end
function onStepHit()
     if curStep == 128 then
		setProperty("st.alpha", 1)
		objectPlayAnimation("st", "intro", true)
     elseif curStep == 174 then
		removeLuaSprite('st', true)
        elseif curStep == 1368 then
        doTweenAlpha('camHUD', 'camHUD', 0, 0.7, 'linear')
        elseif curStep == 1400 then
        doTweenAlpha('camHUD', 'camHUD', 1, 0.7, 'linear')
        elseif curStep == 1952 then
            setProperty("camGame.alpha", 0)
            setProperty("camHUD.alpha", 0)
    end
end