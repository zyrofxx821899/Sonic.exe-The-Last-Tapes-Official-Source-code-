function onCreate()
setProperty('skipCountdown', true)
               setProperty('showComboNum', false)
	    setProperty('showCombo', false)
        setPropertyFromGroup('opponentStrums', 0, 'alpha', 0.6)
        setPropertyFromGroup('opponentStrums', 1, 'alpha', 0.6)
        setPropertyFromGroup('opponentStrums', 2, 'alpha', 0.6)
        setPropertyFromGroup('opponentStrums', 3, 'alpha', 0.6)
        setTextFont('scoreTxt', 'NiseSegaSonic.TTF')
end

function onUpdatePost(elapsed)
    setProperty('camHUD.zoom',0.85)
    health = getProperty('health')
    setProperty('healthBar.x',755)
    setProperty('healthBar.y',735)
    setProperty('scoreTxt.y',707)
    setProperty('scoreTxt.x',760)
    setProperty('iconP2.x',1205)
    setProperty('iconP1.x',1065)
    setProperty('iconP2.y',580)
    setProperty('iconP1.y',580)
    setProperty('iconP2.flipX',true)
    setProperty('iconP1.flipX',true)
    setProperty('healthBar.flipX',true)

	setTextSize('scoreTxt', 13)
	setTextString('scoreTxt', 'M: '..misses..' | Acc: '..(math.floor(getProperty('ratingPercent') * 10000)/100)..'% - '..ratingFC..'')--no touch	 
end

function opponentNoteHit()
    setProperty('iconP2.scale.x',getProperty('iconP2.scale.x') + 0.1)
	setProperty('iconP2.scale.y',getProperty('iconP2.scale.y') + 0.1)
       health = getProperty('health')
    if getProperty('health') > 0.015 then
       setProperty('health', health- 0.01);
end
end
function goodNoteHit(id,data,type,sus)
    setProperty('iconP1.scale.x',getProperty('iconP1.scale.x') + 0.1)
	setProperty('iconP1.scale.y',getProperty('iconP1.scale.y') + 0.1)
misses = getProperty('songMisses')
	if misses == 0 then
setTextColor('scoreTxt', 'FFD620')
    elseif misses >0 then
		setTextColor('scoreTxt', 'FFFFFF')
	end
end
function onCreatePost()
setTextAlignment('scoreTxt', right)
setPropertyFromGroup('playerStrums', 0, 'x', 0)
        setPropertyFromGroup('playerStrums', 1, 'x', 110)
        setPropertyFromGroup('playerStrums', 2, 'x', 220)
        setPropertyFromGroup('playerStrums', 3, 'x', 330)

        setPropertyFromGroup('opponentStrums', 0, 'x', 880)
        setPropertyFromGroup('opponentStrums', 1, 'x', 990)
        setPropertyFromGroup('opponentStrums', 2, 'x', 1100)
        setPropertyFromGroup('opponentStrums', 3, 'x', 1210)

        if middlescroll then

        setPropertyFromGroup('playerStrums', 0, 'x', 420)
        setPropertyFromGroup('playerStrums', 1, 'x', 530)
        setPropertyFromGroup('playerStrums', 2, 'x', 640)
        setPropertyFromGroup('playerStrums', 3, 'x', 750)

        setPropertyFromGroup('opponentStrums', 0, 'x', 930)
        setPropertyFromGroup('opponentStrums', 1, 'x', 1040)
        setPropertyFromGroup('opponentStrums', 2, 'x', 1150)
        setPropertyFromGroup('opponentStrums', 3, 'x', 1260)
        end

        setPropertyFromGroup('playerStrums', 0, 'y', 10)
        setPropertyFromGroup('playerStrums', 1, 'y', 10)
        setPropertyFromGroup('playerStrums', 2, 'y', 10)
        setPropertyFromGroup('playerStrums', 3, 'y', 10)

        setPropertyFromGroup('opponentStrums', 0, 'y', 10)
        setPropertyFromGroup('opponentStrums', 1, 'y', 10)
        setPropertyFromGroup('opponentStrums', 2, 'y', 10)
        setPropertyFromGroup('opponentStrums', 3, 'y', 10)

        if downscroll then

        setPropertyFromGroup('playerStrums', 0, 'y', 595)
        setPropertyFromGroup('playerStrums', 1, 'y', 595)
        setPropertyFromGroup('playerStrums', 2, 'y', 595)
        setPropertyFromGroup('playerStrums', 3, 'y', 595)

        setPropertyFromGroup('opponentStrums', 0, 'y', 485)
        setPropertyFromGroup('opponentStrums', 1, 'y', 475)
        setPropertyFromGroup('opponentStrums', 2, 'y', 465)
        setPropertyFromGroup('opponentStrums', 3, 'y', 455)

        end
end