function onCreatePost()
    if not lowQuality then
            for i = 0, getProperty('opponentStrums.length')-1 do
                setPropertyFromGroup('opponentStrums', i, 'texture', 'noteSkins/opponent_notes');
            end
            for i = 0, getProperty('unspawnNotes.length')-1 do
                if getPropertyFromGroup('unspawnNotes', i, 'mustPress') == false then
                setPropertyFromGroup('unspawnNotes', i, 'texture', 'noteSkins/opponent_notes');
                end
            end
end
end