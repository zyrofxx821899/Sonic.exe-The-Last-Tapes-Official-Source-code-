function onCreate()
    --variables
	Dodged = false;
    canDodge = false;
    DodgeTime = 0;
	
    precacheImage('spacebar_icon');
end

function onEvent(name, value1, value2)
    if name == "DodgeEvent" then
    --Get Dodge time
    DodgeTime = (value1);
	
    --Make Dodge Sprite
	makeLuaSprite('spacebar', 'spacebar_icon', 420, 200);
	setObjectCamera('spacebar', 'other');
	scaleLuaSprite('spacebar', 0.9, 0.9); 
    addLuaSprite('spacebar', true); 
    playSound('alert', 1)
	
	--Set values so you can dodge
	canDodge = true;
	runTimer('Died', DodgeTime);
	runTimer('bfanim', DodgeTime);
	end
end

function onUpdate()
   if canDodge == true and getMouseX('hud') > getProperty('spacebar.x') and getMouseY('hud') > getProperty('spacebar.y') and getMouseX('hud') < getProperty('spacebar.x') 
	+ getProperty('spacebar.width') and getMouseY('hud') < getProperty('spacebar.y') + getProperty('spacebar.height') and mouseClicked('left') or keyboardJustPressed('SPACE') then
   health = getProperty('health')
   cancelTimer('Died')
setProperty('health', health + 0.38);
   Dodged = true;
   
   setProperty('boyfriend.specialAnim', true);
   removeLuaSprite('spacebar');
   canDodge = false
   
   end
end

function onTimerCompleted(tag, loops, loopsLeft)
   if tag == 'Died' and Dodged == false then
   setProperty('health', 0);
   end
   if tag == 'bfanim' and Dodged == true then
   characterPlayAnim('boyfriend', 'dodge', true);
   Dodged = false
   
   end
end