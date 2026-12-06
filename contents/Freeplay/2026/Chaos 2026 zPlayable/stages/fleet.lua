finishedGameover = false;
startedPlaying = false;

function onCreate()
	setPropertyFromClass('GameOverSubstate', 'characterName', 'fleetway_death_BF');
	setPropertyFromClass('GameOverSubstate', 'deathSoundName', 'laser_moment');
	setPropertyFromClass('GameOverSubstate', 'loopSoundName', 'chaosgameover');
	setPropertyFromClass('GameOverSubstate', 'endSoundName', 'gameOverEnd');
	
	makeLuaSprite('fondito', 'fleet/fondito', -1680, -1200);
	scaleObject('fondito', 1.9, 1.9);
	
	makeAnimatedLuaSprite('Emerald Beam Charged', 'fleet/Emerald Beam Charged', -1370, -1160);
	addAnimationByPrefix('Emerald Beam Charged', 'start', 'Emerald Beam Charged instance', 24, true);
	scaleObject('Emerald Beam Charged', 9, 7);
	
	makeAnimatedLuaSprite('Emeralds', 'fleet/Emeralds', -840,-600);
	addAnimationByPrefix('Emeralds', 'start', 'TheEmeralds instance', 30, true);
	scaleObject('Emeralds', 3.6, 3.6);
if not lowQuality then
	makeAnimatedLuaSprite('eplosion', 'fleet/explosion', 1110, 180);
	addAnimationByPrefix('eplosion', 'explosion', 'explosion', 12, false);
	scaleObject('eplosion', 2.2, 2.2);
	setProperty('eplosion.alpha',0)
end
	makeAnimatedLuaSprite('porkerbop', 'fleet/Porker Lewis', 1230, -810);
	addAnimationByPrefix('porkerbop', 'first', 'Porker FG', 12, false);
	setScrollFactor('porkerbop', 1.4, 1.4);
	scaleObject('porkerbop', 2.1, 2.1)
	setObjectOrder('porkerbop', 39);

	makeAnimatedLuaSprite('The Chamber', 'Fleet/The Chamber', -1470, 200);
	addAnimationByPrefix('The Chamber', 'fall', 'Chamber Sonic Fall', 24, false);
	setScrollFactor('The Chamber', 1, 1);
	scaleObject('The Chamber', 2.2, 2.2);
	setObjectOrder('The Chamber', 15);

	addLuaSprite('fondito', false);
	addLuaSprite('Emerald Beam Charged', false);
	addLuaSprite('Emeralds', false);
	addLuaSprite('eplosion', false);
	addLuaSprite('The Chamber', true);
	addLuaSprite('porkerbop', true); -- false = add behind characters, true = add over characters
if not lowQuality then
	makeLuaSprite('filtro', '', 0, 0);
    makeGraphic('filtro',680,340,'ffd000')
    addLuaSprite('filtro', false);
    setLuaSpriteScrollFactor('filtro',0,0)
    setProperty('filtro.scale.x',3)
    setProperty('filtro.scale.y',3.4)
    setObjectOrder('filtro', 20);
    setProperty('filtro.alpha',0)
	setBlendMode('filtro', "add")
	setObjectCamera('filtro', 'other')
end
end

function onBeatHit()
	if curBeat % 2 == 0 then
		objectPlayAnimation('porkerbop', 'first', true);
	end
end

function onUpdate(elapsed)
	
	if inGameOver and not startedPlaying and not finishedGameover then
		setPropertyFromClass('flixel.FlxG', 'sound.music.volume', 0.2);
	end
end

-- Game over voiceline
function onGameOver()
	runTimer('playFleetLine', 2.7);
	return Function_Continue;
end

function onGameOverConfirm(reset)
	finishedGameover = true;
end

function onTimerCompleted(tag, loops, loopsLeft)
	        if tag == 'brilloanim' then
            doTweenAlpha('cbrillo', 'filtro', 0.18, 2, 'easeInOut')
            runTimer('brillo chao', 2.1)
        end
        if tag == 'brillo chao' then
            doTweenAlpha('cbrillo', 'filtro', 0, 2, 'easeInOut')
            runTimer('brilloanim', 3)
    end
	        if tag == 'brilloanim2' then
            doTweenAlpha('cbrillo', 'filtro', 0.27, 2, 'easeInOut')
            runTimer('brillo chao2', 2.1)
        end
        if tag == 'brillo chao2' then
            doTweenAlpha('cbrillo', 'filtro', 0.09, 2, 'easeInOut')
            runTimer('brilloanim2', 3)
    end
	 if tag == 'laserrapido' then
            setProperty('laser.alpha',0.9)
            runTimer('laserrapido chao', 0.001)
        end
        if tag == 'laserrapido chao' then
            setProperty('laser.alpha',0)
    end
	-- A tween you called has been completed, value "tag" is it's tag
	if not finishedGameover and tag == 'playFleetLine' then
		math.randomseed(os.time());
		soundName = string.format('%i', math.random(1, 11));
		playSound(soundName, 1, 'voiceJeff');
		startedPlaying = true;
	end
end

function onSoundFinished(tag)
	if tag == 'voiceJeff' and not finishedGameover then
		soundFadeIn(nil, 4, 0.2, 1);
	end
	close(true);
end