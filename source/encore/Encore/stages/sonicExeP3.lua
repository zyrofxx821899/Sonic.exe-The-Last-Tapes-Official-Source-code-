function onCreate()

    --------------------------
    precacheImage('characters/BF_Requital')
    precacheImage('characters/Beast')
    precacheImage('characters/SoulTails')
    precacheImage('characters/Knuckles EXE')
    precacheImage('characters/eggman_soul')
    precacheImage('characters/ENCORE_BF')
    ---------------------------
    addCharacterToList('bf-encoreTPegg', 'boyfriend')
    addCharacterToList('bf-encoreTP', 'boyfriend')
    addCharacterToList('knux', 'dad')
    addCharacterToList('EncoreBEAST', 'dad')
    addCharacterToList('EncoreBEASTFlipped', 'dad')
    addCharacterToList('eggdick', 'dad')
    addCharacterToList('bf-encoreKnuckles', 'boyfriend')
    addCharacterToList('bfTriple', 'boyfriend')
    addCharacterToList('bfTripleflipped', 'boyfriend')
    addCharacterToList('Xeno1', 'dad')

    makeLuaSprite('TrioGlitch','Stages/Phase3/Normal/glitch',-600,-500)
    makeLuaSprite('TrioBG','Stages/Phase3/Normal/BackBush',-600,-500)
    scaleObject('TrioBG',1.2,1.2)
    setScrollFactor('TrioBG',0.9,0.9)
    makeLuaSprite('TrioTTTrees','Stages/Phase3/Normal/TTTrees',-600,-500)
    setScrollFactor('TrioTTTrees',0.8,0.8)
    scaleObject('TrioTTTrees',1.2,1.2)
    makeLuaSprite('TrioTree','Stages/Phase3/Normal/FGTree1',-720,-500)
    setScrollFactor('TrioTree',1.1,1)
    makeLuaSprite('TrioTree2','Stages/Phase3/Normal/FGTree2',-400,-500)
    setScrollFactor('TrioTree2',1.1,1)
    makeLuaSprite('TrioGround','Stages/Phase3/Normal/TopBushes',-600,-600)
    scaleObject('TrioGround',1.2,1.2)
    makeAnimatedLuaSprite('static', 'Stages/Phase3/Phase3Static', 0, 0)
    addAnimationByPrefix('static', 'flash', 'Phase3Static instance 1', 24, false)
    setGraphicSize('static', getProperty('static.width') * 4)
    setProperty('static.alpha', 0.3)
    setProperty('static.visible', false)
    setObjectCamera('static', 'other')
     

 
    if songName == 'triple-trouble-encore' then
        makeAnimatedLuaSprite('XenoGlitch','Stages/Phase3/NewTitleMenuBG',-450,-250)
        scaleObject('XenoGlitch',4.2,4.2)
        setProperty('XenoGlitch.antialiasing',false)
        addAnimationByPrefix('XenoGlitch','WowSky','TitleMenuSSBG',24,true)
        addLuaSprite('XenoGlitch',false)
        setProperty('XenoGlitch.visible',false)

        makeLuaSprite('XenoBackTrees','Stages/Phase3/xeno/BackTrees',-600,-500)
        setScrollFactor('XenoBackTrees',0.8,0.8)
        scaleObject('XenoBackTrees',1.2,1.2)
        setProperty('XenoBackTrees.visible',false)
        
        makeLuaSprite('XenoGround','Stages/Phase3/xeno/Grass',-600,-600)
        scaleObject('XenoGround',1.2,1.2)
        setProperty('XenoGround.visible',false)


        addLuaSprite('XenoGlitch')
        addLuaSprite('XenoBackTrees')
        addLuaSprite('XenoGround')
    end
    addLuaSprite('TrioGlitch')
    addLuaSprite('TrioTTTrees',false)
    addLuaSprite('TrioBG',false)
    addLuaSprite('TrioGround',false)
    addLuaSprite('TrioTree',true)
    addLuaSprite('TrioTree2',true)
    addLuaSprite('static', true)
