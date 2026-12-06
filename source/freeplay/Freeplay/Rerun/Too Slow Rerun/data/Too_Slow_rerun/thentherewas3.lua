

function onStepHit()
    if curStep == 384 then
        doTweenAlpha('tails', 'tails', 1, 0.05, 'circInOut');
        runTimer('bop', 0.1, 1)
    end
    if curStep == 400 then
        doTweenAlpha('knuckles', 'knuckles', 1, 0.05, 'circInOut');
        runTimer('beep', 0.1, 1)
    end
    if curStep == 416 then
        doTweenAlpha('eggman', 'eggman', 1, 0.05, 'circInOut');
        runTimer('boop', 0.1, 1)
    end
    if curStep == 432 then
        doTweenAlpha('all', 'all', 1, 0.05, 'circInOut');
        runTimer('baap', 0.1, 1)
    end
    if curStep == 472 then
        doTweenAlpha('curtains', 'shadow', 0, 0.05, 'circInOut');
    end

    if curStep == 16 then
        doTweenZoom('screenZoom', 'camGame', 0.9, 1, 'circInOut');
    end
    if curStep == 24 then
        doTweenZoom('screenZoom', 'camGame', 0.95, 1, 'circInOut');
    end
    if curStep == 32 then
        doTweenZoom('screenZoom', 'camGame', 1, 1, 'circInOut');
    end
    if curStep == 40 then
        doTweenZoom('screenZoom', 'camGame', 1.05, 1, 'circInOut');
    end
    if curStep == 48 then
        doTweenZoom('screenZoom', 'camGame', 1.10, 1, 'circInOut');
    end
    if curStep == 244 then
        doTweenAngle('ttrn', 'camGame', -360, 3, 'circInOut')
        doTweenZoom('screenZoom', 'camGame', 2, 2, 'circInOut');
    end
    if curStep == 456 then
        doTweenAngle('ttrn', 'camGame', 360, 2, 'circInOut')
        doTweenZoom('screenZoom', 'camGame', 2, 2, 'circInOut');
    end
    if curStep == 1049 then
        doTweenAlpha('jumpscare1', 'jumpscare1', 1, 0.1, 'circInOut');
    end
    if curStep == 1055 then
        doTweenY('funny', 'jumpscare1.scale', 17, 0.8, 'circInOut')
        doTweenX('funner', 'jumpscare1.scale', 17, 0.8, 'circInOut')
    end
    if curStep == 1065 then
        doTweenAlpha('jumpscare1', 'jumpscare1', 0, 0.1, 'circInOut');
    end
    if curStep == 633 then
        noteTweenX("NoteMove0", 0, 732, 1, 'circInOut')
        noteTweenX("NoteMove1", 1, 844, 1, 'circInOut')
        noteTweenX("NoteMove2", 2, 956, 1, 'circInOut')
        noteTweenX("NoteMove3", 3, 1068, 1, 'circInOut')



        noteTweenX("NoteMove4", 4, 92, 1, 'circInOut')
        noteTweenX("NoteMove5", 5, 204, 1, 'circInOut')
        noteTweenX("NoteMove6", 6, 316, 1, 'circInOut')
        noteTweenX("NoteMove7", 7, 428, 1, 'circInOut')
    end
    if curStep == 641 then
        noteTweenX("NoteMove4", 4, 732, 1, 'circInOut')
        noteTweenX("NoteMove5", 5, 844, 1, 'circInOut')
        noteTweenX("NoteMove6", 6, 956, 1, 'circInOut')
        noteTweenX("NoteMove7", 7, 1068, 1, 'circInOut')



        noteTweenX("NoteMove0", 0, 92, 1, 'circInOut')
        noteTweenX("NoteMove1", 1, 204, 1, 'circInOut')
        noteTweenX("NoteMove2", 2, 316, 1, 'circInOut')
        noteTweenX("NoteMove3", 3, 428, 1, 'circInOut')
    end
    if curStep == 1201 then
        noteTweenX("NoteMove0", 0, 3732, 1, 'circInOut')
        noteTweenX("NoteMove1", 1, 3844, 1, 'circInOut')
        noteTweenX("NoteMove2", 2, 3956, 1, 'circInOut')
        noteTweenX("NoteMove3", 3, 31068, 1, 'circInOut')



        noteTweenX("NoteMove4", 4, -5092, 1, 'circInOut')
        noteTweenX("NoteMove5", 5, -5204, 1, 'circInOut')
        noteTweenX("NoteMove6", 6, -5316, 1, 'circInOut')
        noteTweenX("NoteMove7", 7, -5428, 1, 'circInOut')
    end
    if curStep == 1316 then
        noteTweenX("NoteMove4", 4, 732, 1, 'circInOut')
        noteTweenX("NoteMove5", 5, 844, 1, 'circInOut')
        noteTweenX("NoteMove6", 6, 956, 1, 'circInOut')
        noteTweenX("NoteMove7", 7, 1068, 1, 'circInOut')



        noteTweenX("NoteMove0", 0, 92, 1, 'circInOut')
        noteTweenX("NoteMove1", 1, 204, 1, 'circInOut')
        noteTweenX("NoteMove2", 2, 316, 1, 'circInOut')
        noteTweenX("NoteMove3", 3, 428, 1, 'circInOut')
    end
end


function onUpdate()
    if curBeat >= 126 then
        function onBeatHit()
    triggerEvent('Add Camera Zoom')
        end
    end
    if curBeat >= 465 then
        function onBeatHit()
    triggerEvent('Add Camera Zoom', 0.030, 0.06)
        end
    end
end

function onSectionHit()
    triggerEvent('Add Camera Zoom')
end




function onTimerCompleted(tag, loop, loopsLeft)
    if tag == 'bop' then
        doTweenAlpha('tails', 'tails', 0, 4, 'circInOut');
    end
    if tag == 'beep' then
        doTweenAlpha('knuckles', 'knuckles', 0, 4, 'circInOut');
    end
    if tag == 'boop' then
        doTweenAlpha('eggman', 'eggman', 0, 4, 'circInOut');
    end
    if tag == 'baap' then
        doTweenAlpha('all', 'all', 0, 4, 'circInOut');
    end
end