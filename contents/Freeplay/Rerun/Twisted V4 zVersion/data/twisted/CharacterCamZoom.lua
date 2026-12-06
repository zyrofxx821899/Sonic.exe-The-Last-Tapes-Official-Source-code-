function onUpdate()
        if mustHitSection == false then          
          setProperty('defaultCamZoom',0.9)
          noteTweenAlpha('oponente1', 4, 0.6, 0.4, 'linear')
          noteTweenAlpha('oponente2', 5, 0.6, 0.4, 'linear')
          noteTweenAlpha('oponente3', 6, 0.6, 0.4, 'linear')
          noteTweenAlpha('oponente4', 7, 0.6, 0.4, 'linear')
noteTweenAlpha('jugador1', 0, 1, 0.4, 'linear')
noteTweenAlpha('jugador2', 1, 1, 0.4, 'linear')
noteTweenAlpha('jugador3', 2, 1, 0.4, 'linear')
noteTweenAlpha('jugador4', 3, 1, 0.4, 'linear')
        end
        if mustHitSection == true then        
          setProperty('defaultCamZoom',0.67)
                    noteTweenAlpha('oponente1', 4, 1, 0.4, 'linear')
          noteTweenAlpha('oponente2', 5, 1, 0.4, 'linear')
          noteTweenAlpha('oponente3', 6, 1, 0.4, 'linear')
          noteTweenAlpha('oponente4', 7, 1, 0.4, 'linear')
noteTweenAlpha('jugador1', 0, 0.6, 0.4, 'linear')
noteTweenAlpha('jugador2', 1, 0.6, 0.4, 'linear')
noteTweenAlpha('jugador3', 2, 0.6, 0.4, 'linear')
noteTweenAlpha('jugador4', 3, 0.6, 0.4, 'linear')
        end
end
function onStepHit()
    if curStep == 1504 then
      function onUpdate()
        if mustHitSection == false then          
          setProperty('defaultCamZoom',0.7)
          noteTweenAlpha('oponente1', 4, 0.6, 0.4, 'linear')
          noteTweenAlpha('oponente2', 5, 0.6, 0.4, 'linear')
          noteTweenAlpha('oponente3', 6, 0.6, 0.4, 'linear')
          noteTweenAlpha('oponente4', 7, 0.6, 0.4, 'linear')
noteTweenAlpha('jugador1', 0, 1, 0.4, 'linear')
noteTweenAlpha('jugador2', 1, 1, 0.4, 'linear')
noteTweenAlpha('jugador3', 2, 1, 0.4, 'linear')
noteTweenAlpha('jugador4', 3, 1, 0.4, 'linear')
        end
        if mustHitSection == true then        
          setProperty('defaultCamZoom',0.9)
          noteTweenAlpha('oponente1', 4, 1, 0.4, 'linear')
          noteTweenAlpha('oponente2', 5, 1, 0.4, 'linear')
          noteTweenAlpha('oponente3', 6, 1, 0.4, 'linear')
          noteTweenAlpha('oponente4', 7, 1, 0.4, 'linear')
noteTweenAlpha('jugador1', 0, 0.6, 0.4, 'linear')
noteTweenAlpha('jugador2', 1, 0.6, 0.4, 'linear')
noteTweenAlpha('jugador3', 2, 0.6, 0.4, 'linear')
noteTweenAlpha('jugador4', 3, 0.6, 0.4, 'linear')
        end
end
end
end