function onStepHit()
    if curStep == 1 then --The number is when you want the thing to happen, you can view the curSteps in the chart editer
    setProperty('camHUD.visible', false); --set the thing to false if you wanna hide the hud ,and true for it to appear   
    end
    if curStep == 64 then
    setProperty('camHUD.visible', true);  
    end
    if curStep == 448 then
        setProperty('camHUD.visible', false);
    end
    if curStep == 512 then
        setProperty('camHUD.visible', true);  
    end
    if curStep == 895 then
        setProperty('camHUD.visible', false); 
    end 
    if curStep == 1087 then
        setProperty('camHUD.visible', true);  
    end
    if curStep == 1223 then
        setProperty('camHUD.visible', false); 
    end
    if curStep == 1664 then
        setProperty('camHUD.visible', true);  
    end
end