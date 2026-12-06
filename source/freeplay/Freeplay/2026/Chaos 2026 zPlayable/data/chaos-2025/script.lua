function onStartCountdown()
		setProperty('dad.alpha', 0.01);
		setProperty('dad.x', -700);
		setProperty('dad.y', 600);
		setProperty('camHUD.visible', false);
            	doTweenZoom('zoom', 'camGame', 0.8, 1, 'sineOut');
		triggerEvent('Camera Follow Pos','-330','360')
end

function onStepHit()
	if curStep == 7 then
		doTweenZoom('zoom', 'camGame', 0.67, 0.5, 'sineOut');
		triggerEvent('Camera Follow Pos','','')
	end
	if curStep == 64 then
		setProperty('camHUD.visible', true) ;
	end
	if curStep == 8 then
		runTimer('brilloanim', 0.1)
		setProperty('flash.alpha',0.6)
doTweenAlpha('flTw','flash',0,1,'linear')
		setProperty('dad.alpha', 1);
		doTweenY('dady', 'dad', -300, 0.8, 'sineOut');
            	setProperty('defaultCamZoom',0.67)

	end
	if curStep == 20 then
		doTweenX('dadx', 'dad', -1100, 1.8, 'circInOut');
	        started = true
	end
function onUpdate(elapsed)
	songPos = getSongPosition()
	local currentBeat = (songPos/5000)*(curBpm/60)
	doTweenY('opponentmove', 'dad', -400 - 150*math.sin((currentBeat+12*12)*math.pi), 2)
	doTweenX('disruptor2', 'disruptor2.scale', 0 - 50*math.sin((currentBeat+1*0.1)*math.pi), 6)
	doTweenY('disruptor2', 'disruptor2.scale', 0 - 31*math.sin((currentBeat+1*1)*math.pi), 6)
	end
end