function onCreatePost()
    doTweenAlpha('camHUDOff' ,'camHUD', 0, 0.00000001, 'linear')
    doTweenAlpha('camGameOff' ,'camGame', 0, 0.00000001, 'linear')
end

function onCreate()
    setProperty('skipCountdown', true)
end

function onBeatHit()
	if curBeat == 16 then 
    doTweenAlpha('camHUDOff' ,'camHUD', 1, 0.00000001, 'linear')
    doTweenAlpha('camGameOff' ,'camGame', 1, 0.00000001, 'linear')
	end
end