end

function onSongStart()
    setProperty('static.visible', true)
    setProperty('timeBar.color', getColorFromHex('37373D')) -- Tails color, woah
end

function onStepHit()
    if songName == 'triple-trouble-encore' then
        if curStep == 1053 or curStep == 2752 or curStep == 4548 then
            setProperty('defaultCamZoom',0.9)
            setProperty('TrioGlitch.visible',false)
            setProperty('TrioGround.visible',false)
            setProperty('TrioBG.visible',false)
            setProperty('TrioTree.visible',false)
            setProperty('TrioTree2.visible',false)
            setProperty('TrioTTTrees.visible',false)

            setProperty('XenoGlitch.visible',true)
            setProperty('XenoBackTrees.visible',true)
            setProperty('XenoGround.visible',true)
            setProperty('timeBar.color', getColorFromHex('280676')) -- xeno
        end
        if curStep == 1341 or curStep == 3260 then
            setProperty('defaultCamZoom',0.65)
            setProperty('TrioGlitch.visible',true)
            setProperty('TrioGround.visible',true)
            setProperty('TrioBG.visible',true)
            setProperty('TrioTree.visible',true)
            setProperty('TrioTree2.visible',true)
            setProperty('TrioTTTrees.visible',true)

            setProperty('XenoGlitch.visible',false)
            setProperty('XenoBackTrees.visible',false)
            setProperty('XenoGround.visible',false)
        end
        ----------------------- Xeno
        if curStep == 1053 then
            triggerEvent('Change Character', '1', 'EncoreBEAST')
            triggerEvent('Change Character', 'BF', 'bfTriple')
        end
        if curStep == 2752 then
            triggerEvent('Change Character', '1', 'EncoreBEASTFlipped')
            triggerEvent('Change Character', 'BF', 'bfTripleflipped')
        end
        if curStep == 4548 then
            triggerEvent('Change Character', '1', 'Xeno1')
            triggerEvent('Change Character', 'BF', 'bfTriplelast')
        end
        ---------------------- Knuckles
        if curStep == 1341 then
            triggerEvent('Change Character', '1', 'knux')
            triggerEvent('Change Character', 'BF', 'bf-encoreKnuckles')
        end
        ---------------------- Eggman
        if curStep == 3260 then
            triggerEvent('Change Character', '1', 'eggdick')
            triggerEvent('Change Character', 'BF', 'bf-encoreTPegg')
        end
        ----------------------
        
        if curStep == 1341 then
            setProperty('timeBar.color', getColorFromHex('671919')) -- knuckles
        end
        if curStep == 1341 and middlescroll == false then
            for strums = 0,4 do
                setPropertyFromGroup('playerStrums', strums,'x',92 + (112 * strums))
                setPropertyFromGroup('opponentStrums', strums,'x',732 + (112 * strums))
            end
        end
        if curStep == 3260 then
            setProperty('timeBar.color', getColorFromHex('996600')) -- eggman
        end
        if curStep == 3260 then
            setProperty('XenoGround.flipX',false)
            if middlescroll == false then
                for strums = 0,4 do
                    setPropertyFromGroup('playerStrums', strums,'x',732 + (112 * strums))
                    setPropertyFromGroup('opponentStrums', strums,'x',92 + (112 * strums))
                end
            end
        end
        if curStep == 2752 then
            setProperty('XenoGround.flipX',true)
        end
        if curStep == 4548 then
            removeLuaSprite('TrioGlitch',true)
            removeLuaSprite('TrioBG',true)
            removeLuaSprite('TrioTree',true)
            removeLuaSprite('TrioTree2',true)
            removeLuaSprite('TrioTTTrees',true)
        end
    end
end

function onUpdate(elapsed)

    if getProperty('static.animation.curAnim.finished') and getProperty('static.animation.curAnim.name') == 'flash' then
        setProperty('static.alpha', 0)
    else
        setProperty('static.alpha', 0.7)
    end
end