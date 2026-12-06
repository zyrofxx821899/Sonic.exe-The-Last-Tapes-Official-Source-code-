local u = false;
local r = 0;
local shot = false;
local agent = 1
local health = 0;
local xx =  1840;
local yy =  785;
local xx2 = 1280;
local yy2 = 905;
local ofs = 30;
local followchars = true;
local del = 0;
local del2 = 0;

function onCreate()
	makeLuaSprite('twisted', 'twisted', 0, 0);
        scaleObject('twisted', 1.87, 1.87)
        addLuaSprite('twisted', false);
        setProperty('twisted.visible', true)

	makeLuaSprite('cosodeabajo', '', 300, 645);
        makeGraphic('cosodeabajo', 640, 100, '000000')
        scaleObject('cosodeabajo', 1.57, 1.7)
        setProperty('cosodeabajo.angle', -9)
        addLuaSprite('cosodeabajo', false);
        setProperty('cosodeabajo.visible', true)
        runHaxeCode([[
        FlxG.cameras.remove(game.camOther,false);
        FlxG.cameras.remove(game.camHUD,false);
        var camBAR = new FlxCamera();
        camBAR.bgColor = 0x00;
        setVar('camBAR',camBAR);
        game.getLuaObject('cosodeabajo').camera = camBAR;
        FlxG.cameras.add(camBAR,false);
        FlxG.cameras.add(game.camHUD,false);
        FlxG.cameras.add(game.camOther,false);
    ]])
if not lowQuality then
    runTimer('luz timer', 3)
    makeLuaSprite('twistedluz', 'luz', 180, 0);
        scaleObject('twistedluz', 2.1, 2.1)
        setBlendMode('twistedluz', 'add')
        addLuaSprite('twistedluz', true);
        setProperty('twistedluz.visible', true)
        setProperty('twistedluz.alpha', 0.7)
end
        makeLuaSprite('twistedluz2', 'luz2', -170, 200);
        scaleObject('twistedluz2', 1.6, 1.6)
        setBlendMode('twistedluz2', 'multiply')
        addLuaSprite('twistedluz2', true);
        setProperty('twistedluz2.visible', true)
if not lowQuality then
	makeLuaSprite('twistedf2', 'twistedfront2', 550, 135);
        scaleObject('twistedf2', 1.9, 1.9)
        addLuaSprite('twistedf2', true);
        setProperty('twistedf2.visible', true)
        setScrollFactor('twistedf2', 1.3, 1.3)
end
	makeLuaSprite('twis2', 'twis2', -160, 300);
        scaleObject('twis2', 1.87, 1.87)
        addLuaSprite('twis2', false);
	setProperty('twis2.visible', false);
    setScrollFactor('twis2', 0.7, 0.7)

	makeLuaSprite('twis2f', 'twis2front', 270, 110);
        scaleObject('twis2f', 2.19, 2.19)
        addLuaSprite('twis2f', true);
	setProperty('twis2f.visible', false);
    setScrollFactor('twis2f', 1.3, 1.3)

	makeAnimatedLuaSprite("st", 'cartel', -40, 40,'sparrow')
	addAnimationByPrefix("st", "intro", "Enter", 24, false)
	setObjectCamera("st", 'camHUD')
	addLuaSprite("st", true)
        setProperty("st.alpha", 0)
        scaleObject('st', 1.9, 1.9)
if not lowQuality then
        makeLuaSprite('vignette', 'vignette', 0, 0);
        scaleObject('vignette', 1.46, 1.46)
        addLuaSprite('vignette', true);
        setProperty('vignette.visible', true)
        runHaxeCode([[
        FlxG.cameras.remove(game.camOther,false);
        FlxG.cameras.remove(game.camHUD,false);
        var camBAR = new FlxCamera();
        camBAR.bgColor = 0x00;
        setVar('camBAR',camBAR);
        game.getLuaObject('vignette').camera = camBAR;
        FlxG.cameras.add(camBAR,false);
        FlxG.cameras.add(game.camHUD,false);
        FlxG.cameras.add(game.camOther,false);
    ]])
end
end
function onTimerCompleted(tag, loops, loopsLeft)
    
    if tag == 'luz timer' then
		setProperty('twistedluz.alpha', 0.27)
		runTimer('luz2', 0.18)
	end
	if tag == 'luz2' then
		setProperty('twistedluz.alpha', 0.9)
		runTimer('luz3', 2)
	end
	if tag == 'luz3' then
		setProperty('twistedluz.alpha', 0.5)
		runTimer('luz4', 0.1)
	end
	if tag == 'luz4' then
		setProperty('twistedluz.alpha', 1)
		runTimer('luz5', 2.5)
	end
	if tag == 'luz5' then
		setProperty('twistedluz.alpha', 0.3)
		runTimer('luz6', 0.1)
	end
    if tag == 'luz6' then
		setProperty('twistedluz.alpha', 0.8)
		runTimer('luz7', 0.1)
	end
    if tag == 'luz7' then
		setProperty('twistedluz.alpha', 0.4)
		runTimer('luz8', 0.1)
	end
	if tag == 'luz8' then
		setProperty('twistedluz.alpha', 1)
		runTimer('luz timer', 3)
	end
end
function onCreatePost()
setProperty('boyfriendGroup.scale.x', 2.1)
setProperty('boyfriendGroup.scale.y', 2.1)
setScrollFactor('boyfriendGroup', 1.5, 1.5)
setProperty('gfGroup.alpha', 0)
setScrollFactor('gfGroup', 0.85, 0.85)
end
function onUpdatePost(elapsed)
setProperty('boyfriend.flipX', false)
setProperty('dad.flipX', false)
end
function onStepHit()
    if songName == 'twisted' then
    if curStep == 1504 then
        setProperty('gfGroup.alpha', 1)
        doTweenColor('e', 'gfGroup', 'D2D2D2', 0.01, 'linear')
        setProperty('twistedluz.alpha', 1)
        setProperty('twistedluz2.x', -200)
        setProperty('boyfriendGroup.scale.x', 1.1)
