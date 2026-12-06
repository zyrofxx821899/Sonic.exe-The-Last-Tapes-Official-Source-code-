function onStepHit() -- the j is real 
	if curStep == 770 then
		makeLuaSprite('3', 'stages/Endless/majin/three', 270, 0);
		addLuaSprite('3', 'false');
		setObjectOrder('3',12);
		runTimer('start3', 0);
    		setObjectCamera('3','other')
	elseif curStep == 773 then
		makeLuaSprite('2', 'stages/Endless/majin/two', 270, 0);
		addLuaSprite('2', 'false');
		setObjectOrder('2',12);
		runTimer('start2', 0);
    		setObjectCamera('2','other')
	elseif curStep == 776 then
		makeLuaSprite('1', 'stages/Endless/majin/one', 270, 0);
		addLuaSprite('1', 'false');
		setObjectOrder('1',12);
		runTimer('start1', 0);
    		setObjectCamera('1','other')
	elseif curStep == 781 then
		makeLuaSprite('go', 'stages/Endless/majin/gofun',270, 0);
		addLuaSprite('go', 'false');
		setObjectOrder('go',12);
		runTimer('startgo', 0);
    		setObjectCamera('go','other')
	end	
end
	
function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'start3' then	
		doTweenAlpha('threefade', '3', 0, 0.3, 'linear');
	elseif tag == 'start2' then	
		doTweenAlpha('twofade', '2', 0, 0.3, 'linear');
	elseif tag == 'start1' then	
		doTweenAlpha('onefade', '1', 0, 0.3, 'linear');
	elseif tag == 'startgo' then	
		doTweenAlpha('gofade', 'go', 0, 0.3, 'linear');
	end
end