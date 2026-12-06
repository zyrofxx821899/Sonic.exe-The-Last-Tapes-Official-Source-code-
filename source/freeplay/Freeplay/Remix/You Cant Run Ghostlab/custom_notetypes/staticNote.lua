function onCreate()
	for i = 0, getProperty('unspawnNotes.length') do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'staticNote' then 
			setPropertyFromGroup('unspawnNotes', i, 'texture', 'staticNote');

			if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then --Doesn't let Dad/Opponent notes get ignored
				setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false); --Miss has penalties
			end
		end
	end
	makeAnimatedLuaSprite('hitStatic', 'hitStatic', 0, 0);
	setObjectCamera('hitStatic', 'hud');
	setProperty('hitStatic.visible', false)
	addAnimationByPrefix('hitStatic', 'idle', 'staticANIMATION', 24);
	addLuaSprite('hitStatic', false);
end


function noteMiss(id, dir, nt, sus)
	if nt == 'staticNote' then
		playSound('hitStatic1', 1, 'hitStatic1');
		setProperty('hitStatic.visible', true)
		runTimer('tiempo', 0.25)
	end
end

function onTimerCompleted(tag)
    if tag == 'tiempo' then
        setProperty('hitStatic.visible', false)
    end
end
