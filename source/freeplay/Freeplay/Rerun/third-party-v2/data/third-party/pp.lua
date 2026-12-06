function onCreatePost()
    doTweenAlpha('camGameOff' ,'camGame', 0, 0.00000001, 'linear')
end

function onBeatHit()
	if curBeat == 8 then 
    doTweenAlpha('camGameOff' ,'camGame', 1, 0.00000001, 'linear')
	end
end