function onCreatePost()
    setProperty('timeBarBG.visible', false)
     setProperty('timeBar.visible', false)
    setProperty('camGame.alpha', 0)
    setProperty('camHUD.alpha', 0)
		local camHUD = getObject("camHUD")
		if camHUD then
		setObjectOrder('videoSprite', 100000, camHUD)
		else
		print("HUD object not found.")
		end
    end
    function onSongStart()
startVideo("intro")
    setProperty('inCutscene', false)
    return Function_Continue
end
function onStepHit()
    if curStep == 32 then
       setProperty('defaultCamZoom', 0.8)
       setProperty('camGame.alpha', 1)
    setProperty('camHUD.alpha', 1)
     elseif curStep == 288 then
		setProperty("st.alpha", 1)
		objectPlayAnimation("st", "intro", true)
     elseif curStep == 325 then
		removeLuaSprite('st', true)
        elseif curStep == 1341 then
        doTweenAlpha('camHUD', 'camHUD', 0, 0.3, 'linear')
    elseif curStep == 1600 then
       setProperty('defaultCamZoom', 3)
       elseif curStep == 1638 then
        doTweenAlpha('camHUD', 'camHUD', 1, 1, 'linear')
elseif curStep == 1648 then
       setProperty('defaultCamZoom', 0.8)
             setProperty('boyfriend.x', 250)
setProperty('boyfriend.y', 330)
setProperty('dad.y', 450)
elseif curStep == 1344 then
        startVideo("twisss")
    setProperty('inCutscene', false)
    return Function_Continue
    elseif curStep == 2096 then
setProperty('camHUD.alpha', 0)
elseif curStep == 2106 then
    doTweenAlpha('camHUD', 'camHUD', 1, 0.6, 'linear')
    elseif curStep == 2366 then
        doTweenAlpha('camHUD', 'camHUD', 0, 0.3, 'linear')
    elseif curStep == 2371 then
        startVideo("sonic")
    setProperty('inCutscene', false)
    return Function_Continue
    elseif curStep == 2504 then
        startVideo("taleskils")
    setProperty('inCutscene', false)
    return Function_Continue
    elseif curStep == 2653 then
        doTweenAlpha('camHUD', 'camHUD', 1, 0.7, 'linear')
        elseif curStep == 3460 then
        doTweenAlpha('camHUD', 'camHUD', 0, 0.7, 'linear')
    end
end