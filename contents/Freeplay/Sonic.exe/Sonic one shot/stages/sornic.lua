local charsloaded = 6;
local xx = 680
local yy = 100
local xx2 = 900
local yy2 = 100
local ofs = 15
local followchars = true
function onCreate()

	makeLuaSprite('bg', 'bg', -500, -650);
	scaleObject('bg',1.3,1.3)
	setScrollFactor('bg',0.3,1)

	makeLuaSprite('front', 'front', -500, -650);
	scaleObject('front',1.3,1.3)
	setScrollFactor('front',1.1,1)

	makeLuaSprite('grass', 'grass', -500, -650);
	scaleObject('grass',1.3,1.3)

	makeLuaSprite('something', 'something', -500, -650);
	scaleObject('something',1.3,1.3)

	makeLuaSprite('tree', 'tree', -500, -600);
	scaleObject('tree',1.3,1.3)
	setScrollFactor('tree',0.9,1)

	addLuaSprite('bg', false);
	addLuaSprite('tree', false);
	addLuaSprite('grass', false);
	addLuaSprite('something', false);
	addLuaSprite('front', true);

	makeLuaSprite('bar', 'alt-healthbar')
	addLuaSprite('bar', true)
	   makeLuaSprite('dflash', '', 0, 0);
        makeGraphic('dflash',1280,720,'000000')
	      addLuaSprite('dflash', true);
	      setLuaSpriteScrollFactor('dflash',0,0)
	      setProperty('dflash.scale.x',2)
	      setProperty('dflash.scale.y',2)
	      setProperty('dflash.alpha',0)
	      setObjectCamera('dflash', 'other')
end

function onGameOver()
	setProperty('bar.visible', false)
end


function onStepHit()
if curStep == 992 then
		setProperty('dflash.alpha',1)
end
if curStep == 1024 then
		setProperty('dflash.alpha',0)
end
end

function onUpdate()
	setObjectCamera('bar', 'hud')
	setObjectOrder('bar', getObjectOrder('healthBar') + 1)
	setProperty('bar.x', getProperty('healthBar.x') - 15)
	setProperty('bar.y', getProperty('healthBar.y') - 10)
	scaleObject('bar',0.53,0.53)
	scaleObject('healthBar',1,1.6)
    if followchars == true then
        if mustHitSection == false then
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
            if getProperty('dad.animation.curAnim.name') == 'idle' then
                triggerEvent('Camera Follow Pos',xx,yy)
            end

        else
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
            if getProperty('boyfriend.animation.curAnim.name') == 'idle' then
                triggerEvent('Camera Follow Pos',xx2,yy2)
            end

        end
end
end