setProperty('boyfriendGroup.scale.y', 1.1)
setProperty('boyfriend.x', 250)
setProperty('boyfriend.y', 330)
setProperty('dad.y', 450)
removeLuaSprite('twisted', true)
removeLuaSprite('twistedf2', true)
       	setProperty('twis2.visible', true);
	setProperty('twis2f.visible', true);
xx =  1690;
yy =  735;
xx2 = 1000;
yy2 = 735;
setScrollFactor('boyfriendGroup', 1, 1)
function opponentNoteHit(id,data,type,sus)
		triggerEvent('Screen Shake','0.1, 0.001','0.1, 0.003')
		end
elseif curStep == 2454 then
setProperty('boyfriend.x', 540)
setProperty('gf.x', 0)
setProperty('twistedluz2.x', 70)
xx2 =  1325;
elseif curStep == 2064 then
xx =  1380;
xx2 = 1380;
elseif curStep == 2096 then
xx =  1690;
xx2 = 1025;
    elseif curStep == 3444 then
xx =  1485;
xx2 = 1485;
    end
end
if songName == 'twisted-og' then
    if curStep == 1424 then
        setProperty('gfGroup.alpha', 1)
        doTweenColor('e', 'gfGroup', 'D2D2D2', 0.01, 'linear')
        setProperty('twistedluz.alpha', 1)
        setProperty('twistedluz2.x', -200)
        setProperty('boyfriendGroup.scale.x', 1.1)
setProperty('boyfriendGroup.scale.y', 1.1)
setProperty('boyfriend.x', 250)
setProperty('boyfriend.y', 330)
setProperty('dad.y', 450)
removeLuaSprite('twisted', true)
removeLuaSprite('twistedf2', true)
       	setProperty('twis2.visible', true);
	setProperty('twis2f.visible', true);
xx =  1690;
yy =  735;
xx2 = 1000;
yy2 = 735;
setScrollFactor('boyfriendGroup', 1, 1)
function opponentNoteHit(id,data,type,sus)
		triggerEvent('Screen Shake','0.1, 0.001','0.1, 0.003')
		end
    elseif curStep == 1744 then
        xx =  1380;
xx2 = 1380;
elseif curStep == 1808 then
    setProperty('boyfriend.x', 540)
setProperty('gf.x', 0)
setProperty('twistedluz2.x', 70)
xx =  1690;
xx2 = 1325;
end
end
end
function onUpdate()
	if del > 0 then
		del = del - 1
	end
	if del2 > 0 then
		del2 = del2 - 1
	end
    if followchars == true then
        if mustHitSection == false then
            setProperty('defaultCamZoom',0.75)
            if getProperty('dad.animation.curAnim.name') == 'singLEFT' then
                triggerEvent('Camera Follow Pos',xx-ofs,yy)
            end
            if getProperty('dad.animation.curAnim.name') == 'singRIGHT' then
                triggerEvent('Camera Follow Pos',xx+ofs,yy)
            end
            if getProperty('dad.animation.curAnim.name') == 'singUP' then
                triggerEvent('Camera Follow Pos',xx,yy-ofs)
            end
            if getProperty('dad.animation.curAnim.name') == 'singDOWN' then
                triggerEvent('Camera Follow Pos',xx,yy+ofs)
            end
            if getProperty('dad.animation.curAnim.name') == 'singLEFT-alt' then
                triggerEvent('Camera Follow Pos',xx-ofs,yy)
            end
            if getProperty('dad.animation.curAnim.name') == 'singRIGHT-alt' then
                triggerEvent('Camera Follow Pos',xx+ofs,yy)
            end
            if getProperty('dad.animation.curAnim.name') == 'singUP-alt' then
                triggerEvent('Camera Follow Pos',xx,yy-ofs)
            end
            if getProperty('dad.animation.curAnim.name') == 'singDOWN-alt' then
                triggerEvent('Camera Follow Pos',xx,yy+ofs)
            end
            if getProperty('dad.animation.curAnim.name') == 'idle-alt' then
                triggerEvent('Camera Follow Pos',xx,yy)
            end
            if getProperty('dad.animation.curAnim.name') == 'idle' then
                triggerEvent('Camera Follow Pos',xx,yy)
            end
        else

            setProperty('defaultCamZoom',0.75)
            if getProperty('boyfriend.animation.curAnim.name') == 'singLEFT' then
                triggerEvent('Camera Follow Pos',xx2-ofs,yy2)
            end
            if getProperty('boyfriend.animation.curAnim.name') == 'singRIGHT' then
                triggerEvent('Camera Follow Pos',xx2+ofs,yy2)
            end
            if getProperty('boyfriend.animation.curAnim.name') == 'singUP' then
                triggerEvent('Camera Follow Pos',xx2,yy2-ofs)
            end
            if getProperty('boyfriend.animation.curAnim.name') == 'singDOWN' then
                triggerEvent('Camera Follow Pos',xx2,yy2+ofs)
            end
            if getProperty('boyfriend.animation.curAnim.name') == 'idle-alt' then
                triggerEvent('Camera Follow Pos',xx2,yy2)
            end
            if getProperty('boyfriend.animation.curAnim.name') == 'idle' then
                triggerEvent('Camera Follow Pos',xx2,yy2)
            end
        end
    else
        triggerEvent('Camera Follow Pos','','')
    end
    
end
