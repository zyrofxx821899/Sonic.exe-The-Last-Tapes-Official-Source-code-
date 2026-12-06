function onCreatePost()
    makeLuaSprite('laser', '', 0, 0);
    makeGraphic('laser',680,340,'ff0000')
    addLuaSprite('laser', true);
    setLuaSpriteScrollFactor('laser',0,0)
    setProperty('laser.scale.x',3)
    setProperty('laser.scale.y',3.4)
    setObjectOrder('laser', 40);
    setProperty('laser.alpha',0)
    setBlendMode('laser', "multiply")
	setObjectCamera('laser', 'other')
	triggerEvent('Camera Follow Pos','-330','360')
	setObjectOrder('dadGroup', 11);
end
function onStepHit()
	if curStep == 265 then
		playSound('laser_moment', 2)
		runTimer('laserrapido', 0.08)
	elseif curStep == 267 then
	setProperty('laser.alpha',1)
		elseif curStep == 269 then
	setProperty('laser.alpha',0)
	elseif curStep == 1007 then
		playSound('trans', 2)
		cancelTimer('brillo chao')
		cancelTimer('brilloanim')
		runTimer('brilloanim2', 0.1)
elseif curStep == 1009 then
		setProperty('eplosion.alpha',1)
		objectPlayAnimation('eplosion', 'explosion', 12, true);
		function goodNoteHit(id,data,type,sus)
    health = getProperty('health')
setProperty('health', health + 0.08);
end
elseif curStep == 1192 then
		runTimer('laserrapido', 0.08)
		playSound('laser_moment', 2)
	elseif curStep == 1194 then
		removeLuaSprite('eplosion', true)
		setProperty('laser.alpha',1)
		elseif curStep == 1196 then
	setProperty('laser.alpha',0)
	elseif curStep == 1280 then
		doTweenAlpha('arrechera','laser', 1, 0.4,'linear')
		doTweenAlpha('chao brillo','camOther', 0.3, 0.4,'linear')
		setObjectCamera('laser', 'hud')
		setObjectOrder('laser', 1);
		elseif curStep == 1296 then
			setProperty('laser.alpha',0)
			doTweenAlpha('hola brillo','camOther', 1, 0.4,'linear')
			setObjectCamera('laser', 'other')
		setObjectOrder('laser', 40);
		elseif curStep == 1768 then
		runTimer('laserrapido', 0.08)
		playSound('laser_moment', 2)
	elseif curStep == 1770 then
		removeLuaSprite('eplosion', true)
		setProperty('laser.alpha',1)
		elseif curStep == 1772 then
	setProperty('laser.alpha',0)
elseif curStep == 1936 then
	doTweenX('XDiconp1','iconP1',getProperty('iconP1.x') -620, 0.5,'sineInOut')
	doTweenX('XDiconp2','iconP2',getProperty('iconP2.x') -620, 0.5,'sineInOut')
	doTweenX('XDhealthbar','healthBar',getProperty('healthBar.x') -1020, 0.8,'sineInOut')
	setObjectCamera('laser', 'hud')
		setObjectOrder('laser', 1);
	setProperty('laser.alpha',1)
	elseif curStep == 1968 then
		setProperty('camHUD.alpha',0)
		setProperty('camGame.alpha',0)
	makeLuaText('chaos', 'chaos', -1, 605, 350)
setTextSize('chaos', 16)
setObjectCamera('chaos', 'other')
addLuaText('chaos', false)
setTextFont('chaos', 'NiseSegaSonic.TTF')
setProperty('laser.alpha',0)
	end
end