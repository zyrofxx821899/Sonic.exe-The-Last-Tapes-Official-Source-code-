
function onCreate()
    setProperty('cameraSpeed', 1.5)
    setProperty('showComboNum', false);
    setProperty('showRating', false);

    if downscroll then
        note1 = 100
        note2 = 100
        note3 = 100
        note4 = 100
        note5 = false
    end
    if not downscroll then
        note1 = 530
        note2 = 530
        note3 = 530
        note4 = 530
        note5 = true
    end


end


function onStepHit()
    if curStep == 1 then
        noteTweenAlpha("noteGoneOpp1", 0, 0.25, 0.1, 'circInOut');
        noteTweenAlpha("noteGoneOpp2", 1, 0.25, 0.1, 'circInOut');
        noteTweenAlpha("noteGoneOpp3", 2, 0.25, 0.1, 'circInOut');
        noteTweenAlpha("noteGoneOpp4", 3, 0.25, 0.1, 'circInOut');
        noteTweenY("NoteMove4", 0, note1, 0.1, 'circInOut')
        noteTweenY("NoteMove5", 1, note2, 0.1, 'circInOut')
        noteTweenY("NoteMove6", 2, note3, 0.1, 'circInOut')
        noteTweenY("NoteMove7", 3, note4, 0.1, 'circInOut')
        for up = 0, 3 do
            setPropertyFromGroup('opponentStrums', up, 'downScroll', note5)
        end
    end
    if curStep == 921 then
        doTweenY('bartop', 'bartop', 0, 1, 'circInOut')
        doTweenY('barbot', 'barbot', 0, 1, 'circInOut')
        if downscroll then
            noteTweenY("NoteMove4", 0, 150, 1, 'circInOut')
            noteTweenY("NoteMove5", 1, 150, 1, 'circInOut')
            noteTweenY("NoteMove6", 2, 150, 1, 'circInOut')
            noteTweenY("NoteMove7", 3, 150, 1, 'circInOut')

            noteTweenY("NoteMove0", 4, 460, 1, 'circInOut')
            noteTweenY("NoteMove1", 5, 460, 1, 'circInOut')
            noteTweenY("NoteMove2", 6, 460, 1, 'circInOut')
            noteTweenY("NoteMove3", 7, 460, 1, 'circInOut')
        end
        if not downscroll then
            noteTweenY("NoteMove0", 4, 150, 1, 'circInOut')
            noteTweenY("NoteMove1", 5, 150, 1, 'circInOut')
            noteTweenY("NoteMove2", 6, 150, 1, 'circInOut')
            noteTweenY("NoteMove3", 7, 150, 1, 'circInOut')

            noteTweenY("NoteMove4", 0, 460, 1, 'circInOut')
            noteTweenY("NoteMove5", 1, 460, 1, 'circInOut')
            noteTweenY("NoteMove6", 2, 460, 1, 'circInOut')
            noteTweenY("NoteMove7", 3, 460, 1, 'circInOut')
        end
    end
    if curStep == 1065 then
        doTweenY('bartop', 'bartop', -150, 1, 'circInOut')
        doTweenY('barbot', 'barbot', 150, 1, 'circInOut')
        if downscroll then
            noteTweenY("NoteMove4", 0, note1, 1, 'circInOut')
            noteTweenY("NoteMove5", 1, note2, 1, 'circInOut')
            noteTweenY("NoteMove6", 2, note3, 1, 'circInOut')
            noteTweenY("NoteMove7", 3, note4, 1, 'circInOut')

            noteTweenY("NoteMove0", 4, 570, 1, 'circInOut')
            noteTweenY("NoteMove1", 5, 570, 1, 'circInOut')
            noteTweenY("NoteMove2", 6, 570, 1, 'circInOut')
            noteTweenY("NoteMove3", 7, 570, 1, 'circInOut')
        end
        if not downscroll then
            noteTweenY("NoteMove4", 0, note1, 1, 'circInOut')
            noteTweenY("NoteMove5", 1, note2, 1, 'circInOut')
            noteTweenY("NoteMove6", 2, note3, 1, 'circInOut')
            noteTweenY("NoteMove7", 3, note4, 1, 'circInOut')

            noteTweenY("NoteMove0", 4, 100, 1, 'circInOut')
            noteTweenY("NoteMove1", 5, 100, 1, 'circInOut')
            noteTweenY("NoteMove2", 6, 100, 1, 'circInOut')
            noteTweenY("NoteMove3", 7, 100, 1, 'circInOut')
        end
    end



    if curStep == 1866 then
        doTweenY('bartop', 'bartop', 0, 1, 'circInOut')
        doTweenY('barbot', 'barbot', 0, 1, 'circInOut')
        if downscroll then
            noteTweenY("NoteMove4", 0, 150, 1, 'circInOut')
            noteTweenY("NoteMove5", 1, 150, 1, 'circInOut')
            noteTweenY("NoteMove6", 2, 150, 1, 'circInOut')
            noteTweenY("NoteMove7", 3, 150, 1, 'circInOut')

            noteTweenY("NoteMove0", 4, 460, 1, 'circInOut')
            noteTweenY("NoteMove1", 5, 460, 1, 'circInOut')
            noteTweenY("NoteMove2", 6, 460, 1, 'circInOut')
            noteTweenY("NoteMove3", 7, 460, 1, 'circInOut')
        end
        if not downscroll then
            noteTweenY("NoteMove0", 4, 150, 1, 'circInOut')
            noteTweenY("NoteMove1", 5, 150, 1, 'circInOut')
            noteTweenY("NoteMove2", 6, 150, 1, 'circInOut')
            noteTweenY("NoteMove3", 7, 150, 1, 'circInOut')

            noteTweenY("NoteMove4", 0, 460, 1, 'circInOut')
            noteTweenY("NoteMove5", 1, 460, 1, 'circInOut')
            noteTweenY("NoteMove6", 2, 460, 1, 'circInOut')
            noteTweenY("NoteMove7", 3, 460, 1, 'circInOut')
        end
    end
    if curStep == 2096 then
        doTweenY('bartop', 'bartop', -150, 1, 'circInOut')
        doTweenY('barbot', 'barbot', 150, 1, 'circInOut')
        if downscroll then
            noteTweenY("NoteMove4", 0, note1, 1, 'circInOut')
            noteTweenY("NoteMove5", 1, note2, 1, 'circInOut')
            noteTweenY("NoteMove6", 2, note3, 1, 'circInOut')
            noteTweenY("NoteMove7", 3, note4, 1, 'circInOut')

            noteTweenY("NoteMove0", 4, 570, 1, 'circInOut')
            noteTweenY("NoteMove1", 5, 570, 1, 'circInOut')
            noteTweenY("NoteMove2", 6, 570, 1, 'circInOut')
            noteTweenY("NoteMove3", 7, 570, 1, 'circInOut')
        end
        if not downscroll then
            noteTweenY("NoteMove4", 0, note1, 1, 'circInOut')
            noteTweenY("NoteMove5", 1, note2, 1, 'circInOut')
            noteTweenY("NoteMove6", 2, note3, 1, 'circInOut')
            noteTweenY("NoteMove7", 3, note4, 1, 'circInOut')

            noteTweenY("NoteMove0", 4, 100, 1, 'circInOut')
            noteTweenY("NoteMove1", 5, 100, 1, 'circInOut')
            noteTweenY("NoteMove2", 6, 100, 1, 'circInOut')
            noteTweenY("NoteMove3", 7, 100, 1, 'circInOut')
        end
    end
end






