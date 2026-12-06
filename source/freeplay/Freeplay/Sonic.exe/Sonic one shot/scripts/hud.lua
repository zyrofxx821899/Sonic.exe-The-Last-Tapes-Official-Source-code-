local hudFolder = "sonic2"

function onCreate()
    -- Botplay
    makeLuaSprite('botplay', 'sonichud/' .. hudFolder .. '/botplay', 171, 24)
    scaleObject('botplay', 3, 3)
    setProperty('botplay.antialiasing', false)
    setObjectCamera('botplay', 'hud')
    addLuaSprite('botplay', true)
    setProperty('botplay.visible', false)

    -- Score
    makeLuaSprite('score', 'sonichud/' .. hudFolder .. '/score', 48, 27)
    scaleObject('score', 3, 3)
    setProperty('score.antialiasing', false)
    setObjectCamera('score', 'hud')
    addLuaSprite('score', true)

    for i = 1, 7 do
        makeAnimatedLuaSprite('scoreCounter' .. i, 'sonichud/' .. hudFolder .. '/sonic-numbers', 0, 27)
        addAnimationByPrefix('scoreCounter' .. i, '0', 'nums 0', 24, false)
        addAnimationByPrefix('scoreCounter' .. i, '1', 'nums 1', 24, false)
        addAnimationByPrefix('scoreCounter' .. i, '2', 'nums 2', 24, false)
        addAnimationByPrefix('scoreCounter' .. i, '3', 'nums 3', 24, false)
        addAnimationByPrefix('scoreCounter' .. i, '4', 'nums 4', 24, false)
        addAnimationByPrefix('scoreCounter' .. i, '5', 'nums 5', 24, false)
        addAnimationByPrefix('scoreCounter' .. i, '6', 'nums 6', 24, false)
        addAnimationByPrefix('scoreCounter' .. i, '7', 'nums 7', 24, false)
        addAnimationByPrefix('scoreCounter' .. i, '8', 'nums 8', 24, false)
        addAnimationByPrefix('scoreCounter' .. i, '9', 'nums 9', 24, false)
        addAnimationByPrefix('scoreCounter' .. i, '-', 'nums -', 24, false)
        scaleObject('scoreCounter' .. i, 3, 3)
        setObjectCamera('scoreCounter' .. i, 'hud')
        setProperty('scoreCounter' .. i .. '.antialiasing', false)
        setProperty('scoreCounter' .. i .. '.x', getProperty('scoreCounter' .. i .. '.x') + (getProperty('scoreCounter' .. i .. '.width') / 1) * i)
        setProperty('scoreCounter' .. i .. '.ID', i)
        setProperty('scoreCounter' .. i .. '.offset.x', -326)
        setProperty('scoreCounter' .. i .. '.visible', false)
        addLuaSprite('scoreCounter' .. i, true)
    end

    -- Time
    makeLuaSprite('time', 'sonichud/' .. hudFolder .. '/time', 48, 75)
    scaleObject('time', 3, 3)
    setProperty('time.antialiasing', false)
    setObjectCamera('time', 'hud')
    addLuaSprite('time', true)

    makeLuaSprite('colon1', 'sonichud/' .. hudFolder .. '/colonog', 190, 72)
    scaleObject('colon1', 3, 3)
    setProperty('colon1.antialiasing', false)
    setObjectCamera('colon1', 'hud')
    addLuaSprite('colon1', true)

    for i = 1, 4 do
        makeAnimatedLuaSprite('timeCounter' .. i, 'sonichud/' .. hudFolder .. '/sonic-numbers', -1020, 75)
        addAnimationByPrefix('timeCounter' .. i, '0', 'nums 0', 24, false)
        addAnimationByPrefix('timeCounter' .. i, '1', 'nums 1', 24, false)
        addAnimationByPrefix('timeCounter' .. i, '2', 'nums 2', 24, false)
        addAnimationByPrefix('timeCounter' .. i, '3', 'nums 3', 24, false)
        addAnimationByPrefix('timeCounter' .. i, '4', 'nums 4', 24, false)
        addAnimationByPrefix('timeCounter' .. i, '5', 'nums 5', 24, false)
        addAnimationByPrefix('timeCounter' .. i, '6', 'nums 6', 24, false)
        addAnimationByPrefix('timeCounter' .. i, '7', 'nums 7', 24, false)
        addAnimationByPrefix('timeCounter' .. i, '8', 'nums 8', 24, false)
        addAnimationByPrefix('timeCounter' .. i, '9', 'nums 9', 24, false)
        scaleObject('timeCounter' .. i, 3, 3)
        setObjectCamera('timeCounter' .. i, 'hud')
        setProperty('timeCounter' .. i .. '.antialiasing', false)
        setProperty('timeCounter' .. i .. '.offset.x', 148)

        if i == 2 then
            setProperty('timeCounter' .. i .. '.x', 264 + (25 * i) + 10)
        elseif i == 3 then
            setProperty('timeCounter' .. i .. '.x', 281 + (25 * i) + 10)
        else
            setProperty('timeCounter' .. i .. '.x', 280 + (25 * i) + 10)
        end

        setProperty('timeCounter' .. i .. '.visible', true)
        addLuaSprite('timeCounter' .. i, true)
    end

    -- Misses
    makeLuaSprite('misses', 'sonichud/' .. hudFolder .. '/misses', 48, 123)
    scaleObject('misses', 3, 3)
    setObjectCamera('misses', 'hud')
    setProperty('misses.antialiasing', false)
    addLuaSprite('misses', true)

    for i = 1, 7 do
        makeAnimatedLuaSprite('missesCounter' .. i, 'sonichud/' .. hudFolder .. '/sonic-numbers', 0, 123)
        addAnimationByPrefix('missesCounter' .. i, '0', 'nums 0', 24, false)
        addAnimationByPrefix('missesCounter' .. i, '1', 'nums 1', 24, false)
        addAnimationByPrefix('missesCounter' .. i, '2', 'nums 2', 24, false)
        addAnimationByPrefix('missesCounter' .. i, '3', 'nums 3', 24, false)
        addAnimationByPrefix('missesCounter' .. i, '4', 'nums 4', 24, false)
        addAnimationByPrefix('missesCounter' .. i, '5', 'nums 5', 24, false)
        addAnimationByPrefix('missesCounter' .. i, '6', 'nums 6', 24, false)
        addAnimationByPrefix('missesCounter' .. i, '7', 'nums 7', 24, false)
        addAnimationByPrefix('missesCounter' .. i, '8', 'nums 8', 24, false)
        addAnimationByPrefix('missesCounter' .. i, '9', 'nums 9', 24, false)
        addAnimationByPrefix('missesCounter' .. i, '-', 'nums -', 24, false)
        scaleObject('missesCounter' .. i, 3, 3)
        setObjectCamera('missesCounter' .. i, 'hud')
        setProperty('missesCounter' .. i .. '.antialiasing', false)
        setProperty('missesCounter' .. i .. '.x', getProperty('missesCounter' .. i .. '.x') + (getProperty('missesCounter' .. i .. '.width') / 1) * i)
        setProperty('missesCounter' .. i .. '.ID', i)
        setProperty('missesCounter' .. i .. '.offset.x', -278)
        setProperty('missesCounter' .. i .. '.visible', false)
        addLuaSprite('missesCounter' .. i, true)
    end
