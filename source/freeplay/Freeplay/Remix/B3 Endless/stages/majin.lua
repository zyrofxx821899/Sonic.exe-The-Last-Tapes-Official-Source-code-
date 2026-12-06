local xx = 550;
local yy = 400;
local xx2 = 700;
local yy2 = 450;
local ofs = 25;
local followchars = true;
local del = 1;
local del2 = 1;



function onCreate()
	-- background shit

        makeAnimatedLuaSprite('BG1', 'B3/majin/endless_bg_1', -100, -200);
	addAnimationByPrefix('BG1', 'idle', 'Fuck', 24, true);
	addLuaSprite('BG1', false);
        setProperty("BG1.scale.x", 3.0);
        setProperty("BG1.scale.y", 3.0);



        makeLuaSprite('BG2', 'B3/majin/endless_bg_4', -100, -200);
	addLuaSprite('BG2', false);


        makeLuaSprite('BG3', 'B3/majin/endless_bg_3', -100, -200);
	addLuaSprite('BG3', false);
        setProperty("BG3.scale.x", 3.0);
        setProperty("BG3.scale.y", 3.0);


end
function onCreatePost()

   --makeLuaTexts
   makeLuaText('Watermark', 'Port by Thepotra', 0, 15, getProperty('healthBarBG.y') + 30);

  
   --addLuaText
   addLuaText('Watermark')


   --Text fonts
   setTextFont('scoreTxt', 'Metropolische_2016.ttf')
   setTextFont('healthCounter', 'Metropolische_2016.ttf')
   setTextFont('timeTxt', 'PhantomMuff Full Letters 1.1.5.ttf')
   setTextFont('botplayTxt', 'Metropolische_2016.ttf')
   setTextFont('judgementCounter', 'Metropolische_2016.ttf')
   setTextFont('Watermark', 'Metropolische_2016.ttf');

   
   --Text sizes
   setTextSize('Watermark', 20);
   setTextSize('scoreTxt', 20);
   setTextSize('healthCounter', 20);
   setTextSize('timeTxt', 20);
   setTextSize('botplayTxt', 34);
   setTextSize('judgementCounter', 20);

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
            setProperty('defaultCamZoom',0.55)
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

            setProperty('defaultCamZoom',0.65)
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
    else
        triggerEvent('Camera Follow Pos','','')
    end
    
end

function onEvent(name,value1,value2)
	if name == 'Play Luz' then 
	
		if value1 == 'zoom' then
		
        	doTweenAlpha('AlphaTween1', 'healthBarBG', 0, 0.25)
        	doTweenAlpha('AlphaTween2', 'healthBar', 0, 0.25)
        	doTweenAlpha('AlphaTween3', 'scoreTxt', 0, 0.25)
        	doTweenAlpha('AlphaTween4', 'iconP1', 0, 0.25)
        	doTweenAlpha('AlphaTween5', 'iconP2', 0, 0.25)
        	doTweenAlpha('AlphaTween6', 'timeBar', 0, 0.25)
        	doTweenAlpha('AlphaTween7', 'timeBarBG', 0, 0.25)
        	doTweenAlpha('AlphaTween8', 'timeTxt', 0, 0.25)

		setObjectCamera('dad', 'hud')
		setProperty('dad.x', -175)
		setProperty('dad.y', 50)
		setObjectCamera('boyfriend', 'hud')
		setProperty('boyfriend.x', 850)
		setProperty('boyfriend.y', 400)


         	end
		if value1 == 'si' then
		
        	doTweenAlpha('AlphaTween1', 'healthBarBG', 1, 0.25)
        	doTweenAlpha('AlphaTween2', 'healthBar', 1, 0.25)
        	doTweenAlpha('AlphaTween3', 'scoreTxt', 1, 0.25)
        	doTweenAlpha('AlphaTween4', 'iconP1', 1, 0.25)
        	doTweenAlpha('AlphaTween5', 'iconP2', 1, 0.25)
        	doTweenAlpha('AlphaTween6', 'timeBar', 1, 0.25)
        	doTweenAlpha('AlphaTween7', 'timeBarBG', 1, 0.25)
        	doTweenAlpha('AlphaTween8', 'timeTxt', 1, 0.25)


         	end
        end
end
