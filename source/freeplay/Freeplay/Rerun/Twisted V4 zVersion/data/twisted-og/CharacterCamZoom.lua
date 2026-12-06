function onUpdate()
        if mustHitSection == false then          
          setProperty('defaultCamZoom',0.9)
        end
        if mustHitSection == true then        
          setProperty('defaultCamZoom',0.67)
        end
end
function onStepHit()
    if curStep == 1419 then
      function onUpdate()
        if mustHitSection == false then          
          setProperty('defaultCamZoom',0.7)
        end
        if mustHitSection == true then        
          setProperty('defaultCamZoom',0.9)
        end
      end
        elseif curStep == 1744 then
function onUpdate()
        if mustHitSection == false then          
          setProperty('defaultCamZoom',0.5)
        end
        if mustHitSection == true then        
          setProperty('defaultCamZoom',0.5)
        end
      end
elseif curStep == 1808 then
function onUpdate()
        if mustHitSection == false then          
          setProperty('defaultCamZoom',0.7)
        end
        if mustHitSection == true then        
          setProperty('defaultCamZoom',0.9)
        end
end
end
end