end
function onCreatePost()
    if not middlescroll then
	setPropertyFromGroup('opponentStrums', 0, 'x', defaultOpponentStrumX0 - 1000);
	setPropertyFromGroup('opponentStrums', 1, 'x', defaultOpponentStrumX1 - 1000);
	setPropertyFromGroup('opponentStrums', 2, 'x', defaultOpponentStrumX2 - 1000);
	setPropertyFromGroup('opponentStrums', 3, 'x', defaultOpponentStrumX3 - 1000);
    end
    if middlescroll then
	setPropertyFromGroup('opponentStrums', 0, 'x', defaultOpponentStrumX0 - 10000);
	setPropertyFromGroup('opponentStrums', 1, 'x', defaultOpponentStrumX1 - 10000);
	setPropertyFromGroup('opponentStrums', 2, 'x', defaultOpponentStrumX2 - 10000);
	setPropertyFromGroup('opponentStrums', 3, 'x', defaultOpponentStrumX3 - 10000);
    end
    if downscroll then
	setPropertyFromGroup('opponentStrums', 0, 'x', defaultOpponentStrumX0 - 1000);
	setPropertyFromGroup('opponentStrums', 1, 'x', defaultOpponentStrumX1 - 1000);
	setPropertyFromGroup('opponentStrums', 2, 'x', defaultOpponentStrumX2 - 1000);
	setPropertyFromGroup('opponentStrums', 3, 'x', defaultOpponentStrumX3 - 1000);
    end
    if middlescroll and downscroll then
	setPropertyFromGroup('opponentStrums', 0, 'x', defaultOpponentStrumX0 - 10000);
	setPropertyFromGroup('opponentStrums', 1, 'x', defaultOpponentStrumX1 - 10000);
	setPropertyFromGroup('opponentStrums', 2, 'x', defaultOpponentStrumX2 - 10000);
	setPropertyFromGroup('opponentStrums', 3, 'x', defaultOpponentStrumX3 - 10000);
    end
    setProperty('scoreTxt.visible', false)
    --setProperty("botplayTxt.visible", false)
    setProperty("timeBarBG.visible", false)
    --setProperty('iconP1.visible', false)
    --setProperty('iconP2.visible', false)
    --setProperty('healthBar.visible', false)
    setProperty('healthBarBG.visible', false)
    setProperty("timeTxt.visible", false)
    setProperty("timeBar.visible", false)
end
function formatTime(milliseconds)
    local totalSeconds = math.floor(milliseconds / 1000)
    local minutes = math.floor(totalSeconds / 60)
    local seconds = totalSeconds % 60
    return {
        math.floor(minutes / 10), minutes % 10,   
        math.floor(seconds / 10), seconds % 10
    }
end
function onUpdate(elapsed)
    -- misses
    local missInString = tostring(misses)

    for i = 1, 7 do
        playAnim('missesCounter' .. i, tostring(string.sub(misses, getProperty('missesCounter' .. i .. '.ID'), getProperty('missesCounter' .. i .. '.ID'))), true)
        setProperty('missesCounter' .. i .. '.x', ((i - 0.5) - (#missInString / 1)) * (getProperty('missesCounter' .. i .. '.width') / 1))

        if tostring(string.sub(misses, getProperty('missesCounter' .. i .. '.ID'), getProperty('missesCounter' .. i .. '.ID'))) == '' then
            setProperty('missesCounter' .. i .. '.visible', false)
        else
            setProperty('missesCounter' .. i .. '.visible', true)
        end
    end
    -- score
    if botPlay then
        for i = 1, 7 do
            setProperty('scoreCounter' .. i .. '.visible', false)
            setProperty('botplayTxt.visible', false)
            setProperty('botplay.visible', true)
        end
    else
        local scoreInString = tostring(score)

        for i = 1, 7 do
            local digit = tostring(string.sub(score, getProperty('scoreCounter' .. i .. '.ID'), getProperty('scoreCounter' .. i .. '.ID')))
            playAnim('scoreCounter' .. i, digit, true)
            setProperty('scoreCounter' .. i .. '.x', ((i - 0.5) - (#scoreInString / 1)) * (getProperty('scoreCounter' .. i .. '.width') / 1))

            if digit == '' then
                setProperty('scoreCounter' .. i .. '.visible', false)
            else
                setProperty('botplay.visible', false)
                setProperty('botplayTxt.visible', false)
                setProperty('scoreCounter' .. i .. '.visible', true)
            end
        end
    end

    -- time
    if getProperty('startedCountdown') and not getProperty('inCutscene') then
        local currentTime = getSongPosition() - noteOffset
        if currentTime < 0 then currentTime = 0 end

        local timeDigits = formatTime(currentTime)

        for i = 1, 4 do
            if i <= #timeDigits then
                playAnim('timeCounter' .. i, tostring(timeDigits[i]), true)
                setProperty('timeCounter' .. i .. '.visible', true)
            else
                setProperty('timeCounter' .. i .. '.visible', false)
            end
        end
    else
        for i = 1, 4 do
            setProperty('timeCounter' .. i .. '.visible', false)
        end
    end

    for i = 1, 4 do
        if i == 1 then
            setProperty('timeCounter' .. i .. '.visible', false)
        else
            setProperty('timeCounter' .. i .. '.visible', true)
            playAnim('timeCounter' .. i, tostring(timeDigits[i]), true)
        end
    end
end

